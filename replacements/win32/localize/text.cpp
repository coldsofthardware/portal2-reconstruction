#include "text.hpp"

#include <cerrno>
#include <climits>
#include <filesystem>
#include "platform/windows.hpp"

#if !defined(_WIN32)
#include <iconv.h>
#endif

namespace localization {
namespace {

#if !defined(_WIN32)
std::string converted(const char *from, const char *to, std::string_view input) {
    if (input.empty())
        return {};
    const auto converter = iconv_open(to, from);
    if (converter == reinterpret_cast<iconv_t>(-1))
        return {};
    std::string output(input.size() * 4, '\0');
    char *input_ptr = const_cast<char *>(input.data());
    char *output_ptr = output.data();
    std::size_t remaining = input.size();
    std::size_t room = output.size();
    iconv(converter, &input_ptr, &remaining, &output_ptr, &room);
    iconv_close(converter);
    output.resize(output.size() - room);
    return output;
}

#endif

enum class Kind { word, quoted, conditional, open, close, end };
struct Lexeme { Kind kind; std::wstring_view value; };

class Scanner {
public:
    explicit Scanner(std::wstring_view content) : content_(content) {}

    Lexeme next() {
        for (;;) {
            while (!content_.empty() && std::iswspace(content_.front()))
                content_.remove_prefix(1);
            if (!content_.starts_with(L"//"))
                break;
            const auto newline = content_.find(L'\n');
            if (newline == std::wstring_view::npos) {
                content_ = {};
                break;
            }
            content_.remove_prefix(newline);
        }
        if (content_.empty() || content_.front() == L'\0')
            return {Kind::end, {}};
        const wchar_t first = content_.front();
        if (first == L'{' || first == L'}') {
            auto lexeme = content_.substr(0, 1);
            content_.remove_prefix(1);
            return {first == L'{' ? Kind::open : Kind::close, lexeme};
        }
        if (first == L'"') {
            content_.remove_prefix(1);
            const auto stop = content_.find(L'"');
            auto lexeme = content_.substr(0, stop);
            content_.remove_prefix(stop == std::wstring_view::npos ? lexeme.size() : stop + 1);
            return {Kind::quoted, lexeme};
        }
        if (content_.starts_with(L"[$") || content_.starts_with(L"[!$") || content_.starts_with(L"[(")) {
            const auto stop = content_.find(L']');
            if (stop != std::wstring_view::npos) {
                auto lexeme = content_.substr(1, stop - 1);
                content_.remove_prefix(stop + 1);
                return {Kind::conditional, lexeme};
            }
        }
        std::size_t size = 0;
        while (size < content_.size() && !std::iswspace(content_[size]) && content_[size] != L'{' &&
               content_[size] != L'}' && content_[size] != L'"' && content_[size] != L'\0')
            ++size;
        auto lexeme = content_.substr(0, size);
        content_.remove_prefix(size);
        return {Kind::word, lexeme};
    }

private:
    std::wstring_view content_;
};

class Conditional {
public:
    explicit Conditional(std::wstring_view expression) : remaining_(expression) {}

    bool evaluate() {
        const bool result = disjunction(0);
        return valid_ && remaining_.empty() && result;
    }

private:
    bool take(std::wstring_view token) {
        if (!remaining_.starts_with(token))
            return false;
        remaining_.remove_prefix(token.size());
        return true;
    }

    bool disjunction(unsigned depth) {
        bool result = conjunction(depth);
        while (take(L"||") || take(L"|")) {
            const bool term = conjunction(depth);
            result = result || term;
        }
        return result;
    }

    bool conjunction(unsigned depth) {
        bool result = factor(depth);
        while (take(L"&&")) {
            const bool term = factor(depth);
            result = result && term;
        }
        return result;
    }

    bool factor(unsigned depth) {
        if (depth >= 64) {
            valid_ = false;
            return false;
        }
        if (take(L"!"))
            return !factor(depth + 1);
        if (take(L"(")) {
            const bool result = disjunction(depth + 1);
            if (!take(L")"))
                valid_ = false;
            return result;
        }
        if (!take(L"$")) {
            valid_ = false;
            return false;
        }
        std::size_t length = 0;
        while (length < remaining_.size() && std::iswalnum(remaining_[length]))
            ++length;
        if (!length)
            valid_ = false;
        const auto symbol = remaining_.substr(0, length);
        remaining_.remove_prefix(length);
#if defined(_WIN32)
        return symbol == L"WIN32";
#else
        return symbol == L"WIN32" || symbol == L"LINUX" || symbol == L"POSIX";
#endif
    }

