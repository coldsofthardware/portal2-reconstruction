#include <array>
#include <cassert>
#include <cstdint>
#include <cstdlib>
#include <cstring>
#include <dlfcn.h>
#ifdef _WIN32
#include "vcall.hpp"
#endif
#include <filesystem>
#include <fstream>
#include <iostream>
#include <string>
#include <string_view>
#include <vector>

namespace {

namespace fs = std::filesystem;

struct Field {
    const char *value;
    std::int32_t capacity;
    std::int32_t growth;
    std::int32_t size;
};

struct alignas(8) Info {
    Field title;
    Field description;
    Field filename;
    Field map;
    Field screenshot;
    Field directory;
    std::uint64_t created;
    std::uint64_t modified;
    std::uint64_t workshop_id;
    bool coop;
};
static_assert(sizeof(Info) == 128 && offsetof(Info, created) == 96 && offsetof(Info, coop) == 120);

struct Workspace {
    fs::path path;
    Workspace() {
        char location[] = "puzzle-abi-XXXXXX";
        const char *value = mkdtemp(location);
        assert(value);
        path = value;
    }
    ~Workspace() {
        std::error_code error;
        fs::remove_all(path, error);
    }
};

template <typename Method>
auto slot(void *object, unsigned index) {
    void *const *methods;
    std::memcpy(&methods, object, sizeof(methods));
    assert(methods[index]);
#ifdef _WIN32
    return vcall::Invoker<Method>{methods[index]};
#else
    return reinterpret_cast<Method>(methods[index]);
#endif
}

std::string read_all(const fs::path &file) {
    std::ifstream input(file, std::ios::binary);
    return {std::istreambuf_iterator<char>(input), std::istreambuf_iterator<char>()};
}

std::string chamber(int app, int version, std::string_view row = "f01", const char *title = "unit") {
    std::string text = "\"portal2_puzzle\"\n{\n"
        "\t\"AppID\"\t\t\"" + std::to_string(app) + "\"\n"
        "\t\"Version\"\t\t\"" + std::to_string(version) + "\"\n"
        "\t\"FileID\"\t\t\"0x0000000200000003\"\n"
        "\t\"Coop\"\t\t\"1\"\n";
    if (title)
        text += "\t\"Title\"\t\t\"" + std::string(title) + "\"\n";
    text += "\t\"Description\"\t\t\"a\\nline with \\\"quotes\\\"\"\n"
        "\t\"ChamberSize\"\t\t\"1 1 1\"\n\t\"Voxels\"\n\t{\n";
    for (const auto *kind : {"Solid", "Portal0", "Portal1", "Portal2"}) {
        text += "\t\t\"" + std::string(kind) + "\"\n\t\t{\n";
        for (const auto *z : {"Z0", "Z1"}) {
            text += "\t\t\t\"" + std::string(z) + "\"\n\t\t\t{\n";
            text += "\t\t\t\t\"Y1\"\t\t\"" + std::string(row) + "\"\n\t\t\t\t\"Y0\"\t\t\"f00\"\n";
            text += "\t\t\t}\n";
        }
        text += "\t\t}\n";
    }
    text += "\t}\n\t\"Items\"\n\t{\n\t\t\"Item\"\n\t\t{\n\t\t\t\"Index\"\t\t\"0\"\n\t\t\t\"Type\"\t\t\"ITEM_CUBE\"\n\t\t}\n"
            "\t\t\"Item\"\n\t\t{\n\t\t\t\"Index\"\t\t\"1\"\n\t\t\t\"Type\"\t\t\"ITEM_CUBE\"\n\t\t}\n\t}\n"
            "\t\"Connections\"\n\t{\n"
            "\t\t\"Connection\"\n\t\t{\n\t\t\t\"Sender\"\t\t\"0\"\n\t\t\t\"Receiver\"\t\t\"1\"\n\t\t\t\"Type\"\t\t\"CONNECTION_STANDARD\"\n\t\t}\n"
            "\t\t\"Connection\"\n\t\t{\n\t\t\t\"Sender\"\t\t\"1\"\n\t\t\t\"Receiver\"\t\t\"0\"\n\t\t\t\"Type\"\t\t\"CONNECTION_STANDARD\"\n\t\t}\n"
            "\t}\n}\n";
    return text;
}

std::vector<std::string> events;
void VMAPI record(VMTHIS const char *event) { events.emplace_back(event); }
int VMAPI max_clients(VMTHIS0) { return 2; }
bool VMAPI connected(VMTHIS0) { return true; }

unsigned occurrences(std::string_view text, std::string_view word) {
    unsigned count = 0;
    for (std::size_t start = 0; (start = text.find(word, start)) != std::string_view::npos; start += word.size())
        ++count;
    return count;
}

}  // namespace

