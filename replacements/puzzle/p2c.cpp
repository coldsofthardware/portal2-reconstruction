#include "p2c.hpp"

#include <algorithm>
#include <array>
#include <charconv>
#include <cctype>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <fstream>
#include <iomanip>
#include <locale>
#include <map>
#include <set>
#include <sstream>
#include <sys/stat.h>
#include <unistd.h>

namespace puzzle {
namespace {

enum class Kind { word, open, close, end, invalid };
struct Lexeme { Kind kind; std::string text; };

class Reader {
public:
    explicit Reader(std::string_view text) : text_(text) {}

    std::optional<Key> root() {
        auto name = next();
        if (name.kind != Kind::word || name.text != "portal2_puzzle")
            return std::nullopt;
        auto node = field(std::move(name.text), 0);
        return node && !node->value && next().kind == Kind::end ? std::move(node) : std::nullopt;
    }

private:
    Lexeme next() {
        for (;;) {
            while (!text_.empty() && std::isspace(static_cast<unsigned char>(text_.front())))
                text_.remove_prefix(1);
            if (!text_.starts_with("//"))
                break;
            const auto ending = text_.find('\n');
            text_.remove_prefix(ending == std::string_view::npos ? text_.size() : ending);
        }
        if (text_.empty())
            return {Kind::end, {}};
        const char first = text_.front();
        if (first == '{' || first == '}') {
            text_.remove_prefix(1);
            return {first == '{' ? Kind::open : Kind::close, {}};
        }
        std::string token;
        if (first == '"') {
            text_.remove_prefix(1);
            while (!text_.empty()) {
                char letter = text_.front();
                text_.remove_prefix(1);
                if (letter == '"')
                    return {Kind::word, std::move(token)};
                if (letter == '\\' && !text_.empty()) {
                    letter = text_.front();
                    text_.remove_prefix(1);
                    switch (letter) {
                        case 'n': letter = '\n'; break;
                        case 'r': letter = '\r'; break;
                        case 't': letter = '\t'; break;
                        case '"': case '\\': break;
                        default: token += '\\'; break;
                    }
                }
                token += letter;
            }
            return {Kind::invalid, {}};
        }
        while (!text_.empty()) {
            const char letter = text_.front();
            if (letter == '{' || letter == '}' || letter == '"' ||
                std::isspace(static_cast<unsigned char>(letter)))
                break;
            token += letter;
            text_.remove_prefix(1);
        }
        return {Kind::word, std::move(token)};
    }

    std::optional<Key> field(std::string name, unsigned depth) {
        auto value = next();
        if (value.kind == Kind::word)
            return Key{std::move(name), std::move(value.text), {}};
        if (value.kind != Kind::open || depth >= 64)
            return std::nullopt;
        Key subtree{std::move(name), std::nullopt, {}};
        for (auto name = next(); name.kind != Kind::close; name = next()) {
            if (name.kind != Kind::word)
                return std::nullopt;
            auto child = field(std::move(name.text), depth + 1);
            if (!child)
                return std::nullopt;
            subtree.children.push_back(std::move(*child));
        }
        return subtree;
    }

