#include "storage.hpp"

#include "async.hpp"
#include "vtables.hpp"

#include <algorithm>
#include <charconv>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <ctime>
#include <fstream>
#include <map>
#include <mutex>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace steam {
namespace {

using namespace storage;
using Id = std::uint64_t;
using Metadata = std::map<std::string, std::string, std::less<>>;
using Timeline = std::map<Id, std::uint32_t>;

constexpr int ok = 1;
constexpr int failed = 2;
constexpr int not_found = 9;

constexpr std::uint32_t state_subscribed = 1;
constexpr std::uint32_t state_legacy = 2;
constexpr std::uint32_t state_installed = 4;

bool tracing() {
    static const bool enabled = std::getenv("STEAM_FAKE_TRACE") != nullptr;
    return enabled;
}

#define TRACE(...)                                          \
    do {                                                    \
        if (tracing()) {                                    \
            std::fprintf(stderr, "[ugc] " __VA_ARGS__);     \
            std::fputc('\n', stderr);                       \
        }                                                   \
    } while (0)

fs::path item_path(Id id) {
    return workshop_root / "items" / std::to_string(id);
}

fs::path install_path(Id id) {
    return workshop_root / "install" / std::to_string(id);
}

std::uint32_t now() {
    const auto time = std::time(nullptr);
    return time > 0 && static_cast<std::uint64_t>(time) <= UINT32_MAX ? time : 0;
}

std::optional<Metadata> read_metadata(const fs::path &path) {
    if (!regular_file(path))
        return std::nullopt;
    std::ifstream input(path);
    Metadata result;
    for (std::string line; std::getline(input, line);) {
        const auto separator = line.find('=');
        if (separator == std::string::npos || separator == 0)
            return std::nullopt;
        result.insert_or_assign(line.substr(0, separator), line.substr(separator + 1));
    }
    if (!input.eof() || !result.contains("filename"))
        return std::nullopt;
    return result;
}

std::string_view field(const Metadata &metadata, std::string_view key) {
    auto value = metadata.find(key);
    return value == metadata.end() ? std::string_view{} : std::string_view(value->second);
}

template <typename Number>
Number integer(const Metadata &metadata, std::string_view key, Number missing = {}) {
    const auto value = field(metadata, key);
    if (value.empty())
        return missing;
    Number result;
    const auto [end, error] = std::from_chars(value.data(), value.data() + value.size(), result);
    return error == std::errc{} && end == value.data() + value.size() ? result : missing;
}

template <std::size_t N>
void copy_text(char (&output)[N], std::string_view input) {
    const auto length = std::min(input.size(), N - 1);
    std::memcpy(output, input.data(), length);
    output[length] = '\0';
}

bool exists(Id id) {
    return read_metadata(item_path(id) / "meta").has_value();
}

std::vector<Id> item_ids() {
    std::vector<Id> ids;
    std::error_code error;
    const fs::path directory = workshop_root / "items";
    for (fs::directory_iterator entry(directory, error), end; !error && entry != end; entry.increment(error)) {
        const auto text = entry->path().filename().string();
        std::uint64_t id = 0;
        const auto [end_ptr, conv] = std::from_chars(text.data(), text.data() + text.size(), id);
        if (conv == std::errc{} && end_ptr == text.data() + text.size() && id && exists(id))
            ids.push_back(id);
    }
    std::sort(ids.begin(), ids.end());
    return ids;
}

std::uint64_t content_size(const fs::path &path) {
    std::error_code error;
    const auto bytes = fs::file_size(path, error);
    return error ? 0 : bytes;
}

struct Query {
    std::vector<Id> results;
    std::uint32_t page = 1;
    bool total_only = false;
};

std::mutex queries_mutex;
std::map<std::uint64_t, Query> queries;
std::uint64_t next_query = 1;

constexpr std::uint32_t page_results = 50;

std::uint64_t make_query(std::vector<Id> results) {
    std::lock_guard lock(queries_mutex);
    const auto handle = next_query++;
    queries[handle] = Query{std::move(results), 1, false};
    return handle;
}

#if defined(_WIN32)
#pragma pack(push, 8)
#else
#pragma pack(push, 4)
#endif
struct UGCDetails {
    Id id;
    std::int32_t result;
    std::int32_t file_type;
    AppId creator;
    AppId consumer;
    char title[129];
    char description[8000];
    std::uint64_t owner;
    std::uint32_t created;
    std::uint32_t updated;
    std::uint32_t added_to_list;
    std::int32_t visibility;
    bool banned;
    bool accepted;
    bool tags_truncated;
    char tags[1025];
    std::uint64_t file;
    std::uint64_t preview;
    char filename[260];
    std::int32_t file_size;
    std::int32_t preview_size;
    char url[256];
    std::uint32_t votes_up;
    std::uint32_t votes_down;
    float score;
    std::uint32_t children;
};

struct QueryCompleted {
    std::uint64_t handle;
    std::int32_t result;
    std::uint32_t returned;
    std::uint32_t total;
    bool cached;
};

struct ItemInstalled {
    AppId app;
    Id id;
};

struct DownloadResult {
    AppId app;
    Id id;
    std::int32_t result;
};

struct MutationResult {
    std::int32_t result;
    Id id;
};
#pragma pack(pop)

void fill_details(UGCDetails &details, Id id) {
    std::memset(&details, 0, sizeof(details));
    details.id = id;
    const auto metadata = read_metadata(item_path(id) / "meta");
    if (!metadata) {
        details.result = not_found;
        return;
    }
    details.result = ok;
    details.file_type = integer(*metadata, "type", 0);
    details.creator = app_id;
    details.consumer = integer(*metadata, "consumer", app_id);
    copy_text(details.title, field(*metadata, "title"));
    copy_text(details.description, field(*metadata, "description"));
    details.owner = local_id.value;
    details.created = integer(*metadata, "created", integer(*metadata, "updated", now()));
    details.updated = integer(*metadata, "updated", details.created);
    details.added_to_list = details.created;
    details.visibility = integer(*metadata, "visibility", 0);
    details.accepted = true;
    copy_text(details.tags, field(*metadata, "tags"));
    details.file = id;
    details.preview = id;
    copy_text(details.filename, field(*metadata, "filename"));
    details.file_size = static_cast<std::int32_t>(content_size(item_path(id) / "file"));
    details.score = 0.5f;
    details.votes_up = 1;
}

template <typename Reply, typename Operation>
Call respond(int type, Operation operation) {
    auto event = async::Event::result(type);
    if (!event)
        return 0;
    Reply reply{};
    reply.result = failed;
    operation(reply);
    return event->publish(reply);
}

std::vector<Id> subscribed_ids() {
    std::vector<Id> ids;
    std::ifstream input(fs::path(workshop_root) / "subscriptions");
    std::uint64_t id = 0;
    std::uint32_t stamp = 0;
    while (input >> id >> stamp) {
        if (exists(id))
            ids.push_back(id);
    }
    return ids;
}

}  // namespace