int main(int argc, char **argv) {
    assert(argc >= 2);
    const auto *module = dlopen(argv[1], RTLD_NOW | RTLD_LOCAL);
    if (!module) {
        std::cerr << dlerror() << '\n';
        return 1;
    }
    auto lib = const_cast<void *>(module);
    const auto create = reinterpret_cast<void *(*)(const char *, int *)>(dlsym(lib, "CreateInterface"));
    auto global = static_cast<void **>(dlsym(lib, "g_pPuzzleMaker"));
    assert(create && global && *global);
    assert(dlsym(lib, "_ZTI12IPuzzleMaker") && dlsym(lib, "_ZTS12IPuzzleMaker"));
    int rc = -1;
    assert(!create("unknown", &rc) && rc == 1);

    auto object = *global;
    void *const *vtable;
    std::memcpy(&vtable, object, sizeof(vtable));
    for (unsigned index = 0; index < 54; ++index)
        assert(vtable[index]);

    std::array<void *, 109> engine{};
    engine[20] = reinterpret_cast<void *>(max_clients);
    engine[25] = reinterpret_cast<void *>(connected);
    engine[104] = engine[108] = reinterpret_cast<void *>(record);
    auto *engine_object = engine.data();
    std::array<void *, 282> frame{};
    frame[281] = reinterpret_cast<void *>(record);
    auto *frame_object = frame.data();
    slot<void (*)(void *, void *, void *, void *, void *, void *, void *, void *, void *,
                  void *, void *, void *, void *, void *, void *)>(object, 0)(
        object, nullptr, &engine_object, nullptr, nullptr, nullptr, nullptr, nullptr, nullptr,
        nullptr, nullptr, nullptr, nullptr, nullptr, nullptr);
    slot<void (*)(void *, void *)>(object, 42)(object, &frame_object);
    auto get_active = slot<bool (*)(void *)>(object, 25);
    auto visible = slot<bool (*)(void *)>(object, 3);
    auto set_active = slot<void (*)(void *, bool)>(object, 24);
    auto show = slot<void (*)(void *, bool)>(object, 2);
    auto load = slot<void (*)(void *, const char *)>(object, 19);
    auto save = slot<void (*)(void *, bool)>(object, 20);
    auto get = slot<const Info &(*)(void *)>(object, 32);
    auto set = slot<void (*)(void *, const Info &)>(object, 33);
    auto can_quit = slot<bool (*)(void *)>(object, 40);
    auto can_compile = slot<bool (*)(void *)>(object, 23);
    auto world = slot<bool (*)(void *)>(object, 8);
    assert(!get_active(object) && !visible(object) && world(object));

    Workspace workspace;
    const auto source = workspace.path / "fixture.p2c";
    const auto output = workspace.path / "copy.p2c";
    const auto autosave = workspace.path / "autosave.p2c";
    std::ofstream(source, std::ios::binary) << chamber(644, 14);
    load(object, source.string().c_str());
    assert(!get_active(object));
    assert(std::string_view(get(object).title.value) == "unit");
    assert(std::string_view(get(object).description.value) == "a\nline with \"quotes\"");
    assert(std::string_view(get(object).filename.value) == source.string());
    assert(get(object).created != 0 && get(object).modified != 0);
    assert(get(object).workshop_id == 0x200000003ULL && get(object).coop);
    set_active(object, true);
    show(object, true);
    slot<void (*)(void *)>(object, 43)(object);
    slot<void (*)(void *)>(object, 44)(object);
    assert(get_active(object) && visible(object) && !world(object));
    assert(slot<bool (*)(void *)>(object, 53)(object));
    assert((events == std::vector<std::string>{"cl_puzzlemaker_activate", "P2Editor.OnEditorStartup"}));

    assert(!can_compile(object));
    int step = -1;
    auto progress = slot<float (*)(void *, int *, void *, int *)>(object, 37);
    assert(progress(object, nullptr, nullptr, &step) == 0.0f && step == 0);
    auto save_as = slot<void (*)(void *, const char *)>(object, 48);
    save_as(object, output.string().c_str());
    const auto saved = read_all(output);
    assert(saved.starts_with("\"portal2_puzzle\"\n{\n\t\"AppID\"\t\t\"644\"\n\t\"Version\"\t\t\"14\""));
    assert(saved.find("\"CompileTime\"\t\t\"15.000000\"") != std::string::npos);
    assert(saved.find("\"PreviewDirty\"\t\t\"1\"") != std::string::npos);
    assert(occurrences(saved, "\"Y1\"\t\t\"f01\"") == 8);
    assert(occurrences(saved, "\"Item\"") == 2 && occurrences(saved, "\"Connection\"") == 2);
    assert(saved.find("\"Description\"\t\t\"a\\nline with \\\"quotes\\\"\"") != std::string::npos);

    auto info = get(object);
    info.title = {"", 1, -1, 1};
    set(object, info);
    const auto refused = workspace.path / "refused.p2c";
    save_as(object, refused.string().c_str());
    assert(!fs::exists(refused));
    save(object, true);
    assert(fs::exists(autosave) && read_all(autosave).find("\"Title\"") == std::string::npos);
    slot<void (*)(void *, const char *)>(object, 47)(object, output.string().c_str());
    assert(std::string_view(get(object).title.value).empty());
    load(object, output.string().c_str());
    assert(std::string_view(get(object).title.value) == "unit");

    for (const auto &invalid : {chamber(643, 14), chamber(644, 15), chamber(644, 14, "011")}) {
        std::ofstream(source, std::ios::binary) << invalid;
        load(object, source.string().c_str());
        assert(std::string_view(get(object).title.value) == "unit");
        save_as(object, refused.string().c_str());
        assert(!fs::exists(refused));
    }

    show(object, false);
    assert(!visible(object) && world(object) && events.back() == "P2Editor.OnEditorExit");
    assert(!can_quit(object));
    assert(slot<bool (*)(void *, int)>(object, 39)(object, 0));
    assert(!get_active(object) && events.back() == "cl_puzzlemaker_deactivate");
    for (int index = 2; index < argc; ++index) {
        const fs::path fixture(argv[index]);
        const auto staged = workspace.path / "input-sample.p2c";
        fs::copy_file(fixture, staged, fs::copy_options::overwrite_existing);
        fs::remove(autosave);
        load(object, staged.string().c_str());
        save(object, true);
        if (!fs::exists(autosave)) {
            std::cout << "REF " << fixture.filename().string() << " refused\n";
            continue;
        }
        auto scrub_timestamp = [](std::string text) {
            const auto start = text.find("\t\"Timestamp_Modified\"");
            if (start != std::string::npos)
                text.erase(start, text.find('\n', start) - start + 1);
            return text;
        };
        const auto input = read_all(staged);
        const auto output = read_all(autosave);
        const bool equivalent = scrub_timestamp(input) == scrub_timestamp(output);
        std::cout << "REF " << fixture.filename().string()
                  << (equivalent ? " matches apart from modified timestamp" : " rewrote bytes")
                  << ", items " << occurrences(input, "\"Item\"")
                  << "->" << occurrences(output, "\"Item\"")
                  << ", connections " << occurrences(input, "\"Connection\"")
                  << "->" << occurrences(output, "\"Connection\"") << '\n';
    }

    slot<void (*)(void *)>(object, 46)(object);
    assert(dlclose(lib) == 0);
    std::cout << "PASS PuzzleMaker ABI probe, headless lifecycle, v14 load/save and refusal cases\n";
}
