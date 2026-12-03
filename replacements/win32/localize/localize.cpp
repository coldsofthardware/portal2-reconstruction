#include "platform/abi.hpp"
#include "platform/process.hpp"

#include "text.hpp"

#include <array>
#include <cstdarg>
#include <cstdio>
#include <deque>
#include <filesystem>
#include <fstream>
#include <map>
#include <optional>
#include <set>

namespace localization {
namespace {

namespace fs = std::filesystem;
using Index = std::uint32_t;
using Factory = void *(*)(const char *, int *);
using GetSingleton = void *(*)();
inline constexpr Index invalid_index = UINT32_MAX;

template <typename Method>
platform::Member<Method> slot(void *self, unsigned index) {
    void *const *table;
    std::memcpy(&table, self, sizeof(table));
    return reinterpret_cast<platform::Member<Method>>(table[index]);
}

void *singleton(const char *symbol) {
    const auto method = reinterpret_cast<GetSingleton>(platform::host_symbol(symbol));
    return method ? method() : nullptr;
}

void warning(const char *format, const char *value) {
    const auto method = reinterpret_cast<void (*)(const char *, ...)>(platform::host_symbol("Warning"));
    if (method)
        method(format, value);
    else
        std::fprintf(stderr, format, value);
}

void missing_token(const char *name) {
    #if defined(_WIN32)
    constexpr auto devmsg = "?DevMsg@@YAXPBDZZ";
#else
    constexpr auto devmsg = "_Z6DevMsgPKcz";
#endif
    const auto method = reinterpret_cast<void (*)(const char *, ...)>(platform::host_symbol(devmsg));
    constexpr auto format = "CLocalize::FindSafe failed to localize: %s\n";
    if (method)
        method(format, name ? name : "");
    else
        std::fprintf(stderr, format, name ? name : "");
}

struct CaseLess {
    using is_transparent = void;
    bool operator()(std::string_view left, std::string_view right) const {
        const auto length = std::min(left.size(), right.size());
        const int result = length ? platform::insensitive_compare(left.data(), right.data(), length) : 0;
        return result ? result < 0 : left.size() < right.size();
    }
};

bool equal(std::string_view left, std::string_view right) {
    return left.size() == right.size() && (left.empty() || platform::insensitive_compare(left.data(), right.data(), left.size()) == 0);
}

class FileAccess {
public:
    static void trace(const char *stage, const void *a = nullptr, const void *b = nullptr) {
        if (std::FILE *log = std::fopen("localize_debug.log", "ab")) {
            std::fprintf(log, "%s a=%p b=%p\n", stage, a, b);
            std::fclose(log);
        }
    }

    void connect(Factory factory) {
        filesystem_ = factory ? factory("VFileSystem017", nullptr) : nullptr;
        trace(factory ? "connect factory-present" : "connect factory-null", filesystem_);
        if (filesystem_) {
            void *const *table;
            std::memcpy(&table, filesystem_, sizeof(table));
            trace("connect vtable", table, table ? table[0] : nullptr);
        }
    }

