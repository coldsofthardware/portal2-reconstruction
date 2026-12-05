
#include "vtables.hpp"

#include <cstdio>
#include <cstdlib>

namespace steam {

int Coordinator001::SendMessage(std::uint32_t type, const void *data, std::uint32_t size) {
    if (std::getenv("STEAM_FAKE_TRACE")) {
        std::fprintf(stderr, "[gc] SendMessage type=%u (0x%x) size=%u", type, type, size);
        if (data && size) {
            const auto *bytes = static_cast<const unsigned char *>(data);
            std::fprintf(stderr, " data=");
            for (std::uint32_t i = 0; i < size && i < 32; ++i)
                std::fprintf(stderr, "%02x", bytes[i]);
        }
        std::fputc('\n', stderr);
    }
    return 1;
}

bool Coordinator001::IsMessageAvailable(std::uint32_t *size) {
    if (size)
        *size = 0;
    return false;
}

int Coordinator001::RetrieveMessage(std::uint32_t *, void *, std::uint32_t, std::uint32_t *) {
    return 1;
}

}  // namespace steam
