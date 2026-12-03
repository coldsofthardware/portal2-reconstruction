#include "storage.hpp"
#include "platform/files.hpp"
#include "platform/windows.hpp"

#include "async.hpp"
#include "vtables.hpp"
#include "workshop_payloads.hpp"

#include <algorithm>
#include <array>
#include <charconv>
#include <cstdlib>
#include <ctime>
#include <fcntl.h>
#include <fstream>
#include <map>
#include <mutex>
#include <sstream>
#include <string>
#if !defined(_WIN32)
#include <sys/file.h>
#include <unistd.h>
#endif
#include <vector>

namespace steam {
namespace {

using namespace workshop;
using namespace storage;
using Metadata = std::map<std::string, std::string, std::less<>>;
using Timeline = std::map<Id, std::uint32_t>;

constexpr int ok = 1;
constexpr int failed = 2;
constexpr int invalid_parameter = 8;
constexpr int not_found = 9;

struct Update {
    Id handle;
    Id item;
    fs::path working_directory;
    Metadata fields;
    std::optional<std::string> file;
    std::optional<std::string> preview;
};

std::mutex updates_mutex;
std::array<std::optional<Update>, 32> updates;
Id last_update = 0;

using Downloads = std::map<Id, Download>;
std::mutex downloads_mutex;
std::map<fs::path, Downloads> downloads;

Downloads &current_downloads() {
    return downloads[fs::current_path()];
}

class StoreLock {
public:
    StoreLock() {
        std::error_code error;
        fs::create_directories(workshop_root, error);
        if (error)
            return;
#if defined(_WIN32)
        const auto path = fs::weakly_canonical(workshop_root, error);
        if (error || fs::is_symlink(fs::symlink_status(workshop_root, error)))
            return;
        std::uint64_t hash = 14695981039346656037ULL;
        for (wchar_t c : path.native()) {
            const auto folded = c >= L'A' && c <= L'Z' ? c + (L'a' - L'A') : c;
            hash = (hash ^ folded) * 1099511628211ULL;
        }
        const auto name = L"Local\\portal2-workshop-" + std::to_wstring(hash);
        mutex_ = CreateMutexW(nullptr, FALSE, name.c_str());
        if (mutex_) {
            const auto result = WaitForSingleObject(mutex_, INFINITE);
            if (result != WAIT_OBJECT_0 && result != WAIT_ABANDONED) {
                CloseHandle(mutex_);
                mutex_ = nullptr;
            }
        }
#else
        fd_ = open(workshop_root.c_str(), O_RDONLY | O_DIRECTORY | O_NOFOLLOW | O_CLOEXEC);
        if (fd_ >= 0 && flock(fd_, LOCK_EX) == -1) {
            close(fd_);
            fd_ = -1;
        }
#endif
    }
    ~StoreLock() {
#if defined(_WIN32)
        if (mutex_) {
            ReleaseMutex(mutex_);
            CloseHandle(mutex_);
        }
#else
        if (fd_ >= 0)
            close(fd_);
#endif
    }
    explicit operator bool() const {
#if defined(_WIN32)
        return mutex_ != nullptr;
#else
        return fd_ >= 0;
#endif
    }
private:
#if defined(_WIN32)
    HANDLE mutex_ = nullptr;
#else
    int fd_ = -1;
#endif
};

class StagingDirectory {
public:
    explicit StagingDirectory(const fs::path &parent) {
        std::error_code error;
        fs::create_directories(parent, error);
        if (error)
            return;
        if (auto path = platform::make_temp_directory(parent))
            path_ = std::move(*path);
    }
    ~StagingDirectory() {
        std::error_code error;
        if (*this)
            fs::remove_all(path_, error);
    }
    const fs::path &path() const { return path_; }
    void keep() { path_.clear(); }
    explicit operator bool() const { return !path_.empty(); }
private:
    fs::path path_;
};

fs::path item_path(Id id) {
    return workshop_root / "items" / std::to_string(id);
}

fs::path cache_path(Id id) {
    return workshop_root / "cache" / (std::to_string(id) + ".ugc");
}

std::uint32_t now() {
    const auto time = std::time(nullptr);
    return time > 0 && static_cast<std::uint64_t>(time) <= UINT32_MAX ? time : 0;
}

bool text_valid(const char *text, std::size_t capacity) {
    if (!text)
        return false;
    const auto length = strnlen(text, capacity);
    return length < capacity && std::string_view(text, length).find_first_of("\r\n") == std::string_view::npos;
}

std::optional<std::string> join_tags(StringArray *tags) {
    std::string result;
    if (!tags)
        return result;
    if (tags->count < 0 || tags->count > 1024 || (tags->count && !tags->strings))
        return std::nullopt;
    for (int i = 0; i < tags->count; ++i) {
        if (!text_valid(tags->strings[i], 1025))
            return std::nullopt;
        if (i)
            result += ',';
        result += tags->strings[i];
        if (result.size() >= 1025)
            return std::nullopt;
    }
    return result;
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

bool save_metadata(const fs::path &path, const Metadata &metadata) {
    std::ostringstream output;
    for (const auto &[key, value] : metadata)
        output << key << '=' << value << '\n';
    const std::string content = output.str();
    return write(path, content.data(), content.size());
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
    if (!input.empty())
        std::memcpy(output, input.data(), std::min(N - 1, input.size()));
}

bool source_copy(const char *source, const fs::path &destination) {
    if (auto cloud = cloud_path(source); cloud && regular_file(*cloud))
        return storage::copy(*cloud, destination);
    return storage::copy(fs::path(source), destination);
}

bool exists(Id id) {
    return id && regular_file(item_path(id) / "meta");
}

std::optional<Id> next_item() {
    const auto counter = workshop_root / "nextid";
    std::string text;
    Id candidate = 1;
    if (regular_file(counter)) {
        std::ifstream input(counter);
        if (!std::getline(input, text))
            return std::nullopt;
        auto parsed = identifier(text);
        if (!parsed)
            return std::nullopt;
        candidate = *parsed;
    }
    std::error_code error;
    while (candidate < UINT64_MAX - 1 && fs::exists(item_path(candidate), error))
        ++candidate;
    if (error)
        return std::nullopt;
    if (candidate >= UINT64_MAX - 1)
        return std::nullopt;
    text = std::to_string(candidate + 1) + '\n';
    return write(counter, text.data(), text.size()) ? std::optional(candidate) : std::nullopt;
}

std::optional<Timeline> read_timeline(const char *name) {
    const auto path = workshop_root / name;
    Timeline values;
    if (!regular_file(path))
        return values;
    std::ifstream input(path);
    for (std::string line; std::getline(input, line);) {
        unsigned long long id;
        std::uint32_t time;
        std::string extra;
        std::istringstream entry(line);
        if (!(entry >> id >> time) || !id || id == UINT64_MAX || entry >> extra)
            return std::nullopt;
        values[id] = time;
    }
    return input.eof() ? std::optional(std::move(values)) : std::nullopt;
}

bool save_timeline(const char *name, const Timeline &timeline) {
    std::ostringstream output;
    for (const auto &[id, time] : timeline)
        output << id << ' ' << time << '\n';
    const std::string content = output.str();
    return write(workshop_root / name, content.data(), content.size());
}

const char *action_file(int action) {
    switch (action) {
        case 0: return "played";
        case 1: return "completed";
        default: return nullptr;
    }
}

std::vector<Id> item_ids() {
    const auto directory = workshop_root / "items";
    std::vector<Id> ids;
    std::error_code error;
    for (fs::directory_iterator entry(directory, error), end; !error && entry != end; entry.increment(error)) {
        auto id = identifier(entry->path().filename().string());
        if (id && exists(*id))
            ids.push_back(*id);
    }
    std::sort(ids.begin(), ids.end());
    return ids;
}

template <typename Reply, typename Operation>
Call respond(int type, Operation operation) {
    auto event = async::Event::result(type);
    if (!event)
        return 0;
    auto reply = payload<Reply>(failed);
    const StoreLock lock;
    if (lock)
        operation(reply);
    return event->publish(reply);
}

template <typename Reply>
void dated_page(Reply &reply, std::uint32_t start, const Timeline &data) {
    reply.total = data.size();
    reply.result = ok;
    if (start >= data.size())
        return;
    auto entry = std::next(data.begin(), start);
    while (reply.returned < page_size && entry != data.end()) {
        reply.ids[reply.returned] = entry->first;
        reply.times[reply.returned] = entry->second;
        ++reply.returned;
        ++entry;
    }
}

template <typename Operation>
bool change(Id handle, Operation operation) {
    std::lock_guard lock(updates_mutex);
    auto entry = std::find_if(updates.begin(), updates.end(), [handle](const auto &update) {
        return update && update->handle == handle;
    });
    return entry != updates.end() && (*entry)->working_directory == fs::current_path() && operation(**entry);
}

bool text_change(Id handle, const char *key, const char *value, std::size_t capacity) {
    return text_valid(value, capacity) && change(handle, [&](Update &update) {
        update.fields[key] = value;
        return true;
    });
}

bool replace_item(const Update &update, Metadata metadata) {
    const auto path = item_path(update.item);
    StagingDirectory staged(path.parent_path());
    if (!staged)
        return false;
    const fs::path target = staged.path();
    if (update.file) {
        if (!source_copy(update.file->c_str(), target / "file"))
            return false;
        metadata["filename"] = *update.file;
    } else if (!storage::copy(path / "file", target / "file")) {
        return false;
    }
    if (update.preview ? !source_copy(update.preview->c_str(), target / "preview")
                       : !storage::copy(path / "preview", target / "preview"))
        return false;
    for (const auto &[key, value] : update.fields)
        metadata[key] = value;
    metadata["updated"] = std::to_string(now());
    if (!save_metadata(target / "meta", metadata))
        return false;
#if defined(_WIN32)
    // Windows cannot exchange two populated directories. Keep the previous
    // version under the store lock until the staged directory is installed.
    StagingDirectory backup(path.parent_path());
    if (!backup)
        return false;
    const auto previous = backup.path() / "previous";
    std::error_code error;
    fs::rename(path, previous, error);
    if (error)
        return false;
    fs::rename(target, path, error);
    if (!error)
        return true;
    fs::rename(previous, path, error);
    if (error)
        backup.keep();
    return false;
#else
    return renameat2(AT_FDCWD, target.c_str(), AT_FDCWD, path.c_str(), RENAME_EXCHANGE) == 0;
#endif
}

}  // namespace

void storage::reset_updates() {
    std::lock_guard lock(updates_mutex);
    updates.fill(std::nullopt);
    std::lock_guard cached(downloads_mutex);
    downloads.clear();
}

Call RemoteStorage012::PublishWorkshopFile(const char *file, const char *preview, AppId app,
                                          const char *title, const char *description,
                                          int visibility, StringArray *tags, int type) {
    return respond<Publication>(1309, [&](Publication &reply) {
        const auto joined = join_tags(tags);
        if (!text_valid(file, 260) || !*file || !text_valid(preview, 260) || !*preview ||
            !text_valid(title, 129) || !text_valid(description, 8000) || !joined ||
            visibility < 0 || visibility > 2 || type < 0 || type >= 15) {
            reply.result = invalid_parameter;
            return;
        }
        StagingDirectory staged(workshop_root / "items");
        if (!staged)
            return;
        const fs::path target = staged.path();
        if (!source_copy(file, target / "file") || !source_copy(preview, target / "preview"))
            return;
        Metadata metadata{{"title", title}, {"description", description}, {"tags", *joined},
                          {"visibility", std::to_string(visibility)}, {"type", std::to_string(type)},
                          {"time", std::to_string(now())}, {"filename", file}};
        if (app != app_id)
            metadata["consumer"] = std::to_string(app);
        if (!save_metadata(target / "meta", metadata))
            return;
        auto item = next_item();
        if (item) {
            std::error_code error;
            fs::rename(target, item_path(*item), error);
            if (!error) {
                reply.result = ok;
                reply.id = *item;
            }
        }
    });
}

Id RemoteStorage012::CreatePublishedFileUpdateRequest(Id id) {
    const StoreLock store;
    if (!store || !exists(id))
        return UINT64_MAX;
    std::lock_guard lock(updates_mutex);
    auto slot = std::find(updates.begin(), updates.end(), std::nullopt);
    if (slot == updates.end() || last_update == UINT64_MAX - 1)
        return UINT64_MAX;
    const Id handle = ++last_update;
    *slot = Update{handle, id, fs::current_path(), {}, {}, {}};
    return handle;
}

bool RemoteStorage012::UpdatePublishedFileFile(Id handle, const char *file) {
    return text_valid(file, 260) && *file && change(handle, [&](Update &update) {
        update.file = file;
        return true;
    });
}

bool RemoteStorage012::UpdatePublishedFilePreviewFile(Id handle, const char *file) {
    return text_valid(file, 260) && *file && change(handle, [&](Update &update) {
        update.preview = file;
        return true;
    });
}

bool RemoteStorage012::UpdatePublishedFileTitle(Id handle, const char *title) {
    return text_change(handle, "title", title, 129);
}

bool RemoteStorage012::UpdatePublishedFileDescription(Id handle, const char *description) {
    return text_change(handle, "description", description, 8000);
}

bool RemoteStorage012::UpdatePublishedFileVisibility(Id handle, int visibility) {
    return visibility >= 0 && visibility <= 2 && change(handle, [&](Update &update) {
        update.fields["visibility"] = std::to_string(visibility);
        return true;
    });
}

bool RemoteStorage012::UpdatePublishedFileTags(Id handle, StringArray *tags) {
    const auto joined = join_tags(tags);
    return joined && change(handle, [&](Update &update) {
        update.fields["tags"] = *joined;
        return true;
    });
}

bool RemoteStorage012::UpdatePublishedFileSetChangeDescription(Id handle, const char *description) {
    return text_change(handle, "change_description", description, 8000);
}

Call RemoteStorage012::CommitPublishedFileUpdate(Id handle) {
    return respond<Publication>(1316, [&](Publication &reply) {
        std::lock_guard lock(updates_mutex);
        auto entry = std::find_if(updates.begin(), updates.end(), [handle](const auto &update) {
            return update && update->handle == handle;
        });
        if (entry == updates.end() || (*entry)->working_directory != fs::current_path()) {
            reply.result = invalid_parameter;
            return;
        }
        const auto &update = **entry;
        reply.id = update.item;
        auto metadata = read_metadata(item_path(update.item) / "meta");
        if (!metadata) {
            reply.result = not_found;
        } else if (replace_item(update, std::move(*metadata))) {
            reply.result = ok;
            entry->reset();
        }
    });
}

Call RemoteStorage012::GetPublishedFileDetails(Id id, std::uint32_t) {
    return respond<Details>(1318, [&](Details &reply) {
        const auto path = item_path(id);
        reply.id = id;
        auto metadata = read_metadata(path / "meta");
        if (!metadata) {
            reply.result = not_found;
            return;
        }
        reply.result = ok;
        reply.creator = app_id;
        reply.consumer = integer(*metadata, "consumer", app_id);
        reply.file = id;
        reply.preview = UINT64_MAX;
        reply.owner = local_id.value;
        reply.created = integer<std::uint32_t>(*metadata, "time");
        reply.updated = integer(*metadata, "updated", reply.created);
        reply.visibility = integer<int>(*metadata, "visibility");
        reply.type = integer<int>(*metadata, "type");
        reply.size = size(path / "file");
        reply.preview_size = size(path / "preview");
        const auto tags = field(*metadata, "tags");
        reply.tags_truncated = tags.size() >= sizeof(reply.tags);
        copy_text(reply.title, field(*metadata, "title"));
        copy_text(reply.description, field(*metadata, "description"));
        copy_text(reply.tags, tags);
        copy_text(reply.filename, field(*metadata, "filename"));
    });
}

Call RemoteStorage012::DeletePublishedFile(Id id) {
    return respond<Mutation>(1311, [&](Mutation &reply) {
        reply.id = id;
        reply.result = exists(id) ? ok : not_found;
    });
}

Call RemoteStorage012::EnumerateUserPublishedFiles(std::uint32_t start) {
    return respond<List>(1312, [&](List &reply) {
        const auto ids = item_ids();
        reply.result = ok;
        reply.total = ids.size();
        if (start < ids.size()) {
            reply.returned = std::min<std::size_t>(page_size, ids.size() - start);
            std::copy_n(ids.data() + start, reply.returned, reply.ids);
        }
    });
}

Call RemoteStorage012::SubscribePublishedFile(Id id) {
    return respond<Mutation>(1313, [&](Mutation &reply) {
        reply.id = id;
        if (!exists(id)) {
            reply.result = not_found;
            return;
        }
        if (auto list = read_timeline("subscriptions")) {
            list->try_emplace(id, now());
            if (save_timeline("subscriptions", *list))
                reply.result = ok;
        }
    });
}

Call RemoteStorage012::EnumerateUserSubscribedFiles(std::uint32_t start) {
    return respond<DatedList>(1314, [&](DatedList &reply) {
        if (auto list = read_timeline("subscriptions"))
            dated_page(reply, start, *list);
    });
}

Call RemoteStorage012::UnsubscribePublishedFile(Id id) {
    return respond<Mutation>(1315, [&](Mutation &reply) {
        reply.id = id;
        if (auto list = read_timeline("subscriptions")) {
            list->erase(id);
            if (save_timeline("subscriptions", *list))
                reply.result = ok;
        }
    });
}

Call RemoteStorage012::SetUserPublishedFileAction(Id id, int action) {
    return respond<Action>(1327, [&](Action &reply) {
        reply.id = id;
        reply.action = action;
        const char *file = action_file(action);
        if (!file || !id || id == UINT64_MAX) {
            reply.result = invalid_parameter;
            return;
        }
        if (auto list = read_timeline(file)) {
            (*list)[id] = now();
            if (save_timeline(file, *list))
                reply.result = ok;
        }
    });
}

Call RemoteStorage012::EnumeratePublishedFilesByUserAction(int action, std::uint32_t start) {
    return respond<ActionList>(1328, [&](ActionList &reply) {
        reply.action = action;
        const char *file = action_file(action);
        if (!file) {
            reply.result = invalid_parameter;
            return;
        }
        if (auto list = read_timeline(file))
            dated_page(reply, start, *list);
    });
}

Call RemoteStorage012::UGCDownload(Id id, std::uint32_t) {
    return respond<Download>(1317, [&](Download &reply) {
        reply.file = id;
        const auto path = item_path(id);
        auto metadata = read_metadata(path / "meta");
        if (!metadata) {
            reply.result = not_found;
            return;
        }
        std::lock_guard lock(downloads_mutex);
        if (storage::copy(path / "file", cache_path(id))) {
            reply.result = ok;
            reply.app = app_id;
            reply.owner = local_id.value;
            reply.size = size(cache_path(id));
            copy_text(reply.filename, field(*metadata, "filename"));
            current_downloads().insert_or_assign(id, reply);
        }
    });
}

bool RemoteStorage012::GetUGCDownloadProgress(Id id, std::int32_t *downloaded, std::int32_t *expected) {
    std::lock_guard lock(downloads_mutex);
    const auto &active = current_downloads();
    const auto found = active.find(id);
    const auto bytes = found == active.end() ? 0 : found->second.size;
    if (downloaded)
        *downloaded = bytes;
    if (expected)
        *expected = bytes;
    return found != active.end();
}

bool RemoteStorage012::GetUGCDetails(Id id, AppId *app, char **name, std::int32_t *bytes, SteamId *owner) {
    std::lock_guard lock(downloads_mutex);
    const auto &active = current_downloads();
    const auto found = active.find(id);
    if (found == active.end())
        return false;
    const auto &item = found->second;
    if (app)
        *app = item.app;
    if (name) {
        thread_local std::string filename;
        filename = item.filename;
        *name = filename.data();
    }
    if (bytes)
        *bytes = item.size;
    if (owner)
        *owner = SteamId{item.owner};
    return true;
}

std::int32_t RemoteStorage012::UGCRead(Id id, void *data, std::int32_t bytes, std::uint32_t offset, int action) {
    if (action < 0 || action > 2 || bytes < 0 || (!data && bytes))
        return 0;
    std::lock_guard lock(downloads_mutex);
    auto &active = current_downloads();
    auto found = active.find(id);
    if (found == active.end())
        return 0;
    const auto copied = read(cache_path(id), data, bytes, offset);
    if (action == 2 || (action == 0 && offset + std::uint64_t(copied) >= std::uint64_t(found->second.size)))
        active.erase(found);
    return copied;
}

std::int32_t RemoteStorage012::GetCachedUGCCount() {
    std::lock_guard lock(downloads_mutex);
    return static_cast<std::int32_t>(current_downloads().size());
}

Id RemoteStorage012::GetCachedUGCHandle(std::int32_t index) {
    std::lock_guard lock(downloads_mutex);
    const auto &active = current_downloads();
    return index >= 0 && static_cast<std::size_t>(index) < active.size() ?
        std::next(active.begin(), index)->first : UINT64_MAX;
}

}  // namespace steam
