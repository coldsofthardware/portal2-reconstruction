// SteamGameStats001 — gameplay session statistics.
// Sessions and rows are accepted and acknowledged so the game's metrics
// reporting succeeds; data is kept in memory only, matching the offline
// replacement's scope (stats that matter to players live in UserStats).
#include "async.hpp"
#include "vtables.hpp"

#include <atomic>
#include <cstdio>
#include <cstdlib>
#include <cstring>

namespace steam {

namespace {

#if defined(_WIN32)
#pragma pack(push, 8)
#else
#pragma pack(push, 4)
#endif
struct SessionIssued {
    std::uint64_t session;
    std::int32_t result;
    bool collecting_any;
    bool collecting_details;
};
struct SessionClosed {
    std::uint64_t session;
    std::int32_t result;
};
#pragma pack(pop)

#if defined(_WIN32)
static_assert(sizeof(SessionIssued) == 16 && sizeof(SessionClosed) == 16);
#else
static_assert(sizeof(SessionIssued) == 16 && sizeof(SessionClosed) == 12);
#endif

constexpr std::int32_t ok = 1;

void trace(const char *method, std::uint64_t id) {
    if (std::getenv("STEAM_FAKE_TRACE"))
        std::fprintf(stderr, "[steam] GameStats::%s id=%llu\n", method, static_cast<unsigned long long>(id));
}

std::uint64_t next_id() {
    static std::atomic<std::uint64_t> counter{1000};
    return counter.fetch_add(1, std::memory_order_relaxed);
}

}  // namespace

Call GameStats001::GetNewSession(std::int8_t, std::uint64_t, std::int32_t, std::uint32_t) {
    const std::uint64_t session = next_id();
    trace("GetNewSession", session);
    auto event = async::Event::result(2001);
    if (!event)
        return 0;
    SessionIssued reply{};
    reply.session = session;
    reply.result = ok;
    reply.collecting_any = true;
    reply.collecting_details = true;
    return event->publish(reply);
}

Call GameStats001::EndSession(std::uint64_t session, std::uint32_t, int) {
    trace("EndSession", session);
    auto event = async::Event::result(2002);
    if (!event)
        return 0;
    SessionClosed reply{};
    reply.session = session;
    reply.result = ok;
    return event->publish(reply);
}

std::int32_t GameStats001::AddNewRow(std::uint64_t *row, std::uint64_t, const char *) {
    if (!row)
        return 2;
    *row = next_id();
    return ok;
}

}  // namespace steam