    std::optional<std::string> read(const char *filename, const char *path_id) const {
        if (!filesystem_) {
            trace("read fallback-no-filesystem", filename);
            std::ifstream input(filename, std::ios::binary);
            if (!input) {
                trace("read ifstream-open-failed", filename);
                return std::nullopt;
            }
            return std::string(std::istreambuf_iterator<char>(input), std::istreambuf_iterator<char>());
        }
        auto base = static_cast<char *>(filesystem_) + sizeof(void *);
        auto handle = slot<void *(*)(void *, const char *, const char *, const char *)>(base, 2)(
            base, filename, "rb", path_id);
        if (!handle) {
            trace("read open-null", filename, path_id);
            return std::nullopt;
        }
        trace("read open-ok", filename);
        const auto close = slot<void (*)(void *, void *)>(base, 3);
        const auto size = slot<unsigned (*)(void *, void *)>(base, 6)(base, handle);
        if (!size || size > INT32_MAX) {
            close(base, handle);
            return size == 0 ? std::optional(std::string{}) : std::nullopt;
        }
        unsigned offset_alignment{}, size_alignment{}, buffer_alignment{};
        const auto constraints = slot<bool (*)(void *, void *, unsigned *, unsigned *, unsigned *)>(
            filesystem_, 85);
        unsigned capacity = size;
        if (constraints && constraints(filesystem_, handle, &offset_alignment, &size_alignment, &buffer_alignment) &&
            size_alignment > 1) {
            const auto remainder = size % size_alignment;
            if (remainder && size_alignment - remainder <= INT32_MAX - size)
                capacity += size_alignment - remainder;
        }
        const auto allocate = slot<void *(*)(void *, void *, unsigned, unsigned)>(filesystem_, 86);
        const auto release = slot<void (*)(void *, void *)>(filesystem_, 87);
        const auto read_ex = slot<int (*)(void *, void *, int, int, void *)>(filesystem_, 72);
        std::string result(size, '\0');
        if (allocate && release && read_ex) {
            void *buffer = allocate(filesystem_, handle, capacity, 0);
            const int count = buffer ? read_ex(filesystem_, buffer, capacity, size, handle) : -1;
            close(base, handle);
            if (count == static_cast<int>(size))
                std::memcpy(result.data(), buffer, size);
            if (buffer)
                release(filesystem_, buffer);
            if (count != static_cast<int>(size))
                return std::nullopt;
        } else {
            const auto read_file = slot<int (*)(void *, void *, int, void *)>(base, 0);
            const int count = read_file ? read_file(base, result.data(), size, handle) : -1;
            close(base, handle);
            if (count != static_cast<int>(size))
                return std::nullopt;
        }
        return result;
    }

    bool write(const char *filename, const std::string &data) const {
        if (!filesystem_) {
            std::ofstream output(filename, std::ios::binary | std::ios::trunc);
            output.write(data.data(), data.size());
            output.close();
            return static_cast<bool>(output);
        }
        if (data.size() > INT32_MAX)
            return false;
        auto base = static_cast<char *>(filesystem_) + sizeof(void *);
        auto handle = slot<void *(*)(void *, const char *, const char *, const char *)>(base, 2)(
            base, filename, "wb", nullptr);
        if (!handle)
            return false;
        int written = slot<int (*)(void *, const void *, int, void *)>(base, 1)(
            base, data.data(), data.size(), handle);
        slot<void (*)(void *, void *)>(base, 3)(base, handle);
        return written == static_cast<int>(data.size());
    }

