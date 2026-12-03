#pragma once

#include <cstdio>
#include <filesystem>
#include <optional>

namespace platform {

namespace fs = std::filesystem;

bool replace_file(const fs::path &source, const fs::path &destination);
std::optional<fs::path> make_temp_directory(const fs::path &parent);

class TempFile {
public:
    explicit TempFile(const fs::path &parent);
    ~TempFile();
    TempFile(const TempFile &) = delete;
    TempFile &operator=(const TempFile &) = delete;

    bool write(const void *data, std::size_t size);
    bool install(const fs::path &destination);

private:
    fs::path path_;
    std::FILE *file_ = nullptr;
};

}  // namespace platform
