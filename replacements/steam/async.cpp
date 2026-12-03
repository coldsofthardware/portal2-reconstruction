#ifdef _WIN32
#include "vcall.hpp"
#endif
#include "async.hpp"

#include <algorithm>
#include <array>
#include <cstring>
#include <deque>
#include <mutex>
#include <utility>
#include <vector>

namespace steam::async {
namespace {

struct Pending {
    std::uint64_t serial;
    Call handle;
    int type;
    bool ready = false;
    alignas(4) std::array<std::byte, max_payload> payload{};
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
auto slot(void *object, unsigned index) {
    void *const *table;
    std::memcpy(&table, object, sizeof(table));
    #ifdef _WIN32
    return vcall::Invoker<Method>{table[index]};
#else
    return reinterpret_cast<Method>(table[index]);
#endif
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
        // MSVC emits overloaded virtuals out of declaration order: the three-argument Run occupies slot 0 and the one-argument overload slot 1 (verified in the vftable emission of cl v143), while GCC uses declaration order. The indices are therefore platform-dependent even though both sides compile the same interface declaration.
#ifdef _WIN32
        slot<void (*)(void *, void *)>(listener.object, 1)(listener.object, bytes.data());
#else
        slot<void (*)(void *, void *)>(listener.object, 0)(listener.object, bytes.data());
#endif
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
    #ifdef _WIN32
    slot<void (*)(void *, void *, bool, Call)>(object, 0)(
        object, event.payload.data(), false, event.handle);
#else
    slot<void (*)(void *, void *, bool, Call)>(object, 1)(
        object, event.payload.data(), false, event.handle);
#endif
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

void register_callback(void *object, int type) {
    if (!object)
        return;
    auto &s = state();
    std::lock_guard lock(s.registry);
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
