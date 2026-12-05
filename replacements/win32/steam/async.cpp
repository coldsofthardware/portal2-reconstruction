#include "platform/abi.hpp"

#include "async.hpp"

#include <algorithm>
#include <array>
#include <cstring>
#include <deque>
#include <iterator>
#include <mutex>
#include <utility>
#include <vector>

namespace steam::async {
namespace {

// CCallbackBase declares two Run overloads whose order is reversed by MSVC.
#if defined(_WIN32)
constexpr unsigned broadcast_slot = 1;
constexpr unsigned result_slot = 0;
#else
constexpr unsigned broadcast_slot = 0;
constexpr unsigned result_slot = 1;
#endif

struct Pending {
    std::uint64_t serial;
    Call handle;
    int type;
    bool ready = false;
    alignas(8) std::array<std::byte, max_payload> payload{};
};

struct Listener {
    void *object;
    std::uint64_t serial;
    int type;
    Call handle;
};

struct State {
    std::recursive_mutex dispatch;
    std::mutex registry;
    std::shared_mutex lifetime;
    std::deque<Pending> events;
    std::vector<Listener> callbacks;
    std::vector<Listener> results;
    std::vector<void (*)()> pollers;
    std::uint64_t serial = 0;
    Call next_call = 0;
    bool pumping = false;
};

State &state() {
    static State instance;
    return instance;
}

auto find_event(State &s, std::uint64_t serial) {
    return std::find_if(s.events.begin(), s.events.end(),
                        [serial](const Pending &event) { return event.serial == serial; });
}

auto find_object(std::vector<Listener> &listeners, void *object) {
    return std::find_if(listeners.begin(), listeners.end(),
                        [object](const Listener &listener) { return listener.object == object; });
}

template <typename Method>
platform::Member<Method> slot(void *object, unsigned index) {
    void *const *table;
    std::memcpy(&table, object, sizeof(table));
    return reinterpret_cast<platform::Member<Method>>(table[index]);
}

void broadcast(State &s, Pending &event) {
    std::vector<Listener> listeners;
    {
        std::lock_guard lock(s.registry);
        std::copy_if(s.callbacks.begin(), s.callbacks.end(), std::back_inserter(listeners),
                     [&](const Listener &listener) { return listener.type == event.type; });
    }
    for (const Listener &listener : listeners) {
        {
            std::lock_guard lock(s.registry);
            auto current = find_object(s.callbacks, listener.object);
            if (current == s.callbacks.end() || current->serial != listener.serial)
                continue;
        }
        auto bytes = event.payload;
        slot<void (*)(void *, void *)>(listener.object, broadcast_slot)(listener.object, bytes.data());
    }
}

void complete(State &s, Pending &event) {
    void *object;
    {
        std::lock_guard lock(s.registry);
        auto current = std::find_if(s.results.begin(), s.results.end(), [&](const Listener &listener) {
            return listener.handle == event.handle;
        });
        if (current == s.results.end())
            return;
        object = current->object;
        s.results.erase(current);
    }
    slot<void (*)(void *, void *, bool, Call)>(object, result_slot)(
        object, event.payload.data(), false, event.handle);
}

}  // namespace

Event::Event(std::uint64_t reservation, Call handle, std::shared_lock<std::shared_mutex> lifetime)
    : reservation_(reservation), handle_(handle), lifetime_(std::move(lifetime)) {}

Event::Event(Event &&other) noexcept
    : reservation_(std::exchange(other.reservation_, 0)), handle_(other.handle_),
      lifetime_(std::move(other.lifetime_)) {}

Event::~Event() {
    if (!reservation_)
        return;
    auto &s = state();
    std::lock_guard lock(s.registry);
    auto entry = find_event(s, reservation_);
    if (entry != s.events.end())
        s.events.erase(entry);
}

std::optional<Event> Event::reserve(int type, bool result) {
    auto &s = state();
    std::shared_lock lifetime(s.lifetime);
    std::lock_guard lock(s.registry);
    if (s.events.size() == max_events)
        return std::nullopt;
    const auto serial = ++s.serial;
    const Call handle = result ? ++s.next_call : 0;
    s.events.push_back({serial, handle, type});
    return Event(serial, handle, std::move(lifetime));
}

std::optional<Event> Event::result(int type) { return reserve(type, true); }

std::optional<Event> Event::broadcast(int type) { return reserve(type, false); }

Call Event::commit(const void *payload, std::size_t size) {
    if (!reservation_)
        return 0;
    auto &s = state();
    {
        std::lock_guard lock(s.registry);
        auto entry = find_event(s, std::exchange(reservation_, 0));
        std::memcpy(entry->payload.data(), payload, size);
        entry->ready = true;
    }
    lifetime_.unlock();
    return handle_;
}

// CCallbackBase binary layout contract (public/steam/steam_api.h):
//   +0 vtable, +4 m_nCallbackFlags (uint8), +8 m_iCallback (int)
// The library owns bit 0x01 (k_ECallbackFlagsRegistered): the game-side
// destructor only unregisters when it is set. Same fix as the linux build.
void write_callback_flags(void *object, int type, bool registered) {
    auto *flags = reinterpret_cast<std::uint8_t *>(static_cast<char *>(object) + 4);
    if (registered) {
        *flags |= 0x01;
        *reinterpret_cast<std::int32_t *>(static_cast<char *>(object) + 8) = type;
    } else {
        *flags &= ~0x01;
    }
}

void register_poller(void (*fn)()) {
    if (!fn)
        return;
    auto &s = state();
    std::lock_guard lock(s.registry);
    if (std::find(s.pollers.begin(), s.pollers.end(), fn) == s.pollers.end())
        s.pollers.push_back(fn);
}

void register_callback(void *object, int type) {
    if (!object)
        return;
    auto &s = state();
    std::lock_guard lock(s.registry);
    write_callback_flags(object, type, true);
    auto current = find_object(s.callbacks, object);
    if (current == s.callbacks.end()) {
        s.callbacks.push_back({object, ++s.serial, type, 0});
    } else if (current->type != type) {
        current->type = type;
        current->serial = ++s.serial;
    }
}

void unregister_callback(void *object) {
    auto &s = state();
    std::lock_guard dispatch(s.dispatch);
    std::lock_guard lock(s.registry);
    std::erase_if(s.callbacks, [object](const Listener &listener) { return listener.object == object; });
    write_callback_flags(object, 0, false);
}

void register_result(void *object, Call handle) {
    if (!object || !handle)
        return;
    auto &s = state();
    std::lock_guard lock(s.registry);
    auto current = std::find_if(s.results.begin(), s.results.end(),
                               [handle](const Listener &listener) { return listener.handle == handle; });
    if (current == s.results.end())
        s.results.push_back({object, ++s.serial, 0, handle});
    else
        current->object = object;
}

void unregister_result(void *object, Call handle) {
    auto &s = state();
    std::lock_guard dispatch(s.dispatch);
    std::lock_guard lock(s.registry);
    std::erase_if(s.results, [=](const Listener &listener) {
        return listener.object == object && listener.handle == handle;
    });
}

void pump() {
    auto &s = state();
    std::lock_guard dispatch(s.dispatch);
    if (s.pumping)
        return;
    struct Reset {
        bool &pumping;
        ~Reset() { pumping = false; }
    } reset{s.pumping};
    s.pumping = true;

    {
        std::vector<void (*)()> pollers;
        {
            std::lock_guard lock(s.registry);
            pollers = s.pollers;
        }
        for (const auto fn : pollers)
            fn();
    }

    for (;;) {
        Pending event{};
        {
            std::lock_guard lock(s.registry);
            if (s.events.empty() || !s.events.front().ready)
                return;
            event = std::move(s.events.front());
            s.events.pop_front();
        }
        if (event.handle)
            complete(s, event);
        else
            broadcast(s, event);
    }
}

void clear() {
    auto &s = state();
    std::lock_guard dispatch(s.dispatch);
    std::unique_lock lifetime(s.lifetime);
    std::lock_guard lock(s.registry);
    s.events.clear();
    s.callbacks.clear();
    s.results.clear();
}

}  // namespace steam::async
