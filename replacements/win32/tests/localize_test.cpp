#include "platform.hpp"

#include <array>
#include <cassert>
#include <cstdarg>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <cwchar>
#include <iostream>
#include <map>
#include <string>
#include <string_view>

namespace {

using Index = std::uint32_t;
constexpr Index invalid = UINT32_MAX;
using Create = void *(*)(const char *, int *);

template <typename Method>
platform::Member<Method> slot(void *object, unsigned index) {
    void *const *methods;
    std::memcpy(&methods, object, sizeof(methods));
    assert(methods[index]);
    return reinterpret_cast<platform::Member<Method>>(methods[index]);
}

std::string utf16(std::u16string_view text, bool big = false) {
    std::string bytes = big ? "\xfe\xff" : "\xff\xfe";
    for (char16_t value : text) {
        bytes += static_cast<char>(big ? value >> 8 : value & 0xff);
        bytes += static_cast<char>(big ? value & 0xff : value >> 8);
    }
    return bytes;
}

std::string localization_file(std::u16string_view tokens) {
    return utf16(std::u16string(u"\"lang\"\r\n{\r\n\"Language\" \"English\"\r\n\"Tokens\"\r\n{\r\n") +
                 std::u16string(tokens) + u"}\r\n}\r\n");
}

struct File {
    std::string *bytes;
    std::size_t offset = 0;
};

struct Filesystem {
    std::array<void *, 88> main{};
    std::array<void *, 8> base{};
    std::array<void **, 2> object{main.data(), base.data()};
    std::map<std::string, std::string> files;
    std::array<std::string, 2> languages{"caption_english.txt", "caption_french.txt"};
    std::string last_path;
    unsigned reads = 0;

