#pragma once

#include <cstdint>
#include <filesystem>
#include <optional>
#include <string>
#include <string_view>
#include <vector>

namespace puzzle {

struct Key {
    std::string name;
    std::optional<std::string> value;
    std::vector<Key> children;

    const Key *find(std::string_view key) const;
    std::string_view text(std::string_view key) const;
};

struct Chamber {
    std::uint64_t file_id = 0;
    std::uint64_t created = 0;
    std::uint64_t modified = 0;
    double compile_time = 15.0;
    bool coop = false;
    std::string title;
    std::string description;
    bool preview_dirty = true;
    Key voxels;
    Key items;
    Key connections;
    std::string dimensions;
};

std::optional<Chamber> load(const std::filesystem::path &file, Chamber *header = nullptr);
bool save(const std::filesystem::path &file, const Chamber &chamber);

}  // namespace puzzle
