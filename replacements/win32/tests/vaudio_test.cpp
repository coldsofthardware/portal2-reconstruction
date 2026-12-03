#include "platform.hpp"

#include <array>
#include <cassert>
#include <cstdint>
#include <cstring>
#include <iomanip>
#include <iostream>
#include <sstream>
#include <string>
#include <string_view>
#include <type_traits>

namespace {

#if defined(_WIN32)
constexpr unsigned destructor_slots = 1;
#else
constexpr unsigned destructor_slots = 2;
#endif

struct Codec {
    void *object;
    void *const *methods;

    explicit Codec(void *address) : object(address) {
        assert(address);
        std::memcpy(&methods, address, sizeof(methods));
    }

    ~Codec() { slot<void (*)(void *)>(1 + destructor_slots)(object); }

    template <typename Function>
    platform::Member<Function> slot(unsigned index) const {
        return reinterpret_cast<platform::Member<Function>>(methods[index]);
    }

    bool init(int quality) { return slot<bool (*)(void *, int)>(0 + destructor_slots)(object, quality); }

    int compress(const std::int16_t *pcm, int samples, char *out, int bytes, bool last) {
        return slot<int (*)(void *, const char *, int, char *, int, bool)>(2 + destructor_slots)(
            object, reinterpret_cast<const char *>(pcm), samples, out, bytes, last);
    }

    int decompress(const char *in, int bytes, std::int16_t *out, int capacity) {
        return slot<int (*)(void *, const char *, int, char *, int)>(3 + destructor_slots)(
            object, in, bytes, reinterpret_cast<char *>(out), capacity);
    }

    bool reset() { return slot<bool (*)(void *)>(4 + destructor_slots)(object); }
};

template <typename Unit>
std::string hex(const Unit *data, int count) {
    std::ostringstream output;
    for (int i = 0; i < count; ++i) {
        using Unsigned = std::make_unsigned_t<Unit>;
        output << std::hex << std::setw(2 * sizeof(Unit)) << std::setfill('0')
               << static_cast<unsigned>(static_cast<Unsigned>(data[i]));
    }
    return output.str();
}

constexpr std::string_view golden_frame =
    "29c8cf9af600007fffffffffff89fc3fffffffffffdfbef98e3a69fe9fe0daa0ced7fd6d0ab0";
constexpr std::string_view golden_decoded =
    "fffdfffcfffe00000000fffdfffcfffdfffffffffffdfffcfffeffff0000fffdfffcfffe00000000fffdfffcfffe00000000fffefffdffff00000000fffefffd";

}  // namespace

int main(int argc, char **argv) {
    assert(argc == 2 || (argc == 3 && (std::string_view(argv[2]) == "--abi-only" ||
                                        std::string_view(argv[2]) == "--decode-golden")));
    const bool verify_encode = argc == 2;
    const bool verify_decode = argc == 2 || std::string_view(argv[2]) == "--decode-golden";
    void *module = harness::load(argv[1]);
    if (!module) {
        std::cerr << harness::error() << '\n';
        return 1;
    }
    auto create = reinterpret_cast<void *(*)(const char *, int *)>(harness::symbol(module, "CreateInterface"));
    assert(create);
    int result = -1;
    assert(!create("vaudio_speex_999", &result) && result == 1);
    assert(!create(nullptr, &result) && result == 1);
    bool bit_exact = true;
    {
        Codec first(create("vaudio_speex", &result));
        assert(result == 0);
        Codec second(create("vaudio_speex", nullptr));
        assert(first.object != second.object);
        void *inner;
        std::memcpy(&inner, static_cast<const char *>(first.object) + 2056, sizeof(inner));
        assert(inner);
        void *const *inner_table;
        std::memcpy(&inner_table, inner, sizeof(inner_table));
        for (unsigned index = 0; index < destructor_slots + 5; ++index)
            assert(inner_table[index]);
        int raw = 0, encoded = 0;
        auto init_inner = reinterpret_cast<platform::Member<bool (*)(void *, int, int *, int *)>>(inner_table[destructor_slots]);
        assert(init_inner(inner, 5, &raw, &encoded) && raw == 320 && encoded == 38);
        std::array<std::int16_t, 320> pcm{};
        std::array<std::int16_t, 320> decoded{};
        std::array<char, 128> compressed{};
        const int sizes[] = {6, 6, 15, 20, 28, 38};
        for (int quality = -2; quality <= 10; ++quality) {
            assert(first.init(quality));
            for (unsigned i = 0; i < pcm.size(); ++i)
                pcm[i] = static_cast<std::int16_t>(i * 97 - 8000);
            int expected = quality >= 0 && quality <= 5 ? sizes[quality] : sizes[0];
            assert(first.compress(pcm.data(), 160, compressed.data(), compressed.size(), false) == expected);
            assert(first.compress(pcm.data(), 320, compressed.data(), compressed.size(), false) == 2 * expected);
            assert(first.decompress(compressed.data(), 2 * expected, decoded.data(), sizeof(decoded)) == 320);
            assert(first.decompress(compressed.data(), expected, decoded.data(), 100) == 0);
            assert(first.decompress(compressed.data(), expected + 1, decoded.data(), sizeof(decoded)) == 160);
            assert(first.compress(pcm.data(), 80, compressed.data(), compressed.size(), false) == 0);
            assert(first.reset());
            assert(first.compress(pcm.data() + 80, 80, compressed.data(), compressed.size(), false) == expected);
        }
        assert(first.init(5) && second.init(5));
        assert(first.compress(pcm.data(), 80, compressed.data(), 8, true) == 0);
        auto padded = compressed;
        assert(first.compress(nullptr, 0, padded.data(), padded.size(), true) == 38);
        assert(second.compress(pcm.data(), 80, compressed.data(), compressed.size(), true) == 38);
        assert(compressed == padded);
        assert(second.init(5));
        assert(second.compress(pcm.data(), 160, compressed.data(), compressed.size(), true) == 38);
        const auto output = hex(compressed.data(), 38);
        if (verify_encode && output != golden_frame) {
            std::cerr << "Retail encode bytes differ from system libspeex output\n"
                      << "Expected " << golden_frame << "\nProduced " << output << '\n';
            bit_exact = false;
        }
        std::array<char, 38> retail{};
        for (unsigned i = 0; i < retail.size(); ++i)
            retail[i] = static_cast<char>(std::stoul(std::string(golden_frame.substr(2 * i, 2)), nullptr, 16));
        assert(second.decompress(retail.data(), retail.size(), decoded.data(), sizeof(decoded)) == 160);
        const auto samples = hex(decoded.data(), 32);
        if (verify_decode && samples != golden_decoded) {
            std::cerr << "Retail decoded PCM differs from system libspeex output\n"
                      << "Expected " << golden_decoded << "\nProduced " << samples << '\n';
            bit_exact = false;
        }
        assert(second.reset());
    }
    assert(harness::unload(module));
    std::cout << "PASS voice factory, frame sizes, queueing, partial frames, truncation and reset\n";
    if (verify_decode && bit_exact)
        std::cout << "PASS retail Speex decoded samples\n";
    return bit_exact ? 0 : 1;
}