std::uint64_t UGC005::CreateQueryUserUGCRequest(std::uint32_t, int list_type, int, int, AppId, AppId, std::uint32_t page) {
    TRACE("CreateQueryUserUGCRequest list=%d page=%u", list_type, page);
    // k_EUserUGCList_Published = 0, k_EUserUGCList_Subscribed = 6
    if (list_type == 6)
        return make_query(subscribed_ids());
    return make_query(item_ids());
}

std::uint64_t UGC005::CreateQueryAllUGCRequest(int query_type, int, AppId, AppId, std::uint32_t page) {
    TRACE("CreateQueryAllUGCRequest type=%d page=%u", query_type, page);
    return make_query(item_ids());
}

std::uint64_t UGC005::CreateQueryUGCDetailsRequest(std::uint64_t *ids, std::uint32_t count) {
    TRACE("CreateQueryUGCDetailsRequest count=%u", count);
    std::vector<Id> results;
    if (ids && count <= 10000) {
        for (std::uint32_t i = 0; i < count; ++i) {
            if (exists(ids[i]))
                results.push_back(ids[i]);
        }
    }
    return make_query(std::move(results));
}

Call UGC005::SendQueryUGCRequest(std::uint64_t handle) {
    TRACE("SendQueryUGCRequest handle=%llu", (unsigned long long)handle);
    return respond<QueryCompleted>(3401, [&](QueryCompleted &reply) {
        std::lock_guard lock(queries_mutex);
        const auto found = queries.find(handle);
        if (found == queries.end())
            return;
        reply.handle = handle;
        reply.result = ok;
        reply.total = found->second.results.size();
        reply.returned = std::min<std::uint32_t>(page_results, reply.total);
    });
}