    Filesystem();
};

Filesystem *filesystem = nullptr;
const char *command_language = "english";
bool all_languages = false;
int  P2_THISCALL command_flag(void *, const char *flag) { return std::strcmp(flag, "-all_languages") == 0 && all_languages; }
const char * P2_THISCALL command_value(void *, const char *flag, const char *fallback) {
    return std::strcmp(flag, "-language") == 0 ? command_language : fallback;
}

void * P2_THISCALL open_file(void *, const char *name, const char *mode, const char *path) {
    filesystem->last_path = path ? path : "";
    if (mode[0] == 'w') {
        auto &file = filesystem->files[name];
        file.clear();
        return new File{&file};
    }
    auto file = filesystem->files.find(name);
    return file == filesystem->files.end() ? nullptr : new File{&file->second};
}

void  P2_THISCALL close_file(void *, File *file) { delete file; }
int  P2_THISCALL size_file(void *, File *file) { return file->bytes->size(); }

int  P2_THISCALL write_file(void *, const void *bytes, int count, File *file) {
    file->bytes->append(static_cast<const char *>(bytes), count);
    return count;
}

bool  P2_THISCALL constraints(void *, File *, unsigned *offset, unsigned *size, unsigned *alignment) {
    *offset = 1;
    *size = 16;
    *alignment = 16;
    return true;
}

void * P2_THISCALL allocate(void *, File *, unsigned bytes, unsigned) { return std::malloc(bytes); }
void  P2_THISCALL release(void *, void *bytes) { std::free(bytes); }

int  P2_THISCALL read_ex(void *, void *data, int capacity, int length, File *file) {
    assert(capacity % 16 == 0 && capacity >= length);
    const auto count = std::min<std::size_t>(length, file->bytes->size() - file->offset);
    std::memcpy(data, file->bytes->data() + file->offset, count);
    file->offset += count;
    ++filesystem->reads;
    return count;
}

const char * P2_THISCALL find_first(void *, const char *wildcard, int *handle) {
    assert(std::string_view(wildcard) == "caption_*.txt");
    *handle = 99;
    return filesystem->languages[0].c_str();
}

const char * P2_THISCALL find_next(void *, int handle) {
    static bool last = false;
    assert(handle == 99);
    last = !last;
    return last ? filesystem->languages[1].c_str() : nullptr;
}

void  P2_THISCALL find_close(void *, int handle) { assert(handle == 99); }

Filesystem::Filesystem() {
    main[30] = reinterpret_cast<void *>(find_first);
    main[31] = reinterpret_cast<void *>(find_next);
    main[33] = reinterpret_cast<void *>(find_close);
    main[72] = reinterpret_cast<void *>(read_ex);
    main[85] = reinterpret_cast<void *>(constraints);
    main[86] = reinterpret_cast<void *>(allocate);
    main[87] = reinterpret_cast<void *>(release);
    base[1] = reinterpret_cast<void *>(write_file);
    base[2] = reinterpret_cast<void *>(open_file);
    base[3] = reinterpret_cast<void *>(close_file);
    // MSVC reverses overload order vs gcc: Size(handle) is slot 7 in the
    // retail Win32 filesystem_stdio.dll the library consumes in-game.
    base[7] = reinterpret_cast<void *>(size_file);
}

void *factory(const char *name, int *) {
    return std::string_view(name) == "VFileSystem017" ? filesystem->object.data() : nullptr;
}

int  P2_THISCALL symbol_from_name(void *, const char *name, bool) {
    const std::string_view key(name);
    if (key == "name")
        return 11;
    if (key == "s1")
        return 21;
    if (key == "s9")
        return 29;
    return -1;
}

struct Value {
    unsigned symbol = 0;
    const char *narrow = nullptr;
    const wchar_t *wide = nullptr;
    int number = 0;
    unsigned char type = 0;
    Value *peer = nullptr;
    Value *child = nullptr;
    Value *chain = nullptr;
};
static_assert(offsetof(Value, type) == 16 && offsetof(Value, peer) == 20);
static_assert(offsetof(Value, child) == 24 && offsetof(Value, chain) == 28);

struct Callback {
    unsigned calls = 0;
    virtual void Changed() { ++calls; }
};

struct Query {
    unsigned calls = 0;
    virtual int Width(const wchar_t *text) {
        ++calls;
        return std::wcslen(text);
    }
};

void format_varargs(void *object, wchar_t *out, int bytes, const wchar_t *format, int count, ...) {
#if defined(_WIN32)
    constexpr unsigned format_slot = 33;
#else
    constexpr unsigned format_slot = 34;
#endif
    va_list args;
    va_start(args, count);
    slot<void (*)(void *, wchar_t *, int, const wchar_t *, int, va_list)>(object, format_slot)(
        object, out, bytes, format, count, args);
    va_end(args);
}

}  // namespace

extern "C" P2_HOST_EXPORT void *CommandLine() {
    static std::array<void *, 11> table{};
    static auto object = table.data();
    table[6] = reinterpret_cast<void *>(command_value);
    table[10] = reinterpret_cast<void *>(command_flag);
    return &object;
}

extern "C" P2_HOST_EXPORT void *KeyValuesSystem() {
    static const std::array<void *, 4> table{nullptr, nullptr, nullptr,
                                           reinterpret_cast<void *>(symbol_from_name)};
    static auto object = table.data();
    return &object;
}

