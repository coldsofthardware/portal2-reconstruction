#include "files.hpp"
#include "windows.hpp"

#include <atomic>
#include <cstdlib>
#include <utility>
#include <string>

#if defined(_WIN32)
#include <fcntl.h>
#include <io.h>
#else
#include <unistd.h>
#endif

namespace platform {
namespace {

void remove_path(const fs::path &path) {
    if (!path.empty()) {
        std::error_code ignored;
        fs::remove(path, ignored);
    }
}

#if defined(_WIN32)
fs::path candidate(const fs::path &parent) {
    static std::atomic<unsigned> counter{0};
    return parent / (L".pending-" + std::to_wstring(GetCurrentProcessId()) + L"-" +
                     std::to_wstring(++counter));
}
#endif

}  // namespace

bool replace_file(const fs::path &source, const fs::path &destination) {
#if defined(_WIN32)
    return MoveFileExW(source.c_str(), destination.c_str(),
                       MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH) != 0;
#else
    return std::rename(source.c_str(), destination.c_str()) == 0;
#endif
}

std::optional<fs::path> make_temp_directory(const fs::path &parent) {
#if defined(_WIN32)
    for (int attempt = 0; attempt < 64; ++attempt) {
        auto path = candidate(parent);
        if (CreateDirectoryW(path.c_str(), nullptr))
            return path;
        if (GetLastError() != ERROR_ALREADY_EXISTS)
            break;
    }
    return std::nullopt;
#else
    auto path = (parent / ".pending-XXXXXX").string();
    return mkdtemp(path.data()) ? std::optional<fs::path>(path) : std::nullopt;
#endif
}

TempFile::TempFile(const fs::path &parent) {
#if defined(_WIN32)
    for (int attempt = 0; attempt < 64; ++attempt) {
        auto path = candidate(parent);
        auto handle = CreateFileW(path.c_str(), GENERIC_WRITE, 0, nullptr, CREATE_NEW,
                                  FILE_ATTRIBUTE_NORMAL, nullptr);
        if (handle == INVALID_HANDLE_VALUE) {
            if (GetLastError() == ERROR_FILE_EXISTS)
                continue;
            break;
        }
        path_ = std::move(path);
        const int descriptor = _open_osfhandle(reinterpret_cast<intptr_t>(handle), _O_BINARY | _O_WRONLY);
        if (descriptor < 0) {
            CloseHandle(handle);
            break;
        }
        file_ = _fdopen(descriptor, "wb");
        if (!file_)
            _close(descriptor);
        break;
    }
#else
    auto path = (parent / ".pending-XXXXXX").string();
    const int descriptor = mkstemp(path.data());
    if (descriptor < 0)
        return;
    path_ = path;
    file_ = fdopen(descriptor, "wb");
    if (!file_)
        close(descriptor);
#endif
}

TempFile::~TempFile() {
    if (file_)
        std::fclose(file_);
    remove_path(path_);
}

bool TempFile::write(const void *data, std::size_t size) {
    return file_ && (size == 0 || std::fwrite(data, 1, size, file_) == size);
}

bool TempFile::install(const fs::path &destination) {
    if (!file_)
        return false;
    const bool closed = std::fclose(file_) == 0;
    file_ = nullptr;
    if (!closed || !replace_file(path_, destination))
        return false;
    path_.clear();
    return true;
}

}  // namespace platform