bool UGC005::GetQueryUGCResult(std::uint64_t handle, std::uint32_t index, void *out) {
    TRACE("GetQueryUGCResult handle=%llu index=%u", (unsigned long long)handle, index);
    std::lock_guard lock(queries_mutex);
    const auto found = queries.find(handle);
    if (found == queries.end() || !out || index >= found->second.results.size() || index >= page_results)
        return false;
    fill_details(*static_cast<UGCDetails *>(out), found->second.results[index]);
    return true;
}

bool UGC005::ReleaseQueryUGCRequest(std::uint64_t handle) {
    std::lock_guard lock(queries_mutex);
    return queries.erase(handle) != 0;
}

Call UGC005::SubscribeItem(Id id) {
    TRACE("SubscribeItem id=%llu", (unsigned long long)id);
    return respond<MutationResult>(1313, [&](MutationResult &reply) {
        reply.id = id;
        reply.result = exists(id) ? ok : not_found;
        if (!exists(id))
            return;
        std::ofstream output(fs::path(workshop_root) / "subscriptions", std::ios::app);
        if (output)
            output << id << ' ' << now() << '\n';
    });
}

Call UGC005::UnsubscribeItem(Id id) {
    TRACE("UnsubscribeItem id=%llu", (unsigned long long)id);
    return respond<MutationResult>(1315, [&](MutationResult &reply) {
        reply.id = id;
        reply.result = ok;
    });
}

std::uint32_t UGC005::GetNumSubscribedItems() {
    return subscribed_ids().size();
}

std::uint32_t UGC005::GetSubscribedItems(std::uint64_t *out, std::uint32_t max) {
    const auto ids = subscribed_ids();
    const auto count = std::min<std::uint32_t>(ids.size(), max);
    if (out)
        std::copy_n(ids.data(), count, out);
    return count;
}

std::uint32_t UGC005::GetItemState(Id id) {
    std::uint32_t state = state_legacy;
    const auto ids = subscribed_ids();
    if (std::find(ids.begin(), ids.end(), id) != ids.end())
        state |= state_subscribed;
    if (regular_file(install_path(id)))
        state |= state_installed;
    else {
        std::error_code error;
        if (fs::is_directory(install_path(id), error))
            state |= state_installed;
    }
    return state;
}

bool UGC005::GetItemInstallInfo(Id id, std::uint64_t *size_on_disk, char *folder, std::uint32_t folder_size, std::uint32_t *stamp) {
    TRACE("GetItemInstallInfo id=%llu", (unsigned long long)id);
    const auto metadata = read_metadata(item_path(id) / "meta");
    if (!metadata)
        return false;
    const auto directory = install_path(id);
    const auto filename = std::string(field(*metadata, "filename"));
    if (!regular_file(directory / filename))
        return false;
    if (size_on_disk)
        *size_on_disk = content_size(directory / filename);
    if (stamp)
        *stamp = integer(*metadata, "updated", now());
    if (folder && folder_size) {
        const auto text = directory.string();
        if (text.size() >= folder_size)
            return false;
        std::memcpy(folder, text.data(), text.size() + 1);
    }
    return true;
}

bool UGC005::DownloadItem(Id id, bool) {
    TRACE("DownloadItem id=%llu", (unsigned long long)id);
    const auto metadata = read_metadata(item_path(id) / "meta");
    if (!metadata)
        return false;
    const auto filename = std::string(field(*metadata, "filename"));
    std::error_code error;
    fs::create_directories(install_path(id), error);
    if (error)
        return false;
    if (!storage::copy(item_path(id) / "file", install_path(id) / filename))
        return false;
    if (auto installed = async::Event::broadcast(3405))
        installed->publish(ItemInstalled{app_id, id});
    if (auto result = async::Event::broadcast(3406))
        result->publish(DownloadResult{app_id, id, ok});
    return true;
}

}  // namespace steam
