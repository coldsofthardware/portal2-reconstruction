// Persistent user stats, achievements and leaderboards.
// Ported from the prototype implementation into the handoff architecture.
#include "async.hpp"
#include "platform/files.hpp"
#include "vtables.hpp"

#include <array>
#include <cstdio>
#include <cstring>
#include <ctime>
#include <filesystem>
#include <fstream>
#include <map>
#include <mutex>
#include <string>
#include <vector>

namespace steam {
namespace {

namespace fs = std::filesystem;

constexpr int ok = 1;
constexpr int failed = 2;

#if defined(_WIN32)
#pragma pack(push, 8)
#else
#pragma pack(push, 4)
#endif
struct StatsReceived {
    std::uint64_t game_id;
    std::int32_t result;
    SteamId steam_id;
};
struct StatsStored {
    std::uint64_t game_id;
    std::int32_t result;
};
struct LeaderboardFound {
    std::uint64_t handle;
    bool found;
};
struct ScoresDownloaded {
    std::uint64_t leaderboard;
    std::uint64_t entries;
    std::int32_t count;
};
struct ScoreUploaded {
    bool success;
    std::uint64_t leaderboard;
    std::int32_t score;
    bool changed;
    std::int32_t rank_new;
    std::int32_t rank_previous;
};
#pragma pack(pop)

static_assert(offsetof(StatsReceived, steam_id) == 12);
#if defined(_WIN32)
static_assert(sizeof(StatsReceived) == 24 && sizeof(ScoreUploaded) == 32);
#endif

const fs::path root{"steam_fake_stats"};
std::mutex mutex;

void ensure_root() {
    std::error_code ec;
    fs::create_directories(root, ec);
}

// ---- stats key-value store: lines "i name value" / "f name value" ----

bool load_stat(char kind, const char *name, double &out) {
    std::ifstream in(root / "stats.txt");
    if (!in)
        return false;
    std::string prefix = std::string() + kind + ' ' + name + ' ';
    std::string line;
    while (std::getline(in, line)) {
        if (line.rfind(prefix, 0) == 0) {
            out = std::strtod(line.c_str() + prefix.size(), nullptr);
            return true;
        }
    }
    return false;
}

void save_stat(char kind, const char *name, double value) {
    ensure_root();
    const fs::path path = root / "stats.txt";
    const fs::path tmp = root / "stats.tmp";
    std::ifstream in(path, std::ios::binary);
    std::ofstream out(tmp, std::ios::trunc | std::ios::binary);
    if (!out)
        return;
    const std::string prefix = std::string() + kind + ' ' + name + ' ';
    bool written = false;
    std::string line;
    while (in && std::getline(in, line)) {
        if (line.rfind(prefix, 0) == 0) {
            out << kind << ' ' << name << ' ' << value << '\n';
            written = true;
        } else {
            out << line << '\n';
        }
    }
    if (!written)
        out << kind << ' ' << name << ' ' << value << '\n';
    out.close();
    in.close();
    if (out)
        platform::replace_file(tmp, path);
}

// ---- achievements: lines "name unlocktime" ----

bool achievement_get(const char *name, std::uint32_t *unlock_time) {
    std::ifstream in(root / "achievements.txt");
    if (!in)
        return false;
    const std::string needle = std::string(name) + ' ';
    std::string line;
    while (std::getline(in, line)) {
        if (line.rfind(needle, 0) == 0) {
            if (unlock_time)
                *unlock_time = static_cast<std::uint32_t>(std::strtoul(line.c_str() + needle.size(), nullptr, 10));
            return true;
        }
    }
    return false;
}

void achievement_set(const char *name, bool achieved) {
    ensure_root();
    const fs::path path = root / "achievements.txt";
    const fs::path tmp = root / "achievements.tmp";
    std::ifstream in(path, std::ios::binary);
    std::ofstream out(tmp, std::ios::trunc | std::ios::binary);
    if (!out)
        return;
    const std::string needle = std::string(name) + ' ';
    bool written = false;
    std::string line;
    while (in && std::getline(in, line)) {
        if (line.rfind(needle, 0) == 0) {
            if (achieved) {
                out << name << ' ' << static_cast<unsigned long>(std::time(nullptr)) << '\n';
                written = true;
            }
        } else {
            out << line << '\n';
        }
    }
    if (achieved && !written)
        out << name << ' ' << static_cast<unsigned long>(std::time(nullptr)) << '\n';
    out.close();
    in.close();
    if (out)
        platform::replace_file(tmp, path);
}

// ---- leaderboards: memory store persisted to leaderboards.txt ----
// lines: "board\tsteamid\tscore" with board names free of tabs by construction

struct Entry {
    std::uint64_t steam_id;
    std::int32_t score;
};
struct Board {
    std::string name;
    std::vector<Entry> entries;
};

constexpr std::size_t max_boards = 64;
std::array<Board, max_boards> boards{};
std::array<bool, max_boards> board_used{};
bool boards_loaded = false;

void boards_load() {
    if (boards_loaded)
        return;
    boards_loaded = true;
    std::ifstream in(root / "leaderboards.txt");
    if (!in)
        return;
    std::string line;
    while (std::getline(in, line)) {
        const auto first = line.find('\t');
        const auto second = line.rfind('\t');
        if (first == std::string::npos || first == second)
            continue;
        const std::string name = line.substr(0, first);
        for (std::size_t i = 0; i < max_boards; ++i) {
            if (board_used[i] && boards[i].name == name) {
                if (boards[i].entries.size() < 16) {
                    Entry e{};
                    e.steam_id = std::strtoull(line.c_str() + first + 1, nullptr, 10);
                    e.score = static_cast<std::int32_t>(std::strtol(line.c_str() + second + 1, nullptr, 10));
                    boards[i].entries.push_back(e);
                }
                break;
            }
            if (!board_used[i]) {
                board_used[i] = true;
                boards[i].name = name;
                Entry e{};
                e.steam_id = std::strtoull(line.c_str() + first + 1, nullptr, 10);
                e.score = static_cast<std::int32_t>(std::strtol(line.c_str() + second + 1, nullptr, 10));
                boards[i].entries.push_back(e);
                break;
            }
        }
    }
}

void boards_save() {
    ensure_root();
    std::ofstream out(root / "leaderboards.txt", std::ios::trunc | std::ios::binary);
    if (!out)
        return;
    for (std::size_t i = 0; i < max_boards; ++i) {
        if (!board_used[i])
            continue;
        for (const Entry &e : boards[i].entries)
            out << boards[i].name << '\t' << e.steam_id << '\t' << e.score << '\n';
    }
}

std::size_t board_find_or_create(const char *name, bool create) {
    boards_load();
    std::size_t free_slot = max_boards;
    for (std::size_t i = 0; i < max_boards; ++i) {
        if (board_used[i] && boards[i].name == name)
            return i;
        if (!board_used[i] && free_slot == max_boards)
            free_slot = i;
    }
    if (!create || free_slot == max_boards)
        return max_boards;
    board_used[free_slot] = true;
    boards[free_slot].name = name;
    boards[free_slot].entries.clear();
    return free_slot;
}

struct Download {
    bool used = false;
    std::uint64_t board;
    int start = 0;
};
constexpr std::size_t max_downloads = 16;
std::array<Download, max_downloads> downloads{};

Call leaderboard_find(const char *name, bool create) {
    auto event = async::Event::result(1104);
    if (!event)
        return 0;
    LeaderboardFound reply{};
    if (name && *name) {
        std::lock_guard lock(mutex);
        const std::size_t index = board_find_or_create(name, create);
        if (index < max_boards) {
            reply.handle = index + 1;
            reply.found = true;
        }
    }
    return event->publish(reply);
}

}  // namespace

bool UserStats011::RequestCurrentStats() {
    ensure_root();
    if (auto event = async::Event::broadcast(1101))
        event->publish(StatsReceived{app_id, ok, local_id});
    return true;
}

bool UserStats011::GetStat(const char *name, std::int32_t *out) {
    if (!name || !out)
        return false;
    std::lock_guard lock(mutex);
    double value = 0;
    if (!load_stat('i', name, value))
        return false;
    *out = static_cast<std::int32_t>(value);
    return true;
}

bool UserStats011::GetStat(const char *name, float *out) {
    if (!name || !out)
        return false;
    std::lock_guard lock(mutex);
    double value = 0;
    if (!load_stat('f', name, value))
        return false;
    *out = static_cast<float>(value);
    return true;
}

bool UserStats011::SetStat(const char *name, std::int32_t value) {
    if (!name)
        return false;
    std::lock_guard lock(mutex);
    save_stat('i', name, static_cast<double>(value));
    return true;
}

bool UserStats011::SetStat(const char *name, float value) {
    if (!name)
        return false;
    std::lock_guard lock(mutex);
    save_stat('f', name, static_cast<double>(value));
    return true;
}

bool UserStats011::GetAchievement(const char *name, bool *achieved) {
    if (!name || !achieved)
        return false;
    std::lock_guard lock(mutex);
    *achieved = achievement_get(name, nullptr);
    return true;
}

bool UserStats011::SetAchievement(const char *name) {
    if (!name)
        return false;
    std::lock_guard lock(mutex);
    achievement_set(name, true);
    return true;
}

bool UserStats011::ClearAchievement(const char *name) {
    if (!name)
        return false;
    std::lock_guard lock(mutex);
    achievement_set(name, false);
    return true;
}

bool UserStats011::GetAchievementAndUnlockTime(const char *name, bool *achieved, std::uint32_t *unlock_time) {
    if (!name || !achieved)
        return false;
    std::lock_guard lock(mutex);
    *achieved = achievement_get(name, unlock_time);
    return true;
}

bool UserStats011::StoreStats() {
    if (auto event = async::Event::broadcast(1102))
        event->publish(StatsStored{app_id, ok});
    return true;
}

bool UserStats011::ResetAllStats(bool achievements_too) {
    std::lock_guard lock(mutex);
    std::error_code ec;
    fs::remove(root / "stats.txt", ec);
    if (achievements_too)
        fs::remove(root / "achievements.txt", ec);
    return true;
}

Call UserStats011::FindOrCreateLeaderboard(const char *name, int, int) {
    return leaderboard_find(name, true);
}

Call UserStats011::FindLeaderboard(const char *name) {
    return leaderboard_find(name, false);
}

const char *UserStats011::GetLeaderboardName(std::uint64_t handle) {
    std::lock_guard lock(mutex);
    boards_load();
    if (!handle || handle > max_boards || !board_used[handle - 1])
        return "";
    return boards[handle - 1].name.c_str();
}

int UserStats011::GetLeaderboardEntryCount(std::uint64_t handle) {
    std::lock_guard lock(mutex);
    boards_load();
    if (!handle || handle > max_boards || !board_used[handle - 1])
        return 0;
    return static_cast<int>(boards[handle - 1].entries.size());
}

Call UserStats011::DownloadLeaderboardEntries(std::uint64_t handle, int, int start, int end) {
    auto event = async::Event::result(1105);
    if (!event)
        return 0;
    ScoresDownloaded reply{};
    reply.leaderboard = handle;
    std::lock_guard lock(mutex);
    boards_load();
    if (handle && handle <= max_boards && board_used[handle - 1]) {
        Board &board = boards[handle - 1];
        int count = end - start + 1;
        if (count > static_cast<int>(board.entries.size()) - start)
            count = static_cast<int>(board.entries.size()) - start;
        if (count < 0)
            count = 0;
        for (std::size_t i = 0; i < max_downloads; ++i) {
            if (!downloads[i].used) {
                downloads[i].used = true;
                downloads[i].board = handle;
                downloads[i].start = start;
                reply.entries = i + 1;
                break;
            }
        }
        reply.count = count;
    }
    return event->publish(reply);
}

bool UserStats011::GetDownloadedLeaderboardEntry(std::uint64_t download, int index, LeaderboardEntry_t *entry, std::int32_t *, int) {
    std::lock_guard lock(mutex);
    if (!download || download > max_downloads || !downloads[download - 1].used || !entry)
        return false;
    boards_load();
    const std::uint64_t handle = downloads[download - 1].board;
    if (!handle || handle > max_boards || !board_used[handle - 1])
        return false;
    Board &board = boards[handle - 1];
    const int actual = downloads[download - 1].start + index;
    if (actual < 0 || actual >= static_cast<int>(board.entries.size()))
        return false;
    entry->m_steamIDUser = board.entries[actual].steam_id;
    entry->m_nGlobalRank = actual + 1;
    entry->m_nScore = board.entries[actual].score;
    entry->m_cDetails = 0;
    entry->m_hUGC = 0;
    return true;
}

Call UserStats011::UploadLeaderboardScore(std::uint64_t handle, int, std::int32_t score, const std::int32_t *, int) {
    auto event = async::Event::result(1106);
    if (!event)
        return 0;
    ScoreUploaded reply{};
    reply.leaderboard = handle;
    reply.score = score;
    std::lock_guard lock(mutex);
    boards_load();
    if (handle && handle <= max_boards && board_used[handle - 1]) {
        Board &board = boards[handle - 1];
        int found = -1;
        for (std::size_t i = 0; i < board.entries.size(); ++i) {
            if (board.entries[i].steam_id == local_id.value) {
                found = static_cast<int>(i);
                break;
            }
        }
        reply.rank_previous = found >= 0 ? found + 1 : 0;
        if (found < 0 && board.entries.size() < 16) {
            board.entries.push_back({local_id.value, score});
            reply.changed = true;
        } else if (found >= 0 && score > board.entries[found].score) {
            board.entries[found].score = score;
            reply.changed = true;
        }
        reply.rank_new = reply.changed ? 1 : (reply.rank_previous ? reply.rank_previous : 1);
        reply.success = true;
        boards_save();
    }
    return event->publish(reply);
}

bool UserStats011::SetUserStatsData(const void *data, std::uint32_t size) {
    if (!data && size)
        return false;
    std::lock_guard lock(mutex);
    ensure_root();
    std::ofstream out(root / "userdata.bin", std::ios::binary | std::ios::trunc);
    if (!out)
        return false;
    out.write(static_cast<const char *>(data), size);
    return out.good();
}

bool UserStats011::GetUserStatsData(void *data, std::uint32_t size, std::uint32_t *required) {
    std::lock_guard lock(mutex);
    std::error_code ec;
    const auto actual = fs::file_size(root / "userdata.bin", ec);
    if (ec) {
        if (required)
            *required = 0;
        return false;
    }
    if (required)
        *required = static_cast<std::uint32_t>(actual);
    if (!data || size < actual)
        return false;
    std::ifstream in(root / "userdata.bin", std::ios::binary);
    if (!in)
        return false;
    in.read(static_cast<char *>(data), actual);
    return in.good() || in.gcount() == static_cast<std::streamsize>(actual);
}

}  // namespace steam
