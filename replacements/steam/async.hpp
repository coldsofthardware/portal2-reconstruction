#pragma once

#include "abi.hpp"

#include <cstddef>
#include <optional>
#include <shared_mutex>

namespace steam::async {

inline constexpr std::size_t max_payload = 10240;
inline constexpr std::size_t max_events = 128;

// A reserved queue entry cannot be dispatched until it is committed.
class Event {
public:
    static std::optional<Event> result(int type);
    static std::optional<Event> broadcast(int type);
    Event(Event &&other) noexcept;
    Event(const Event &) = delete;
    Event &operator=(const Event &) = delete;
    ~Event();

    template <typename Payload>
    Call publish(const Payload &payload) {
        static_assert(sizeof(Payload) <= max_payload);
        return commit(&payload, sizeof(payload));
    }

private:
    Event(std::uint64_t reservation, Call handle, std::shared_lock<std::shared_mutex> lifetime);
    static std::optional<Event> reserve(int type, bool result);
    Call commit(const void *payload, std::size_t size);

    std::uint64_t reservation_;
    Call handle_;
    std::shared_lock<std::shared_mutex> lifetime_;
};

void register_poller(void (*fn)());
void register_callback(void *object, int type);
void unregister_callback(void *object);
void register_result(void *object, Call handle);
void unregister_result(void *object, Call handle);
void pump();
void clear();

}  // namespace steam::async