    std::string_view text_;
};

template <typename T>
std::optional<T> numeric(std::string_view text) {
    if (text.empty())
        return std::nullopt;
    T value;
    if constexpr (std::is_integral_v<T>) {
        const bool hex = text.starts_with("0x") || text.starts_with("0X");
        if (hex)
            text.remove_prefix(2);
        const auto [end, status] = std::from_chars(text.data(), text.data() + text.size(), value, hex ? 16 : 10);
        if (status != std::errc{} || end != text.data() + text.size())
            return std::nullopt;
    } else {
        const auto [end, status] = std::from_chars(text.data(), text.data() + text.size(), value);
        if (status != std::errc{} || end != text.data() + text.size() || !std::isfinite(value))
            return std::nullopt;
    }
    return value;
}

std::optional<std::array<unsigned, 3>> dimensions(std::string_view value) {
    std::istringstream fields{std::string(value)};
    std::array<int, 3> size;
    std::string extra;
    if (!(fields >> size[0] >> size[1] >> size[2]) || fields >> extra)
        return std::nullopt;
    if (std::any_of(size.begin(), size.end(), [](int dimension) { return dimension < 0; }))
        return std::nullopt;
    return std::array{static_cast<unsigned>(size[0]), static_cast<unsigned>(size[1]), static_cast<unsigned>(size[2])};
}

std::optional<Key> voxel_tree(const Key *input, std::array<unsigned, 3> size) {
    if (!input || input->value)
        return std::nullopt;
    Key output{"Voxels", std::nullopt, {}};
    for (const auto *name : {"Solid", "Portal0", "Portal1", "Portal2"}) {
        const auto *field = input->find(name);
        if (!field || field->value || field->children.size() < size[2] + 1)
            return std::nullopt;
        Key layer_group{name, std::nullopt, {}};
        for (unsigned z = 0; z <= size[2]; ++z) {
            const auto label = "Z" + std::to_string(z);
            const auto *layer = field->find(label);
            if (!layer || layer->value || layer->children.size() < size[1] + 1)
                return std::nullopt;
            Key rows{label, std::nullopt, {}};
            for (unsigned y = size[1] + 1; y-- > 0;) {
                const auto row = "Y" + std::to_string(y);
                const auto text = layer->text(row).substr(0, size[0] + 2);
                if (text.size() != size[0] + 2 || !text.starts_with('f') ||
                    text.substr(1).find_first_not_of("01") != std::string_view::npos)
                    return std::nullopt;
                rows.children.push_back({row, std::string(text), {}});
            }
            layer_group.children.push_back(std::move(rows));
        }
        output.children.push_back(std::move(layer_group));
    }
    return output;
}

constexpr auto item_types = std::to_array<std::string_view>({
    "ITEM_BARRIER",
    "ITEM_BARRIER_EXTENT",
    "ITEM_BARRIER_HAZARD",
    "ITEM_BARRIER_HAZARD_EXTENT",
    "ITEM_BUTTON_FLOOR",
    "ITEM_BUTTON_PEDESTAL",
    "ITEM_CATAPULT",
    "ITEM_CATAPULT_TARGET",
    "ITEM_COOP_ENTRY_DOOR",
    "ITEM_COOP_EXIT_DOOR",
    "ITEM_CUBE",
    "ITEM_DROPPER_CUBE",
    "ITEM_DROPPER_PAINT",
    "ITEM_ENTRY_DOOR",
    "ITEM_EXIT_DOOR",
    "ITEM_GOO",
    "ITEM_INDICATOR_PANEL",
    "ITEM_INDICATOR_PANEL_TIMER",
    "ITEM_INDICATOR_TOGGLE",
    "ITEM_LASER_CATCHER_CENTER",
    "ITEM_LASER_CATCHER_OFFSET",
    "ITEM_LASER_EMITTER_CENTER",
    "ITEM_LASER_EMITTER_OFFSET",
    "ITEM_LASER_RELAY_CENTER",
    "ITEM_LASER_RELAY_OFFSET",
    "ITEM_LIGHT_BRIDGE",
    "ITEM_LIGHT_PANEL",
    "ITEM_OBSERVATION_ROOM",
    "ITEM_PAINT_SPLAT",
    "ITEM_PANEL_ANGLED",
    "ITEM_PANEL_CLEAR",
    "ITEM_PANEL_FLIP",
    "ITEM_PANEL_STAIRS",
    "ITEM_PISTON_PLATFORM",
    "ITEM_PISTON_PLATFORM_EXTENT",
    "ITEM_PLACEMENT_HELPER",
    "ITEM_POINT_LIGHT",
    "ITEM_RAIL_PLATFORM",
    "ITEM_RAIL_PLATFORM_EXTENT",
    "ITEM_SECONDARY_OBSERVATION_ROOM",
    "ITEM_TBEAM",
    "ITEM_TURRET",
});

constexpr auto item_fields = std::to_array<std::string_view>({
    "Index",
    "Type",
    "Deletable",
    "VoxelPos",
    "LocalPos",
    "Angles",
    "Facing",
    "ConnectionVisiblity",
    "DoorInstanceID",
    "Enabled",
    "CatapultHeight",
    "EndHandle",
    "ITEM_PROPERTY_CONNECTION_COUNT",
    "ITEM_PROPERTY_CONNECTION_COUNT_POLARITY",
    "ITEM_PROPERTY_BUTTON_TYPE",
    "ITEM_PROPERTY_ANGLED_PANEL_TYPE",
    "ITEM_PROPERTY_PAINT_TYPE",
    "ITEM_PROPERTY_BARRIER_HAZARD_TYPE",
    "ITEM_PROPERTY_CUBE_TYPE",
    "ITEM_PROPERTY_DROPPER_ENABLED",
    "ITEM_PROPERTY_ALLOW_STREAK_PAINT",
    "ITEM_PROPERTY_DROPPER_FALL_STRAIGHT_DOWN",
    "ITEM_PROPERTY_PAINT_FLOW_TYPE",
    "ITEM_PROPERTY_START_ENABLED",
    "ITEM_PROPERTY_START_DEPLOYED",
    "ITEM_PROPERTY_START_OPEN",
    "ITEM_PROPERTY_START_REVERSED",
    "ITEM_PROPERTY_AUTO_DROP_CUBE",
    "ITEM_PROPERTY_AUTO_RESPAWN_CUBE",
    "ITEM_PROPERTY_TIMER_DELAY",
    "ITEM_PROPERTY_TIMER_SOUND",
    "ITEM_PROPERTY_CATAPULT_SPEED",
    "ITEM_PROPERTY_TARGET_NAME",
    "ITEM_PROPERTY_PORTALABLE",
    "ITEM_PROPERTY_INDICATOR_NAME",
    "ITEM_PROPERTY_ANGLED_PANEL_ANIMATION",
    "ITEM_PROPERTY_PISTON_LIFT_BOTTOM_LEVEL",
    "ITEM_PROPERTY_PISTON_LIFT_TOP_LEVEL",
    "ITEM_PROPERTY_PISTON_LIFT_START_UP",
    "ITEM_PROPERTY_VERTICAL_ALIGNMENT",
    "ITEM_PROPERTY_RAIL_OSCILLATE",
    "ITEM_PROPERTY_RAIL_STARTING_POSITION",
    "ITEM_PROPERTY_RAIL_TRAVEL_DISTANCE",
    "ITEM_PROPERTY_RAIL_SPEED",
    "ITEM_PROPERTY_RAIL_TRAVEL_DIRECTION",
    "ITEM_PROPERTY_RAIL_START_ACTIVE",
    "ITEM_PROPERTY_PAINT_EXPORT_TYPE",
    "ITEM_PROPERTY_IS_PANEL_TIMER",
    "ITEM_PROPERTY_BARRIER_TYPE",
    "ITEM_PROPERTY_HELPER_RADIUS",
    "ITEM_PROPERTY_USE_HELPER_ANGLES",
    "ITEM_PROPERTY_FORCE_PLACEMENT",
    "ITEM_PROPERTY_PISTON_ALLOW_AUTO_TRIGGER",
    "ITEM_PROPERTY_DOOR_INSTANCE_ID",
    "ITEM_PROPERTY_DOOR_IS_COOP",
    "ITEM_PROPERTY_COOP_EXIT_STARTS_LOCKED",
});

constexpr auto connection_types = std::to_array<std::string_view>({
    "CONNECTION_STANDARD",
    "CONNECTION_CATAPULT_TARGET",
    "CONNECTION_BOX_DROPPER",
    "CONNECTION_PAINT_DROPPER",
    "CONNECTION_HAZARD",
    "CONNECTION_HAZARD_MODEL",
    "CONNECTION_HAZARD_BRUSH",
    "CONNECTION_BARRIER_ANCHOR_TO_EXTENT",
    "CONNECTION_TBEAM_POLARITY",
});

void load_graph(const Key &root, Chamber &chamber) {
    chamber.items = Key{"Items", std::nullopt, {}};
    chamber.connections = Key{"Connections", std::nullopt, {}};
    const auto *items = root.find("Items");
    const auto *edges = root.find("Connections");
    if (!items || items->value)
        return;

    std::map<unsigned, std::string_view> types;
    for (const auto &item : items->children) {
        if (auto index = numeric<unsigned>(item.text("Index")); item.name == "Item" && index)
            types.emplace(*index, item.text("Type"));
    }

    std::set<unsigned> abandoned;
    if (edges && !edges->value) {
        for (const auto &edge : edges->children) {
            if (edge.name != "Connection" || std::ranges::find(connection_types, edge.text("Type")) != connection_types.end())
                continue;
            auto sender = numeric<unsigned>(edge.text("Sender"));
            auto receiver = numeric<unsigned>(edge.text("Receiver"));
            if (sender && receiver && types[*sender] == "ITEM_CUBE" && types[*receiver] == "ITEM_DROPPER_CUBE") {
                abandoned.insert(*sender);
                abandoned.insert(*receiver);
            }
        }
    }

    std::map<unsigned, std::string> remapped;
    for (const auto &item : items->children) {
        if (item.name != "Item" || item.value)
            continue;
        const auto type = item.text("Type");
        const auto index = numeric<unsigned>(item.text("Index"));
        if (!index || abandoned.contains(*index) || remapped.contains(*index) ||
            std::ranges::find(item_types, type) == item_types.end())
            continue;
        const auto new_index = std::to_string(chamber.items.children.size());
        remapped.emplace(*index, new_index);
        Key output{"Item", std::nullopt, {}};
        for (const auto &field : item.children) {
            if (field.value && std::ranges::find(item_fields, field.name) != item_fields.end())
                output.children.push_back(field.name == "Index" ? Key{"Index", new_index, {}} : field);
        }
        chamber.items.children.push_back(std::move(output));
    }

    if (!edges || edges->value)
        return;
    for (const auto &edge : edges->children) {
        if (edge.name != "Connection" || edge.value)
            continue;
        const auto type = edge.text("Type");
        const auto sender = numeric<unsigned>(edge.text("Sender"));
        const auto receiver = numeric<unsigned>(edge.text("Receiver"));
        if (!sender || !receiver || !remapped.contains(*sender) || !remapped.contains(*receiver) ||
            std::ranges::find(connection_types, type) == connection_types.end())
            continue;
        chamber.connections.children.push_back({
            "Connection", std::nullopt,
            {{"Sender", remapped.at(*sender), {}}, {"Receiver", remapped.at(*receiver), {}},
             {"Type", std::string(type), {}}},
        });
    }
}

std::string quote(std::string_view text) {
    std::string output("\"");
    for (char character : text) {
        switch (character) {
            case '\\': output += "\\\\"; break;
            case '"': output += "\\\""; break;
            case '\n': output += "\\n"; break;
            case '\r': output += "\\r"; break;
            case '\t': output += "\\t"; break;
            default: output += character; break;
        }
    }
    output += '"';
    return output;
}

void append(std::ostream &out, const Key &key, unsigned depth) {
    const std::string indent(depth, '\t');
    out << indent << quote(key.name);
    if (key.value) {
        out << "\t\t" << quote(*key.value) << '\n';
        return;
    }
    out << '\n' << indent << "{\n";
    for (const auto &child : key.children)
        append(out, child, depth + 1);
    out << indent << "}\n";
}

std::string hexadecimal(std::uint64_t value) {
    std::ostringstream out;
    out << "0x" << std::uppercase << std::hex << std::setw(16) << std::setfill('0') << value;
    return out.str();
}

std::string decimal(double value) {
    std::ostringstream out;
    out.imbue(std::locale::classic());
    out << std::fixed << std::setprecision(6) << value;
    return out.str();
}

}  // namespace

const Key *Key::find(std::string_view key) const {
    const auto found = std::find_if(children.begin(), children.end(),
                                    [key](const Key &entry) { return entry.name == key; });
    return found == children.end() ? nullptr : &*found;
}

std::string_view Key::text(std::string_view key) const {
    auto entry = find(key);
    return entry && entry->value ? std::string_view(*entry->value) : std::string_view{};
}

std::optional<Chamber> load(const std::filesystem::path &file, Chamber *header) {
    std::ifstream input(file, std::ios::binary);
    if (!input)
        return std::nullopt;
    const std::string text((std::istreambuf_iterator<char>(input)), std::istreambuf_iterator<char>());
    auto root = Reader(text).root();
    if (!root)
        return std::nullopt;

    Chamber chamber;
    chamber.file_id = numeric<std::uint64_t>(root->text("FileID")).value_or(0);
    chamber.created = numeric<std::uint64_t>(root->text("Timestamp_Created")).value_or(0);
    chamber.modified = numeric<std::uint64_t>(root->text("Timestamp_Modified")).value_or(0);
    struct stat status{};
    if ((!chamber.created || !chamber.modified) && stat(file.c_str(), &status) == 0 && status.st_mtime > 0) {
        if (!chamber.created)
            chamber.created = status.st_mtime;
        if (!chamber.modified)
            chamber.modified = status.st_mtime;
    }
    chamber.compile_time = numeric<double>(root->text("CompileTime")).value_or(15.0);
    chamber.coop = numeric<int>(root->text("Coop")).value_or(0) != 0;
    chamber.title = root->text("Title");
    chamber.description = root->text("Description");
    chamber.preview_dirty = numeric<int>(root->text("PreviewDirty")).value_or(1) != 0;
    if (header)
        *header = chamber;
    if (numeric<int>(root->text("AppID")) != 644 || numeric<int>(root->text("Version")) != 14)
        return std::nullopt;
    const auto size = dimensions(root->text("ChamberSize"));
    if (!size)
        return std::nullopt;
    auto voxels = voxel_tree(root->find("Voxels"), *size);
    if (!voxels)
        return std::nullopt;
    chamber.dimensions = std::to_string((*size)[0]) + ' ' + std::to_string((*size)[1]) + ' ' + std::to_string((*size)[2]);
    chamber.voxels = std::move(*voxels);
    load_graph(*root, chamber);
    return chamber;
}

bool save(const std::filesystem::path &file, const Chamber &chamber) {
    std::ostringstream text;
    text << "\"portal2_puzzle\"\n{\n";
    auto field = [&](std::string name, std::string value) {
        append(text, {std::move(name), std::move(value), {}}, 1);
    };
    field("AppID", "644");
    field("Version", "14");
    field("FileID", hexadecimal(chamber.file_id));
    field("Timestamp_Created", hexadecimal(chamber.created));
    field("Timestamp_Modified", hexadecimal(chamber.modified));
    field("CompileTime", decimal(chamber.compile_time));
    field("Coop", chamber.coop ? "1" : "0");
    if (!chamber.title.empty())
        field("Title", chamber.title);
    if (!chamber.description.empty())
        field("Description", chamber.description);
    field("PreviewDirty", chamber.preview_dirty ? "1" : "0");
    field("ChamberSize", chamber.dimensions);
    append(text, chamber.voxels, 1);
    append(text, chamber.items, 1);
    append(text, chamber.connections, 1);
    text << "}\n";

    const auto bytes = text.str();
    std::string temporary = file.string() + ".pending-XXXXXX";
    const int descriptor = mkstemp(temporary.data());
    if (descriptor < 0)
        return false;
    auto *stream = fdopen(descriptor, "wb");
    if (!stream) {
        close(descriptor);
        unlink(temporary.c_str());
        return false;
    }
    const bool written = std::fwrite(bytes.data(), 1, bytes.size(), stream) == bytes.size();
    const bool closed = std::fclose(stream) == 0;
    if (written && closed && rename(temporary.c_str(), file.c_str()) == 0)
        return true;
    unlink(temporary.c_str());
    return false;
}

}  // namespace puzzle