    std::wstring_view remaining_;
    bool valid_ = true;
};

bool conditional(std::wstring_view expression) {
    // The Source token reader accepts the initial unquoted token of a spaced condition.
    const auto end = expression.find_first_of(L" \t\r\n");
    return Conditional(expression.substr(0, end)).evaluate();
}

bool equal(std::wstring_view token, std::wstring_view name) {
    return token.size() == name.size() &&
           std::equal(token.begin(), token.end(), name.begin(), [](wchar_t a, wchar_t b) {
               return std::towlower(a) == std::towlower(b);
           });
}

}  // namespace

bool parse(std::wstring_view content, bool english, std::vector<Token> &tokens) {
    Scanner scan(content);
    const auto first = scan.next();
    if (!equal(first.value, L"lang") || scan.next().kind != Kind::open)
        return true;
    for (auto key = scan.next(); key.kind != Kind::end && key.kind != Kind::close; key = scan.next()) {
        if (!equal(key.value, L"Tokens")) {
            scan.next();
            continue;
        }
        if (scan.next().kind != Kind::open)
            return true;
        auto name = scan.next();
        while (name.kind != Kind::close && name.kind != Kind::end) {
            const auto value = scan.next();
            if (value.kind == Kind::end || value.kind == Kind::close)
                return true;
            auto next = scan.next();
            bool accepted = true;
            if (next.kind == Kind::conditional) {
                accepted = conditional(next.value);
                next = scan.next();
            }
            if ((name.kind == Kind::quoted || name.kind == Kind::word) && accepted &&
                value.value.size() < 4096 && !name.value.empty() &&
                (english || !equal(name.value.substr(0, 9), L"[english]"))) {
                tokens.push_back({utf8(name.value), std::wstring(value.value)});
            }
            name = next;
        }
        break;
    }
    return true;
}

#if defined(_WIN32)
std::string utf8(std::wstring_view input) {
    if (input.empty() || input.size() > INT_MAX)
        return {};
    const auto count = static_cast<int>(input.size());
    const auto length = WideCharToMultiByte(CP_UTF8, 0, input.data(), count, nullptr, 0, nullptr, nullptr);
    if (!length)
        return {};
    std::string output(length, '\0');
    WideCharToMultiByte(CP_UTF8, 0, input.data(), count, output.data(), length, nullptr, nullptr);
    return output;
}

std::wstring wide(std::string_view input) {
    if (input.empty() || input.size() > INT_MAX)
        return {};
    const auto count = static_cast<int>(input.size());
    const auto length = MultiByteToWideChar(CP_UTF8, 0, input.data(), count, nullptr, 0);
    if (!length)
        return {};
    std::wstring output(length, L'\0');
    MultiByteToWideChar(CP_UTF8, 0, input.data(), count, output.data(), length);
    return output;
}

std::wstring decode_utf16(std::string_view bytes, bool big_endian) {
    std::wstring output;
    output.reserve(bytes.size() / 2);
    for (std::size_t i = 0; i + 1 < bytes.size(); i += 2) {
        const auto first = static_cast<unsigned char>(bytes[i]);
        const auto second = static_cast<unsigned char>(bytes[i + 1]);
        output.push_back(static_cast<wchar_t>(big_endian ? (first << 8) | second : first | (second << 8)));
    }
    return output;
}

std::string encode_utf16(std::wstring_view text) {
    if (text.empty())
        return {};
    return {reinterpret_cast<const char *>(text.data()), text.size() * sizeof(wchar_t)};
}
#else
std::string utf8(std::wstring_view input) {
    return converted("UTF-32LE", "UTF-8",
                     {reinterpret_cast<const char *>(input.data()), input.size() * sizeof(wchar_t)});
}

std::wstring wide(std::string_view input) {
    const auto output = converted("UTF-8", "UTF-32LE", input);
    std::wstring result(output.size() / sizeof(wchar_t), L'\0');
    if (!output.empty())
        std::memcpy(result.data(), output.data(), output.size());
    return result;
}

std::wstring decode_utf16(std::string_view bytes, bool big_endian) {
    const auto converted_bytes = converted(big_endian ? "UTF-16BE" : "UTF-16LE", "UTF-32LE", bytes);
    std::wstring result(converted_bytes.size() / sizeof(wchar_t), L'\0');
    if (!converted_bytes.empty())
        std::memcpy(result.data(), converted_bytes.data(), converted_bytes.size());
    return result;
}

std::string encode_utf16(std::wstring_view text) {
    return converted("UTF-32LE", "UTF-16LE",
                     {reinterpret_cast<const char *>(text.data()), text.size() * sizeof(wchar_t)});
}

#endif

bool valid_path(const char *name) {
    if (!name || !*name || name[0] == '\\' || (name[0] && name[1] == ':'))
        return false;
    return !std::filesystem::path(name).has_root_path();
}

#if !defined(_WIN32)
int convert(const char *from, const char *to, std::string_view input,
            void *output, int capacity, unsigned terminator_bytes) {
    if (!output || capacity < 0 || static_cast<unsigned>(capacity) < terminator_bytes)
        return 0;
    auto *destination = static_cast<char *>(output);
    auto available = static_cast<unsigned>(capacity) - terminator_bytes;
    available -= available % terminator_bytes;
    std::size_t room = available;
    auto converter = iconv_open(to, from);
    bool success = false;
    if (converter != reinterpret_cast<iconv_t>(-1)) {
        char *begin = const_cast<char *>(input.data());
        std::size_t remaining = input.size();
        success = iconv(converter, &begin, &remaining, &destination, &room) != static_cast<std::size_t>(-1);
        iconv_close(converter);
    }
    std::memset(destination, 0, terminator_bytes);
    return success ? static_cast<int>(input.size()) : 0;
}

#endif

}  // namespace localization
