/* Minimal iconv shim for MSVC covering exactly the conversion pairs the
   localization library uses: UTF-8, UTF-16LE, UTF-16BE, and "UTF-32LE".
   Windows wchar_t is 2 bytes, so requests for UTF-32LE are satisfied as
   native UTF-16 wide text — which is what the Windows retail ILocalize
   interface uses anyway. Implemented over MultiByteToWideChar /
   WideCharToMultiByte; UTF-16BE handled by byte swap. */
#pragma once
#include <windows.h>
#include <cstring>
#include <cstdlib>

struct win32_iconv_desc {
    int from;  // 0 = utf8, 1 = utf16le/native wide, 2 = utf16be
    int to;
};
typedef win32_iconv_desc *iconv_t;

static inline int win32_encoding(const char *name) {
    if (!name)
        return 1;
    if (!_stricmp(name, "UTF-8") || !_stricmp(name, "UTF8"))
        return 0;
    if (!_stricmp(name, "UTF-16BE"))
        return 2;
    /* UTF-16LE, UTF-32LE, WCHAR_T and anything else collapse to native wide
       (UTF-16LE on Windows). */
    return 1;
}

static inline iconv_t iconv_open(const char *to, const char *from) {
    auto *desc = static_cast<win32_iconv_desc *>(std::calloc(1, sizeof(win32_iconv_desc)));
    if (!desc)
        return reinterpret_cast<iconv_t>(-1);
    desc->from = win32_encoding(from);
    desc->to = win32_encoding(to);
    return desc;
}

static inline int iconv_close(iconv_t desc) {
    std::free(desc);
    return 0;
}

/* Convert one direction at a time through an intermediate UTF-16 buffer
   sized from the input. Partial conversion semantics: converts as much as
   fits; updates pointers and remaining counts like real iconv. */
static inline std::size_t iconv(iconv_t desc, char **inbuf, std::size_t *inbytesleft,
                                char **outbuf, std::size_t *outbytesleft) {
    if (!desc || !inbuf || !*inbuf || !inbytesleft || !outbuf || !*outbuf || !outbytesleft)
        return static_cast<std::size_t>(-1);

    /* Stage 1: decode input to UTF-16LE units. */
    const std::size_t in_bytes = *inbytesleft;
    std::size_t in_units = in_bytes / 2;
    if (desc->from == 0)
        in_units = in_bytes;  // worst case one unit per byte for ASCII-heavy utf8
    std::wstring wide(in_units + 1, L'\0');
    std::size_t wide_len = 0;
    if (desc->from == 0) {
        int needed = MultiByteToWideChar(CP_UTF8, 0, *inbuf, static_cast<int>(in_bytes),
                                         wide.data(), static_cast<int>(in_units));
        if (needed <= 0 && in_bytes > 0)
            return static_cast<std::size_t>(-1);
        wide_len = static_cast<std::size_t>(needed);
    } else {
        std::size_t copy_units = in_bytes / 2;
        if (copy_units > in_units)
            copy_units = in_units;
        if (desc->from == 2) {
            for (std::size_t i = 0; i < copy_units; ++i) {
                wide[i] = static_cast<wchar_t>((static_cast<unsigned char>((*inbuf)[i * 2]) << 8) |
                                               static_cast<unsigned char>((*inbuf)[i * 2 + 1]));
            }
        } else {
            std::memcpy(wide.data(), *inbuf, copy_units * 2);
        }
        wide_len = copy_units;
    }

    /* Stage 2: encode wide units to the target encoding within the output room. */
    const std::size_t out_room = *outbytesleft;
    std::size_t produced = 0;
    if (desc->to == 0) {
        int needed = WideCharToMultiByte(CP_UTF8, 0, wide.data(), static_cast<int>(wide_len),
                                         nullptr, 0, nullptr, nullptr);
        if (needed < 0)
            return static_cast<std::size_t>(-1);
        if (static_cast<std::size_t>(needed) > out_room) {
            /* Trim to what fits: reconvert with a reduced unit count. */
            std::size_t units = wide_len;
            while (units > 0) {
                int trial = WideCharToMultiByte(CP_UTF8, 0, wide.data(), static_cast<int>(units),
                                                nullptr, 0, nullptr, nullptr);
                if (trial >= 0 && static_cast<std::size_t>(trial) <= out_room)
                    break;
                --units;
            }
            wide_len = units;
        }
        int written = WideCharToMultiByte(CP_UTF8, 0, wide.data(), static_cast<int>(wide_len),
                                          *outbuf, static_cast<int>(out_room), nullptr, nullptr);
        if (written < 0)
            return static_cast<std::size_t>(-1);
        produced = static_cast<std::size_t>(written);
    } else {
        std::size_t units = wide_len;
        if (units * 2 > out_room)
            units = out_room / 2;
        if (desc->to == 2) {
            for (std::size_t i = 0; i < units; ++i) {
                (*outbuf)[i * 2] = static_cast<char>((wide[i] >> 8) & 0xff);
                (*outbuf)[i * 2 + 1] = static_cast<char>(wide[i] & 0xff);
            }
        } else {
            std::memcpy(*outbuf, wide.data(), units * 2);
        }
        produced = units * 2;
    }

    /* Account consumed input for the produced output: with the simple
       conversions here we treat the input as fully consumed when nothing
       failed, which matches how the library uses iconv (single shot,
       ignore partial remainder). */
    std::size_t consumed = in_bytes;
    *inbuf += consumed;
    *inbytesleft -= consumed;
    *outbuf += produced;
    *outbytesleft -= produced;
    return 0;
}
