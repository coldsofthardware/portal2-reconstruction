#pragma once

#include <algorithm>
#include <cstdint>
#include <cstring>
#include <cwctype>
#include <iconv.h>
#include <string>
#include <string_view>
#include <vector>

namespace localization {

struct Token {
    std::string name;
    std::wstring value;
};

bool parse(std::wstring_view content, bool english, std::vector<Token> &tokens);
std::string utf8(std::wstring_view input);
std::wstring wide(std::string_view input);
std::wstring decode_utf16(std::string_view bytes, bool big_endian = false);
std::string encode_utf16(std::wstring_view text);
bool valid_path(const char *name);

template <typename Unit>
void terminate(Unit *output, int capacity_bytes, std::basic_string_view<Unit> text) {
    if (!output || capacity_bytes < static_cast<int>(sizeof(Unit)))
        return;
    const auto size = std::min(text.size(), static_cast<std::size_t>(capacity_bytes) / sizeof(Unit) - 1);
    if (size)
        std::memcpy(output, text.data(), size * sizeof(Unit));
    output[size] = 0;
}

int convert(const char *from, const char *to, std::string_view input,
            void *output, int capacity, unsigned terminator_bytes);

}  // namespace localization