int main(int argc, char **argv) {
    assert(argc == 2);
    void *library = harness::load(argv[1]);
    if (!library) {
        std::cerr << harness::error() << '\n';
        return 1;
    }
    auto create = reinterpret_cast<Create>(harness::symbol(library, "CreateInterface"));
    assert(create && harness::symbol(library, "CreateInterface"));
    int result = -1;
    assert(!create("Localize_999", &result) && result == 1);
    void *object = create("Localize_001", &result);
    assert(object && result == 0 && create("Localize_001", nullptr) == object);
    auto connect = slot<bool (*)(void *, Create)>(object, 0);
    auto init = slot<int (*)(void *)>(object, 3);
    auto addfile = slot<bool (*)(void *, const char *, const char *, bool)>(object, 8);
    auto clear = slot<void (*)(void *)>(object, 9);
    auto find = slot<const wchar_t *(*)(void *, const char *)>(object, 10);
    auto safe = slot<const wchar_t *(*)(void *, const char *)>(object, 11);
    auto to_wide = slot<int (*)(void *, const char *, wchar_t *, int)>(object, 12);
    auto to_utf8 = slot<int (*)(void *, const wchar_t *, char *, int)>(object, 13);
    auto index = slot<Index (*)(void *, const char *)>(object, 14);
    auto token_name = slot<const char *(*)(void *, Index)>(object, 15);
    auto first = slot<Index (*)(void *)>(object, 17);
    auto next = slot<Index (*)(void *, Index)>(object, 18);
    auto add = slot<void (*)(void *, const char *, const wchar_t *, const char *)>(object, 19);
    auto set = slot<void (*)(void *, Index, const wchar_t *)>(object, 20);
    auto save = slot<bool (*)(void *, const char *)>(object, 21);
    auto count = slot<int (*)(void *)>(object, 22);
    auto filename = slot<const char *(*)(void *, int)>(object, 23);
    auto entry_file = slot<const char *(*)(void *, Index)>(object, 24);
    auto reload = slot<void (*)(void *)>(object, 25);
#if defined(_WIN32)
    auto construct = slot<void (*)(void *, wchar_t *, int, const char *, void *)>(object, 27);
    auto construct_index = slot<void (*)(void *, wchar_t *, int, unsigned, void *)>(object, 26);
    auto format_keys = slot<void (*)(void *, char *, int, const char *, void *)>(object, 36);
#else
    auto construct = slot<void (*)(void *, wchar_t *, int, const char *, void *)>(object, 26);
    auto construct_index = slot<void (*)(void *, wchar_t *, int, unsigned, void *)>(object, 27);
    auto format_keys = slot<void (*)(void *, char *, int, const char *, void *)>(object, 35);
#endif
    auto install = slot<void (*)(void *, void *)>(object, 29);
    auto remove = slot<void (*)(void *, void *)>(object, 30);
    auto find_utf8 = slot<const char *(*)(void *, const char *)>(object, 32);
    auto match = [&](const char *token, std::wstring_view expected) {
        const auto *value = find(object, token);
        assert(value && std::wstring_view(value) == expected);
    };

    assert(!find(object, "missing"));
    assert(std::wstring_view(safe(object, "missing")) == L"#FIXME_LOCALIZATION_FAIL_MISSING_STRING");
    Callback callback;
    install(object, &callback);
    install(object, &callback);
    add(object, "Z", L"Zeta", "manual");
    add(object, "#Hash", L"Hash", "manual");
    add(object, "A", L"A %s1 %s9 %s10 %% %name% %unknown%", "manual");
    add(object, "N", L"é€中文🙂", "manual");
    assert(callback.calls == 0);
    assert(index(object, "Z") == 0 && index(object, "#z") == 0);
    assert(index(object, "Hash") == invalid && index(object, "#Hash") == invalid);
    const std::array<Index, 4> order{1, 2, 3, 0};
    Index current = first(object);
    for (const Index expected : order) {
        assert(current == expected && token_name(object, current));
        current = next(object, current);
    }
    assert(current == invalid);
    add(object, "z", L"Zeta", "manual");
    add(object, "Z", L"Changed", "manual");
    set(object, 0, L"Zeta");
    assert(callback.calls == 3);
    remove(object, &callback);
    set(object, 0, L"Zeta");
    assert(callback.calls == 3);
    match("#Z", L"Zeta");

    const char *utf8 = find_utf8(object, "N");
    assert(std::string_view(utf8) == "é€中文🙂");
    const char miss[] = "Missing";
    assert(find_utf8(object, miss) == miss);
    const char *same_buffer = find_utf8(object, "Z");
    assert(same_buffer == utf8 && std::string_view(utf8) == "Zeta");
    wchar_t wide[100]{};
    char narrow[100]{};
#if defined(_WIN32)
    assert(to_wide(object, "aé€中🙂", wide, sizeof(wide)) == 7);
    assert(std::wstring_view(wide) == L"aé€中🙂");
    assert(to_utf8(object, wide, narrow, sizeof(narrow)) == 14);
    assert(std::string_view(narrow) == "aé€中🙂");
    assert(to_wide(object, "aé", wide, 4) == 0 && wide[1] == 0);
    assert(to_utf8(object, L"aé", narrow, 3) == 0 && narrow[2] == 0);
#else
    assert(to_wide(object, "aé€中🙂", wide, sizeof(wide)) == 0);
    assert(std::wstring_view(wide) == L"aé€中🙂");
    assert(to_utf8(object, wide, narrow, sizeof(narrow)) == 0);
    assert(std::string_view(narrow) == "aé€中🙂");
    assert(to_wide(object, "aé", wide, 8) == 0 && std::wstring_view(wide) == L"a");
    assert(to_utf8(object, L"aé", narrow, 3) == 0 && std::string_view(narrow) == "a");
#endif
    assert(to_wide(object, nullptr, wide, sizeof(wide)) == 0 && wide[0] == 0);

    construct(object, wide, sizeof(wide), "A", nullptr);
    assert(std::wstring_view(wide) == L"A %s1 %s9 %s10 % %name% %unknown%");
    construct(object, wide, sizeof(wide), "Missing", nullptr);
    assert(std::wstring_view(wide) == L"Missing");
    construct_index(object, wide, sizeof(wide), invalid, nullptr);
    assert(std::wstring_view(wide) == L"[unknown string]");
    Value entry_name{11, "Ada", nullptr, 0, 1};
    Value entry_first{21, nullptr, L"first", 0, 5, &entry_name};
    Value entry_ninth{29, nullptr, L"ninth", 0, 5, &entry_first};
    Value root{};
    root.child = &entry_ninth;
    construct(object, wide, sizeof(wide), "A", &root);
    assert(std::wstring_view(wide) == L"A first ninth first0 % Ada [unknown]");
    format_keys(object, narrow, sizeof(narrow), "%s1 %name%", &root);
    assert(std::string_view(narrow) == "%s1 Ada");
    format_varargs(object, wide, 8 * sizeof(wchar_t), L"%s1 %s10 %%", 1, L"alpha");
    assert(std::wstring_view(wide) == L"alpha a");
#if defined(_WIN32)
    auto to_ucs2 = slot<int (*)(void *, const char *, wchar_t *, int)>(object, 38);
    auto from_ucs2 = slot<int (*)(void *, const wchar_t *, char *, int)>(object, 39);
    assert(to_ucs2(object, "é中", wide, sizeof(wide)) == 3 && std::wstring_view(wide) == L"é中");
    assert(from_ucs2(object, wide, narrow, sizeof(narrow)) == 6 && std::string_view(narrow) == "é中");
#else
    auto to_ucs2 = slot<int (*)(void *, const char *, char16_t *, int)>(object, 39);
    auto from_ucs2 = slot<int (*)(void *, const char16_t *, char *, int)>(object, 40);
    char16_t units[10]{};
    assert(to_ucs2(object, "é中", units, sizeof(units)) == 5 && std::u16string_view(units) == u"é中");
    from_ucs2(object, units, narrow, sizeof(narrow));
    assert(std::string_view(narrow) == "é中");
    slot<void (*)(void *, const char *, const char16_t *, const char *)>(object, 41)(
        object, "UCS", u"é中", "manual");
    match("UCS", L"é中");
#endif

    Filesystem fixtures;
    filesystem = &fixtures;
    assert(connect(object, factory) && init(object) == 1);
    fixtures.files["base_english.txt"] = localization_file(
        u"\"Dup\" \"first\"\r\n\"Dup\" \"second\"\r\n\"[english]Only\" \"en\"\r\n"
        u"\"Win32\" \"yes\" [$WIN32]\r\n\"Windows\" \"no\" [$WINDOWS]\r\n"
        u"\"Linux\" \"yes\" [$LINUX]\r\n\"Negated\" \"no\" [!$LINUX]\r\n"
        u"\"Posix\" \"yes\" [$POSIX]\r\n\"Compound\" \"yes\" [$WIN32 && !$WINDOWS]\r\n"
        u"\"SpaceOr\" \"no\" [$OSX || $LINUX]\r\n\"Or\" \"yes\" [$OSX||$LINUX]\r\n"
        u"\"SingleOr\" \"yes\" [$OSX|$LINUX]\r\n\"Paren\" \"yes\" [($LINUX)]\r\n"
        u"\"FalseCombo\" \"no\" [$OSX&&$LINUX]\r\n");
    fixtures.files["base_french.txt"] = localization_file(u"\"Dup\" \"later\"\r\n\"[english]Only\" \"no\"\r\n");
    command_language = "french";
    assert(addfile(object, "base_%language%.txt", "GAME", false));
    assert(fixtures.reads == 2 && fixtures.last_path == "GAME");
    assert(count(object) == 2 && std::string_view(filename(object, 0)) == "base_english.txt");
    match("Dup", L"later");
    match("[english]Only", L"en");
#if defined(_WIN32)
    match("Win32", L"yes");
    match("Negated", L"no");
    // The handoff parser reads the first unquoted token of a spaced expression.
    match("Compound", L"yes");
    for (auto name : {"Windows", "Linux", "Posix", "Or", "SingleOr", "Paren", "SpaceOr", "FalseCombo"})
        assert(!find(object, name));
#else
    for (auto name : {"Win32", "Linux", "Posix", "Compound", "Or", "SingleOr", "Paren"})
        match(name, L"yes");
    for (auto name : {"Windows", "Negated", "SpaceOr", "FalseCombo"})
        assert(!find(object, name));
#endif
    assert(std::string_view(entry_file(object, index(object, "Dup"))) == "base_french.txt");
    assert(save(object, "base_english.txt") && save(object, "base_french.txt"));
    assert(fixtures.files["base_english.txt"].find(utf16(u"\"Dup\"").substr(2)) == std::string::npos);
    assert(fixtures.files["base_french.txt"] == localization_file(u"\t\"Dup\"\t\t\"later\"\r\n"));

    fixtures.files["base_french.txt"] = localization_file(u"\"Reloaded\" \"new\"\r\n");
    reload(object);
    assert(count(object) == 2 && !find(object, "Dup"));
    match("Reloaded", L"new");
    fixtures.files["bad-ascii.txt"] = "plain text";
    fixtures.files["bad-endian.txt"] = utf16(u"\"lang\" {}", true);
    assert(!addfile(object, "bad-ascii.txt", nullptr, false));
    assert(!addfile(object, "bad-endian.txt", nullptr, false));
    assert(count(object) == 4 && !addfile(object, "/absolute/path.txt", nullptr, false));
    fixtures.files["truncated.txt"] = utf16(u"\"lang\" { \"Tokens\" { \"Before\" \"yes\" \"Last\" \"tail\r\n");
    fixtures.files["prefix.txt"] = utf16(u"garbage \"lang\" { \"Tokens\" { \"Unexpected\" \"no\" } }");
    assert(addfile(object, "truncated.txt", nullptr, false) && addfile(object, "prefix.txt", nullptr, false));
    match("Before", L"yes");
    match("Last", L"tail\r\n");
    assert(!find(object, "Unexpected"));

    clear(object);
    all_languages = true;
    assert(init(object) == 1);
    fixtures.files["caption_english.txt"] = localization_file(u"\"Width\" \"longer\"\r\n");
    fixtures.files["caption_french.txt"] = localization_file(u"\"Width\" \"tiny\"\r\n");
    Query query;
    slot<void (*)(void *, void *)>(object, 28)(object, &query);
    assert(addfile(object, "caption_%language%.txt", "GAME", false));
    match("Width", L"longer");
    assert(query.calls == 2);
    fixtures.files["resource/unit_frequency.txt"] = utf16(u"中日", true);
    auto frequency = slot<const wchar_t *(*)(void *, const char *)>(object, 31);
    assert(std::wstring_view(frequency(object, "unit")) == L"中日");
    assert(fixtures.last_path == "GAME");
    assert(std::wstring_view(frequency(object, "other")) == L"中日");

    slot<void (*)(void *)>(object, 1)(object);
    assert(harness::unload(library));
    std::cout << "PASS localization ABI, callbacks, UTF, formatting, language fallback and save/reload\n";
}
