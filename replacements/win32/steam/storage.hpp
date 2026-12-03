#pragma once

#include "abi.hpp"

#include <filesystem>
#include <optional>
#include <string_view>

namespace steam::storage {

namespace fs = std::filesystem;
using Id = std::uint64_t;

inline const fs::path cloud_root{"steam_fake_remote"};
inline const fs::path workshop_root{"steam_fake_workshop"};

std::optional<fs::path> cloud_path(const char *name);
bool regular_file(const fs::path &path);
bool write(const fs::path &path, const void *data, std::size_t size);
bool copy(const fs::path &source, const fs::path &destination);
std::int32_t read(const fs::path &path, void *data, std::int32_t size, std::uint32_t offset = 0);
std::int32_t size(const fs::path &path);
std::optional<Id> identifier(std::string_view value);
void reset_updates();

}  // namespace steam::storage
