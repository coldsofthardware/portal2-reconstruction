#include "storage.hpp"
#include "platform/files.hpp"

#include "async.hpp"
#include "vtables.hpp"

#include <algorithm>
#include <charconv>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <string>
#include <sys/stat.h>
#include <vector>

namespace steam::storage {
std::optional<fs::path> cloud_path(const char *name) {
    if (!name || !*name)
        return std::nullopt;
    std::string lower(name);
    for (char &letter : lower) {
        if (letter >= 'A' && letter <= 'Z')
            letter += 'a' - 'A';
    }
    const fs::path relative(lower);
    if (relative.has_root_path())
        return std::nullopt;
    fs::path result = cloud_root;
    std::error_code error;
    if (fs::is_symlink(fs::symlink_status(result, error)))
        return std::nullopt;
    for (const auto &component : relative) {
        if (component.empty() || component == "." || component == "..")
            return std::nullopt;
#if defined(_WIN32)
        const auto &native = component.native();
        if (native.back() == L'.' || native.back() == L' ' || native.find(L':') != std::wstring::npos)
            return std::nullopt;
#endif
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
    std::error_code error;
    fs::create_directories(path.parent_path(), error);
    if (error)
        return false;
    platform::TempFile file(path.parent_path());
    return file.write(data, size) && file.install(path);
}

bool copy(const fs::path &source, const fs::path &destination) {
    if (!regular_file(source))
        return false;
    std::ifstream input(source, std::ios::binary);
    if (!input)
        return false;
    std::error_code error;
    fs::create_directories(destination.parent_path(), error);
    if (error)
        return false;
    platform::TempFile output(destination.parent_path());
    char buffer[16384];
    while (input.read(buffer, sizeof(buffer)) || input.gcount()) {
        if (!output.write(buffer, input.gcount()))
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

void trace_remote(const char *text) {
    if (!std::getenv("STEAM_FAKE_TRACE"))
        return;
    if (FILE *file = std::fopen("steam_fake_trace.log", "a")) {
        std::fprintf(file, "remote %s\n", text);
        std::fclose(file);
    }
}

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
    trace_remote("FileWrite");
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
    if (!path || !storage::regular_file(*path))
        return 0;
#if defined(_WIN32)
    struct _stat64 info{};
    return _wstat64(path->c_str(), &info) == 0 ? info.st_mtime : 0;
#else
    struct stat info{};
    return stat(path->c_str(), &info) == 0 ? info.st_mtime : 0;
#endif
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
    trace_remote("GetQuota");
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