    std::vector<std::string> languages(std::string prefix) const {
        std::vector<std::string> names;
        const auto root = fs::path(prefix).parent_path();
        if (filesystem_) {
            int find_handle = 0;
            const auto first = slot<const char *(*)(void *, const char *, int *)>(filesystem_, 30);
            const auto next = slot<const char *(*)(void *, int)>(filesystem_, 31);
            const auto close = slot<void (*)(void *, int)>(filesystem_, 33);
            if (!first || !next || !close)
                return names;
            const auto wildcard = prefix + "*.txt";
            for (auto name = first(filesystem_, wildcard.c_str(), &find_handle); name;
                 name = next(filesystem_, find_handle))
                names.push_back((root / name).string());
            close(filesystem_, find_handle);
        } else {
            std::error_code error;
            for (fs::directory_iterator it(root.empty() ? fs::path(".") : root, error), end;
                 !error && it != end; it.increment(error)) {
                auto name = it->path().filename();
                if (name.string().starts_with(fs::path(prefix).filename().string()) && name.extension() == ".txt")
                    names.push_back((root / name).string());
            }
            std::sort(names.begin(), names.end());
        }
        return names;
    }

private:
    void *filesystem_ = nullptr;
};

template <typename T>
T at(const void *object, unsigned offset) {
    T value;
    std::memcpy(&value, static_cast<const char *>(object) + offset, sizeof(value));
    return value;
}

std::wstring variable(void *variables, const std::string &name) {
    auto system = singleton("KeyValuesSystem");
    if (!system)
        return L"[unknown]";
    const int symbol = slot<int (*)(void *, const char *, bool)>(system, 3)(system, name.c_str(), false);
    if (symbol < 0)
        return L"[unknown]";
    for (auto root = variables; root; root = at<void *>(root, 28)) {
        for (auto child = at<void *>(root, 24); child; child = at<void *>(child, 20)) {
            if ((at<unsigned>(child, 0) & 0xffffff) != static_cast<unsigned>(symbol))
                continue;
            switch (at<unsigned char>(child, 16)) {
                case 1: {
                    const auto value = at<const char *>(child, 4);
                    return value ? wide(value) : L"";
                }
                case 2: return std::to_wstring(at<int>(child, 12));
                case 3: return std::to_wstring(at<float>(child, 12));
                case 5: {
                    const auto value = at<const wchar_t *>(child, 8);
                    return value ? value : L"";
                }
                case 7: {
                    const auto value = at<const std::uint64_t *>(child, 4);
                    return value ? std::to_wstring(*value) : L"";
                }
                default: return L"[unknown]";
            }
        }
    }
    return L"[unknown]";
}

template <typename Unit>
std::basic_string<Unit> positional(const Unit *format, int count, va_list arguments) {
    if (!format)
        return {};
    std::array<const Unit *, 9> values{};
    va_list copy;
    va_copy(copy, arguments);
    const auto limit = std::clamp(count, 0, static_cast<int>(values.size()));
    for (int index = 0; index < limit; ++index)
        values[index] = va_arg(copy, const Unit *);
    va_end(copy);

    std::basic_string<Unit> output;
    std::basic_string_view<Unit> text(format);
    while (!text.empty()) {
        if (text.size() >= 2 && text[0] == '%' && text[1] == '%') {
            output += '%';
            text.remove_prefix(2);
        } else if (text.size() >= 3 && text[0] == '%' && text[1] == 's') {
            const auto index = text[2] - '1';
            if (index < 0 || index >= static_cast<int>(values.size()))
                break;
            if (index < limit) {
                if (!values[index])
                    break;
                output += values[index];
                text.remove_prefix(3);
            } else {
                output += text[0];
                text.remove_prefix(1);
            }
        } else {
            output += text[0];
            text.remove_prefix(1);
        }
    }
    return output;
}

std::wstring substitutions(std::wstring_view format, void *values, bool token_format) {
    std::wstring output;
    while (!format.empty()) {
        if (format.front() != L'%' || format.size() < 2) {
            output += format.front();
            format.remove_prefix(1);
        } else if (format[1] == L'%') {
            output += L'%';
            format.remove_prefix(2);
        } else if (format.size() >= 3 && format[1] == L's' && format[2] >= L'1' && format[2] <= L'9') {
            const auto key = format.substr(1, 2);
            output += token_format && values ? variable(values, utf8(key)) : std::wstring(format.substr(0, 3));
            format.remove_prefix(3);
        } else {
            const auto end = format.find(L'%', 1);
            if (!values || !std::iswalnum(format[1]) || end == std::wstring_view::npos) {
                output += L'%';
                format.remove_prefix(1);
            } else {
                output += variable(values, utf8(format.substr(1, end - 1)));
                format.remove_prefix(end + 1);
            }
        }
    }
    return output;
}

struct Entry {
    std::string name;
    std::wstring value;
    std::string file;
    bool from_file;
    bool present = true;
};

struct Source {
    std::string file;
    std::string path_id;
    bool fallback;
};

class Localize {
public:
    // The slot comments use source declaration order. The Microsoft ABI
    // reverses the ConstructString, FormatVarargs and FormatKeyValues overload groups.
    virtual bool Connect(Factory factory) { files_.connect(factory); return true; }              // 0
    virtual void Disconnect() { files_.connect(nullptr); }                                       // 1
    virtual void *QueryInterface(const char *) { return nullptr; }                               // 2
    virtual int Init();                                                                          // 3
    virtual void Shutdown() {}                                                                  // 4
    virtual const void *GetDependencies() { return nullptr; }                                    // 5
    virtual int GetTier() { return 2; }                                                           // 6
    virtual void Reconnect(Factory factory, const char *name);                                     // 7
    virtual bool AddFile(const char *file, const char *path, bool fallback);                       // 8
    virtual void RemoveAll();                                                                    // 9
    virtual wchar_t *Find(const char *name) { return GetValueByIndex(FindIndex(name)); }            // 10
    virtual const wchar_t *FindSafe(const char *name);                                            // 11
    virtual int ConvertANSIToUnicode(const char *input, wchar_t *output, int bytes);              // 12
    virtual int ConvertUnicodeToANSI(const wchar_t *input, char *output, int bytes);              // 13
    virtual Index FindIndex(const char *name);                                                    // 14
    virtual const char *GetNameByIndex(Index index);                                              // 15
    virtual wchar_t *GetValueByIndex(Index index);                                                // 16
    virtual Index GetFirstStringIndex();                                                         // 17
    virtual Index GetNextStringIndex(Index index);                                                // 18
    virtual void AddString(const char *name, const wchar_t *value, const char *file);              // 19
    virtual void SetValueByIndex(Index index, const wchar_t *value);                               // 20
    virtual bool SaveToFile(const char *file);                                                    // 21
    virtual int GetLocalizationFileCount() { return sources_.size(); }                            // 22
    virtual const char *GetLocalizationFileName(int index);                                       // 23
    virtual const char *GetFileNameByIndex(Index index);                                          // 24
    virtual void ReloadLocalizationFiles();                                                      // 25
    virtual void ConstructString(wchar_t *output, int bytes, const char *name, void *variables);   // 26
    virtual void ConstructString(wchar_t *output, int bytes, Index index, void *variables);        // 27
    virtual void SetTextQuery(void *query) { query_ = query; }                                     // 28
    virtual void InstallChangeCallback(void *callback);                                          // 29
    virtual void RemoveChangeCallback(void *callback) { std::erase(callbacks_, callback); }        // 30
    virtual wchar_t *GetAsianFrequencySequence(const char *language);                              // 31
    virtual const char *FindAsUTF8(const char *name);                                              // 32
    virtual void FormatVarargs(char *out, int bytes, const char *fmt, int n, va_list args) {         // 33
        terminate<char>(out, bytes, positional(fmt, n, args));
    }
    virtual void FormatVarargs(wchar_t *out, int bytes, const wchar_t *fmt, int n, va_list args) {   // 34
        terminate<wchar_t>(out, bytes, positional(fmt, n, args));
    }
    virtual void FormatKeyValues(char *out, int bytes, const char *fmt, void *values);              // 35
    virtual void FormatKeyValues(wchar_t *out, int bytes, const wchar_t *fmt, void *values);        // 36
    virtual ~Localize() = default;                                                               // 37–38
#if defined(_WIN32)
    virtual int ConvertANSIToUCS2(const char *input, wchar_t *output, int bytes) {
        return ConvertANSIToUnicode(input, output, bytes);
    }
    virtual int ConvertUCS2ToANSI(const wchar_t *input, char *output, int bytes) {
        return ConvertUnicodeToANSI(input, output, bytes);
    }
#else
    virtual int ConvertANSIToUCS2(const char *input, char16_t *output, int bytes);                 // 39
    virtual int ConvertUCS2ToANSI(const char16_t *input, char *output, int bytes);                 // 40
    virtual void AddString(const char *name, const char16_t *value, const char *file);             // 41
#endif

private:
    Entry *entry(Index index);
    void put(std::string name, std::wstring value, std::string file, bool from_file);
    void changed();
    void notify();
    std::optional<std::vector<Token>> load(const Source &source) const;
    bool add(Source source);

