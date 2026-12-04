#include "storage.hpp"

#include "async.hpp"
#include "vtables.hpp"

#include <algorithm>
#include <charconv>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
#include <sys/stat.h>
#include <unistd.h>
#include <vector>

namespace steam::storage {
namespace {

class TempFile {
public:
    explicit TempFile(const fs::path &destination) {
        std::error_code error;
        fs::create_directories(destination.parent_path(), error);
        if (error)
            return;
        path_ = (destination.parent_path() / ".pending-XXXXXX").string();
        const int descriptor = mkstemp(path_.data());
        if (descriptor == -1) {
            path_.clear();
            return;
        }
        file_ = fdopen(descriptor, "wb");
        if (!file_)
            close(descriptor);
    }

    ~TempFile() {
        if (file_)
            std::fclose(file_);
        if (!path_.empty())
            unlink(path_.c_str());
    }

    bool append(const void *data, std::size_t size) {
        return file_ && (size == 0 || std::fwrite(data, 1, size, file_) == size);
    }

    bool install(const fs::path &destination) {
        if (!file_)
            return false;
        const bool ok = std::fclose(file_) == 0;
        file_ = nullptr;
        if (!ok || rename(path_.c_str(), destination.c_str()) != 0)
            return false;
        path_.clear();
        return true;
    }

private:
    std::string path_;
    std::FILE *file_ = nullptr;
};

}  // namespace

std::optional<fs::path> cloud_path(const char *name) {
    if (!name || !*name)
        return std::nullopt;
    std::string lower(name);
    for (char &letter : lower) {
        if (letter >= 'A' && letter <= 'Z')
            letter += 'a' - 'A';
    }
    const fs::path relative(lower);
    if (!relative.is_relative())
        return std::nullopt;
    fs::path result = cloud_root;
    std::error_code error;
    if (fs::is_symlink(fs::symlink_status(result, error)))
        return std::nullopt;
    for (const auto &component : relative) {
        if (component.empty() || component == "." || component == "..")
            return std::nullopt;
        result /= component;
        if (fs::is_symlink(fs::symlink_status(result, error)))
            return std::nullopt;
    }
    return result;
}

bool regular_file(const fs::path &path) {
    std::error_code error;
    return fs::is_regular_file(fs::symlink_status(path, error));
}

bool write(const fs::path &path, const void *data, std::size_t size) {
    TempFile file(path);
    return file.append(data, size) && file.install(path);
}

bool copy(const fs::path &source, const fs::path &destination) {
    if (!regular_file(source))
        return false;
    std::ifstream input(source, std::ios::binary);
    if (!input)
        return false;
    TempFile output(destination);
    char buffer[16384];
    while (input.read(buffer, sizeof(buffer)) || input.gcount()) {
        if (!output.append(buffer, input.gcount()))
            return false;
    }
    return input.eof() && !input.bad() && output.install(destination);
}

std::int32_t read(const fs::path &path, void *data, std::int32_t size, std::uint32_t offset) {
    if (!data || size <= 0 || !regular_file(path))
        return 0;
    std::ifstream file(path, std::ios::binary);
    if (offset)
        file.seekg(offset);
    if (!file)
        return 0;
    file.read(static_cast<char *>(data), size);
    return static_cast<std::int32_t>(file.gcount());
}

std::int32_t size(const fs::path &path) {
    if (!regular_file(path))
        return 0;
    std::error_code error;
    const auto length = fs::file_size(path, error);
    return !error && length <= INT32_MAX ? static_cast<std::int32_t>(length) : 0;
}

std::optional<Id> identifier(std::string_view value) {
    Id id;
    const auto [end, error] = std::from_chars(value.data(), value.data() + value.size(), id);
    if (error != std::errc{} || end != value.data() + value.size() || id == 0 || id == UINT64_MAX)
        return std::nullopt;
    return id;
}

}  // namespace steam::storage

namespace steam {

namespace {

bool tracing() {
    static const bool enabled = std::getenv("STEAM_FAKE_TRACE") != nullptr;
    return enabled;
}

#define TRACE(...)                                     \
    do {                                               \
        if (tracing()) {                               \
            std::fprintf(stderr, "[steam] " __VA_ARGS__); \
            std::fputc('\n', stderr);                  \
        }                                              \
    } while (0)

}  // namespace

namespace {

std::vector<std::string> cloud_files() {
    std::vector<std::string> files;
    std::error_code error;
    for (storage::fs::recursive_directory_iterator directory(storage::cloud_root, error), end;
         !error && directory != end; directory.increment(error)) {
        if (storage::regular_file(directory->path()) &&
            !directory->path().filename().string().starts_with(".pending-"))
            files.push_back(directory->path().lexically_relative(storage::cloud_root).generic_string());
    }
    std::sort(files.begin(), files.end());
    return files;
}


}  // namespace

bool RemoteStorage012::FileWrite(const char *name, const void *data, std::int32_t size) {
    TRACE("FileWrite name=%s size=%d", name ? name : "(null)", size);
    auto path = storage::cloud_path(name);
    return path && size >= 0 && (size == 0 || data) && storage::write(*path, data, size);
}

std::int32_t RemoteStorage012::FileRead(const char *name, void *data, std::int32_t size) {
    auto path = storage::cloud_path(name);
    return path ? storage::read(*path, data, size) : 0;
}

bool RemoteStorage012::FileDelete(const char *name) {
    auto path = storage::cloud_path(name);
    std::error_code error;
    return path && storage::regular_file(*path) && storage::fs::remove(*path, error);
}

bool RemoteStorage012::FileExists(const char *name) {
    auto path = storage::cloud_path(name);
    return path && storage::regular_file(*path);
}

bool RemoteStorage012::FilePersisted(const char *name) { return FileExists(name); }

std::int32_t RemoteStorage012::GetFileSize(const char *name) {
    auto path = storage::cloud_path(name);
    return path ? storage::size(*path) : 0;
}

std::int64_t RemoteStorage012::GetFileTimestamp(const char *name) {
    auto path = storage::cloud_path(name);
    struct stat info{};
    return path && storage::regular_file(*path) && stat(path->c_str(), &info) == 0 ? info.st_mtime : 0;
}

std::int32_t RemoteStorage012::GetFileCount() {
    return static_cast<std::int32_t>(cloud_files().size());
}

const char *RemoteStorage012::GetFileNameAndSize(int index, std::int32_t *size) {
    const auto files = cloud_files();
    if (index < 0 || static_cast<std::size_t>(index) >= files.size()) {
        if (size)
            *size = 0;
        return "";
    }
    thread_local std::string name;
    name = files[index];
    if (size)
        *size = GetFileSize(name.c_str());
    return name.c_str();
}

bool RemoteStorage012::GetQuota(std::int32_t *total, std::int32_t *available) {
    TRACE("GetQuota");
    constexpr std::int64_t capacity = 100ll * 1024 * 1024;
    std::int64_t used = 0;
    std::error_code error;
    for (storage::fs::recursive_directory_iterator directory(storage::cloud_root, error), end;
         !error && directory != end; directory.increment(error)) {
        if (storage::regular_file(directory->path()))
            used += static_cast<std::int64_t>(storage::fs::file_size(directory->path(), error));
    }
    const std::int64_t remaining = capacity - used;
    if (total)
        *total = static_cast<std::int32_t>(capacity);
    if (available)
        *available = static_cast<std::int32_t>(remaining < 0 ? 0 : remaining);
    return true;
}

}  // namespace steam
