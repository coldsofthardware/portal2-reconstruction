#include <speex/speex.h>

#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>
#include <cstring>
#include <new>

namespace {

constexpr int frame_samples = 160;
constexpr int sample_bytes = sizeof(std::int16_t);
constexpr int frame_bytes = frame_samples * sample_bytes;
constexpr int rate_hz = 8000;
constexpr std::array encoded_lengths{6, 6, 15, 15, 20, 20, 28, 28, 38, 38, 38};

class FrameCodec {
public:
    virtual ~FrameCodec() { close(); }

    virtual bool Init(int quality, int *raw_length, int *encoded_length) {
        close();
        speex_bits_init(&bits_);
        encoder_ = speex_encoder_init(&speex_nb_mode);
        decoder_ = speex_decoder_init(&speex_nb_mode);
        if (!encoder_ || !decoder_) {
            close();
            return false;
        }
        quality_ = quality >= 2 && quality <= 5 ? (quality - 1) * 2 : 0;
        int rate = rate_hz;
        int enhancement = 1;
        speex_encoder_ctl(encoder_, SPEEX_SET_QUALITY, &quality_);
        speex_decoder_ctl(decoder_, SPEEX_SET_ENH, &enhancement);
        speex_encoder_ctl(encoder_, SPEEX_SET_SAMPLING_RATE, &rate);
        speex_decoder_ctl(decoder_, SPEEX_SET_SAMPLING_RATE, &rate);
        *raw_length = frame_bytes;
        *encoded_length = encoded_lengths[quality_];
        return true;
    }

    virtual void Release() { delete this; }

    virtual int Encode(const std::int16_t *pcm, char *encoded) {
        std::array<float, frame_samples> samples;
        std::copy_n(pcm, frame_samples, samples.begin());
        speex_bits_reset(&bits_);
        speex_encode(encoder_, samples.data(), &bits_);
        return speex_bits_write(&bits_, encoded, encoded_lengths[quality_]);
    }

    virtual int Decode(const char *encoded, char *pcm) {
        std::array<float, frame_samples> decoded{};
        speex_bits_read_from(&bits_, const_cast<char*>(encoded), encoded_lengths[quality_]);
        speex_decode(decoder_, &bits_, decoded.data());
        std::array<std::int16_t, frame_samples> samples;
        std::transform(decoded.begin(), decoded.end(), samples.begin(), [](float sample) {
            return std::isfinite(sample) ?
                static_cast<std::int16_t>(std::clamp(sample, -32768.0f, 32767.0f)) : 0;
        });
        std::memcpy(pcm, samples.data(), frame_bytes);
        return frame_samples;
    }

    virtual bool Reset() {
        if (!encoder_ || !decoder_)
            return false;
        speex_encoder_ctl(encoder_, SPEEX_RESET_STATE, nullptr);
        speex_decoder_ctl(decoder_, SPEEX_RESET_STATE, nullptr);
        return true;
    }

private:
    void close() {
        speex_bits_destroy(&bits_);
        bits_ = {};
        if (encoder_)
            speex_encoder_destroy(encoder_);
        if (decoder_)
            speex_decoder_destroy(decoder_);
        encoder_ = decoder_ = nullptr;
    }

    int quality_ = 0;
    void *encoder_ = nullptr;
    void *decoder_ = nullptr;
    SpeexBits bits_{};
};

class QueuedCodec {
public:
    explicit QueuedCodec(FrameCodec *frame) : frame_(frame) {}

    virtual ~QueuedCodec() {
        if (frame_)
            frame_->Release();
    }

    virtual bool Init(int quality) {
        if (!frame_ || !frame_->Init(quality, &raw_bytes_, &encoded_bytes_)) {
            if (frame_)
                frame_->Release();
            frame_ = nullptr;
            return false;
        }
        raw_samples_ = raw_bytes_ / sample_bytes;
        return true;
    }

    virtual void Release() { delete this; }

    virtual int Compress(const char *pcm, int samples, char *encoded, int capacity, bool final) {
        if (!frame_ || !encoded_bytes_ || samples < 0 || capacity < 0 ||
            (!pcm && samples) || (!encoded && capacity))
            return 0;

        int written = 0;
        while (samples >= raw_samples_ - pending_count_ && capacity - written >= encoded_bytes_) {
            const int needed = raw_samples_ - pending_count_;
            if (needed) {
                std::memcpy(pending_.data() + pending_count_, pcm, needed * sample_bytes);
                pcm += needed * sample_bytes;
                samples -= needed;
            }
            pending_count_ = 0;
            frame_->Encode(pending_.data(), encoded + written);
            written += encoded_bytes_;
        }

        // With no room for another frame, retail retains only the surviving input tail.
        const int retained = std::min(samples, raw_samples_ - pending_count_);
        if (retained) {
            std::memcpy(pending_.data() + pending_count_, pcm + (samples - retained) * sample_bytes,
                        retained * sample_bytes);
            pending_count_ += retained;
        }

        if (final && pending_count_ && capacity - written >= encoded_bytes_) {
            std::fill(pending_.begin() + pending_count_, pending_.begin() + raw_samples_, 0);
            frame_->Encode(pending_.data(), encoded + written);
            pending_count_ = 0;
            written += encoded_bytes_;
        }
        return written;
    }

    virtual int Decompress(const char *encoded, int bytes, char *pcm, int capacity) {
        if (!frame_ || !encoded_bytes_ || !encoded || !pcm || bytes < 0 || capacity < 0)
            return 0;
        const int frames = std::min(bytes / encoded_bytes_, capacity / raw_bytes_);
        for (int index = 0; index < frames; ++index)
            frame_->Decode(encoded + index * encoded_bytes_, pcm + index * raw_bytes_);
        return frames * raw_samples_;
    }

    virtual bool ResetState() { return frame_ && frame_->Reset(); }

private:
    std::array<std::int16_t, 1024> pending_{};
    int pending_count_ = 0;
    FrameCodec *frame_;
    int raw_bytes_ = 0;
    int raw_samples_ = 0;
    int encoded_bytes_ = 0;
};

static_assert(sizeof(void *) == 4 && sizeof(bool) == 1);
static_assert(sizeof(FrameCodec) == 52 && sizeof(QueuedCodec) == 2072);

void *create_codec() {
    auto *frame = new (std::nothrow) FrameCodec;
    if (!frame)
        return nullptr;
    auto *codec = new (std::nothrow) QueuedCodec(frame);
    if (!codec)
        frame->Release();
    return codec;
}

struct Registration {
    void *(*create)();
    const char *name;
    Registration *next;
};

Registration codec_registration{create_codec, "vaudio_speex", nullptr};

}  // namespace

extern "C" {

__attribute__((visibility("protected"))) Registration *s_pInterfaceRegs = &codec_registration;

__attribute__((visibility("default"))) void *CreateInterface(const char *name, int *result) {
    if (name) {
        for (Registration *entry = s_pInterfaceRegs; entry; entry = entry->next) {
            if (std::strcmp(name, entry->name) == 0) {
                void *object = entry->create();
                if (result)
                    *result = object ? 0 : 1;
                return object;
            }
        }
    }
    if (result)
        *result = 1;
    return nullptr;
}

}  // extern "C"