    FileAccess files_;
    std::deque<Entry> entries_;
    std::map<std::string, Index, CaseLess> indices_;
    std::vector<Source> sources_;
    std::vector<void *> callbacks_;
    void *query_ = nullptr;
    bool all_languages_ = false;
    bool batch_ = false;
    bool changed_in_batch_ = false;
    bool frequency_loaded_ = false;
    std::wstring frequency_;
};

int Localize::Init() {
    void *command_line = singleton("CommandLine");
    if (command_line) {
        all_languages_ = slot<int (*)(void *, const char *)>(command_line, 10)(
            command_line, "-all_languages") > 0;
    }
    return 1;
}

void Localize::Reconnect(Factory factory, const char *name) {
    if (name && std::string_view(name) == "VFileSystem017")
        files_.connect(factory);
}

std::optional<std::vector<Token>> Localize::load(const Source &source) const {
    auto bytes = files_.read(source.file.c_str(), source.path_id.empty() ? nullptr : source.path_id.c_str());
    if (!bytes)
        return std::nullopt;
    if (!bytes->starts_with("\xff\xfe")) {
        warning("Ignoring non-unicode close caption file %s\n", source.file.c_str());
        return std::nullopt;
    }
    std::vector<Token> tokens;
    parse(decode_utf16(std::string_view(*bytes).substr(2)),
          std::string_view(source.file).find("_english.txt") != std::string_view::npos, tokens);
    return tokens;
}

bool Localize::add(Source source) {
    std::erase_if(sources_, [&](const Source &current) { return equal(current.file, source.file); });
    sources_.push_back(source);
    const auto tokens = load(source);
    if (!tokens) {
        warning("ILocalize::AddFile() failed to load file \"%s\".\n", source.file.c_str());
        return false;
    }
    for (const auto &token : *tokens)
        put(token.name, token.value, source.file, true);
    return true;
}

bool Localize::AddFile(const char *name, const char *path, bool fallback) {
    if (!valid_path(name))
        return false;
    const std::string pattern(name);
    const auto offset = pattern.find("%language%");
    if (offset == std::string::npos)
        return add({pattern, path ? path : "", fallback});

    if (all_languages_) {
        batch_ = true;
        bool success = true;
        for (const auto &language : files_.languages(pattern.substr(0, offset)))
            success = add({language, "", true}) && success;
        batch_ = false;
        if (changed_in_batch_) {
            changed_in_batch_ = false;
            notify();
        }
        return success;
    }

    auto expand = [&](std::string_view language) {
        return pattern.substr(0, offset) + std::string(language) + pattern.substr(offset + 10);
    };
    const bool english = add({expand("english"), path ? path : "", fallback});
    if (void *command_line = singleton("CommandLine")) {
        const char *language = slot<const char *(*)(void *, const char *, const char *)>(command_line, 6)(
            command_line, "-language", "english");
        if (language && *language && !equal(language, "english") && !equal(language, "unknown"))
            return add({expand(language), path ? path : "", fallback}) && english;
    }
    return english;
}

void Localize::RemoveAll() {
    entries_.clear();
    indices_.clear();
    sources_.clear();
}

const wchar_t *Localize::FindSafe(const char *name) {
    if (auto *found = Find(name))
        return found;
    missing_token(name);
    return L"#FIXME_LOCALIZATION_FAIL_MISSING_STRING";
}

#if defined(_WIN32)
int Localize::ConvertANSIToUnicode(const char *input, wchar_t *output, int bytes) {
    const int capacity = bytes / sizeof(wchar_t);
    if (!output || bytes < static_cast<int>(sizeof(wchar_t)))
        return 0;
    if (!input) {
        output[0] = 0;
        return 0;
    }
    const int count = MultiByteToWideChar(CP_UTF8, 0, input, -1, output, capacity);
    output[capacity - 1] = 0;
    return count;
}

int Localize::ConvertUnicodeToANSI(const wchar_t *input, char *output, int bytes) {
    if (!output || bytes <= 0)
        return 0;
    if (!input) {
        output[0] = 0;
        return 0;
    }
    const int count = WideCharToMultiByte(CP_UTF8, 0, input, -1, output, bytes, nullptr, nullptr);
    output[bytes - 1] = 0;
    return count;
}
#else
int Localize::ConvertANSIToUnicode(const char *input, wchar_t *output, int bytes) {
    convert("UTF-8", "UTF-32LE", input ? std::string_view(input) : std::string_view{}, output, bytes, 4);
    return 0;
}

int Localize::ConvertUnicodeToANSI(const wchar_t *input, char *output, int bytes) {
    std::wstring_view text = input ? std::wstring_view(input) : std::wstring_view{};
    convert("UTF-32LE", "UTF-8", {reinterpret_cast<const char *>(text.data()), text.size() * sizeof(wchar_t)},
            output, bytes, 1);
    return 0;
}

#endif

Index Localize::FindIndex(const char *name) {
    if (!name)
        return invalid_index;
    auto found = indices_.find(name + (*name == '#'));
    return found == indices_.end() ? invalid_index : found->second;
}

Entry *Localize::entry(Index index) {
    return index < entries_.size() && entries_[index].present ? &entries_[index] : nullptr;
}

const char *Localize::GetNameByIndex(Index index) {
    const auto *value = entry(index);
    return value ? value->name.c_str() : nullptr;
}

wchar_t *Localize::GetValueByIndex(Index index) {
    auto *value = entry(index);
    return value ? value->value.data() : nullptr;
}

Index Localize::GetFirstStringIndex() {
    return indices_.empty() ? invalid_index : indices_.begin()->second;
}

Index Localize::GetNextStringIndex(Index index) {
    const auto *value = entry(index);
    if (!value)
        return invalid_index;
    const auto next = indices_.upper_bound(value->name);
    return next == indices_.end() ? invalid_index : next->second;
}

void Localize::put(std::string name, std::wstring value, std::string file, bool from_file) {
    auto found = indices_.find(name);
    if (found == indices_.end()) {
        const auto index = static_cast<Index>(entries_.size());
        entries_.push_back({name, std::move(value), std::move(file), from_file});
        indices_.emplace(std::move(name), index);
        return;
    }
    auto &current = entries_[found->second];
    if (all_languages_ && query_) {
        const auto width = slot<int (*)(void *, const wchar_t *)>(query_, 0);
        if (width(query_, value.c_str()) < width(query_, current.value.c_str()))
            return;
    }
    current.value = std::move(value);
    current.file = std::move(file);
    current.from_file = from_file;
    changed();
}

void Localize::AddString(const char *name, const wchar_t *value, const char *file) {
    if (name && value)
        put(name, value, file ? file : "", false);
}

void Localize::SetValueByIndex(Index index, const wchar_t *value) {
    if (auto *current = entry(index); current && value) {
        current->value = value;
        changed();
    }
}

bool Localize::SaveToFile(const char *file) {
    if (!file || !*file)
        return false;
    std::wstring text = L"\"lang\"\r\n{\r\n\"Language\" \"English\"\r\n\"Tokens\"\r\n{\r\n";
    for (const auto &[name, index] : indices_) {
        const auto &record = entries_[index];
        if (record.file == file) {
            text += L"\t\"";
            text += wide(name);
            text += L"\"\t\t\"";
            text += record.value;
            text += L"\"\r\n";
        }
    }
    text += L"}\r\n}\r\n";
    return files_.write(file, "\xff\xfe" + encode_utf16(text));
}

const char *Localize::GetLocalizationFileName(int index) {
    return index >= 0 && static_cast<std::size_t>(index) < sources_.size() ?
        sources_[index].file.c_str() : nullptr;
}

const char *Localize::GetFileNameByIndex(Index index) {
    const auto *value = entry(index);
    return value ? value->file.c_str() : nullptr;
}

void Localize::ReloadLocalizationFiles() {
    const auto sources = sources_;
    std::set<std::string, CaseLess> loaded;
    for (const auto &source : sources) {
        if (auto tokens = load(source)) {
            for (const auto &token : *tokens) {
                loaded.insert(token.name);
                put(token.name, token.value, source.file, true);
            }
        }
    }
    bool removed = false;
    for (auto &record : entries_) {
        if (record.present && record.from_file && !loaded.contains(record.name)) {
            indices_.erase(record.name);
            record.present = false;
            removed = true;
        }
    }
    if (removed)
        changed();
}

void Localize::ConstructString(wchar_t *out, int bytes, const char *name, void *variables) {
    const auto index = FindIndex(name);
    if (index == invalid_index)
        ConvertANSIToUnicode(name, out, bytes);
    else
        ConstructString(out, bytes, index, variables);
}

void Localize::ConstructString(wchar_t *out, int bytes, Index index, void *variables) {
    const auto *value = entry(index);
    terminate<wchar_t>(out, bytes, value ? substitutions(value->value, variables, true) : L"[unknown string]");
}

void Localize::notify() {
    const auto callbacks = callbacks_;
    for (auto *callback : callbacks) {
        if (std::find(callbacks_.begin(), callbacks_.end(), callback) != callbacks_.end())
            slot<void (*)(void *)>(callback, 0)(callback);
    }
}

void Localize::changed() {
    if (batch_)
        changed_in_batch_ = true;
    else
        notify();
}

void Localize::InstallChangeCallback(void *callback) {
    if (!callback)
        return;
    if (std::find(callbacks_.begin(), callbacks_.end(), callback) == callbacks_.end())
        callbacks_.push_back(callback);
    else
        warning("%s\n", "Localize change callback already installed");
}

wchar_t *Localize::GetAsianFrequencySequence(const char *language) {
    if (!frequency_loaded_ && language) {
        frequency_loaded_ = true;
        const std::string filename = std::string("resource/") + language + "_frequency.txt";
        if (auto data = files_.read(filename.c_str(), "GAME"); data && data->size() > 2) {
            std::string_view bytes(*data);
            const bool big_endian = bytes.starts_with("\xfe\xff");
            if (big_endian || bytes.starts_with("\xff\xfe"))
                bytes.remove_prefix(2);
            frequency_ = decode_utf16(bytes, big_endian);
        }
    }
    return frequency_.empty() ? nullptr : frequency_.data();
}

const char *Localize::FindAsUTF8(const char *name) {
    static char buffer[2048];
    if (const auto *value = Find(name)) {
        ConvertUnicodeToANSI(value, buffer, sizeof(buffer));
        return buffer;
    }
    return name;
}

void Localize::FormatKeyValues(char *out, int bytes, const char *fmt, void *values) {
    terminate<char>(out, bytes, fmt ? utf8(substitutions(wide(fmt), values, false)) : "");
}

void Localize::FormatKeyValues(wchar_t *out, int bytes, const wchar_t *fmt, void *values) {
    terminate<wchar_t>(out, bytes, fmt ? substitutions(fmt, values, false) : L"");
}

#if !defined(_WIN32)
int Localize::ConvertANSIToUCS2(const char *input, char16_t *output, int bytes) {
    return convert("UTF-8", "UCS-2LE", input ? std::string_view(input) : std::string_view{}, output, bytes, 2);
}

int Localize::ConvertUCS2ToANSI(const char16_t *input, char *output, int bytes) {
    const std::u16string_view text = input ? std::u16string_view(input) : std::u16string_view{};
    convert("UTF-16LE", "UTF-8", {reinterpret_cast<const char *>(text.data()), text.size() * sizeof(char16_t)},
            output, bytes, 1);
    return 0;
}

void Localize::AddString(const char *name, const char16_t *value, const char *file) {
    if (name && value) {
        const auto bytes = std::char_traits<char16_t>::length(value) * sizeof(char16_t);
        put(name, decode_utf16({reinterpret_cast<const char *>(value), bytes}), file ? file : "", false);
    }
}

#endif

static_assert(sizeof(void *) == 4 && sizeof(bool) == 1);
#if defined(_WIN32)
static_assert(sizeof(wchar_t) == 2);
#else
static_assert(sizeof(wchar_t) == 4);
#endif

void *create_localize() {
    static Localize localize;
    return &localize;
}

struct Registration {
    void *(*create)();
    const char *name;
    Registration *next;
};

Registration localize_registration{create_localize, "Localize_001", nullptr};

}  // namespace
}  // namespace localization

extern "C" {

P2_PROTECTED localization::Registration *s_pInterfaceRegs =
    &localization::localize_registration;

P2_EXPORT void *CreateInterface(const char *name, int *result) {
    if (name) {
        for (auto *entry = s_pInterfaceRegs; entry; entry = entry->next) {
            if (std::strcmp(entry->name, name) == 0) {
                if (result)
                    *result = 0;
                return entry->create();
            }
        }
    }
    if (result)
        *result = 1;
    return nullptr;
}

}  // extern "C"
