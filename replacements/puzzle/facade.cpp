#ifdef _WIN32
#include "vcall.hpp"
#endif
#include "p2c.hpp"

#include <algorithm>
#include <array>
#include <cstddef>
#include <cstring>
#include <ctime>

namespace {

struct StringField {
    const char *data;
    std::int32_t capacity;
    std::int32_t grow;
    std::int32_t size;
};

struct alignas(8) PuzzleInfo {
    StringField title;
    StringField description;
    StringField puzzle_file;
    StringField map_file;
    StringField screenshot_file;
    StringField directory;
    std::uint64_t created;
    std::uint64_t modified;
    std::uint64_t file_id;
    bool coop;
};

static_assert(sizeof(void *) == 4 && sizeof(bool) == 1);
static_assert(sizeof(StringField) == 16 && offsetof(StringField, size) == 12);
static_assert(sizeof(PuzzleInfo) == 128 && offsetof(PuzzleInfo, directory) == 80);
static_assert(offsetof(PuzzleInfo, created) == 96 && offsetof(PuzzleInfo, coop) == 120);

template <typename Method>
auto slot(void *object, unsigned index) {
    void *const *table;
    std::memcpy(&table, object, sizeof(table));
    #ifdef _WIN32
    return vcall::Invoker<Method>{table[index]};
#else
    return reinterpret_cast<Method>(table[index]);
#endif
}

std::string copy_string(const StringField &field) {
    if (!field.data || field.size <= 0)
        return {};
    return std::string(field.data, strnlen(field.data, field.size));
}

StringField view(const std::string &value) {
    const int size = static_cast<int>(value.size() + 1);
    return {value.c_str(), size, -1, size};
}

}  // namespace

// The order in this declaration is the 54-slot Linux IPuzzleMaker address point.
class __attribute__((visibility("default"))) IPuzzleMaker {
public:
    IPuzzleMaker() { refresh(); }

    virtual void Connect(void *, void *engine, void *, void *, void *, void *, void *, void *,
                         void *, void *, void *, void *, void *, void *) { engine_ = engine; }  // 0
    virtual void ApplySchemeSettings(void *) {}                                                // 1
    virtual void Show(bool show);                                                              // 2
    virtual bool IsVisible() { return showing_; }                                             // 3
    virtual bool FrameUpdate(bool) { return showing_; }                                        // 4
    virtual void RenderPuzzleMaker(void *, void *, void *, void *) {}                           // 5
    virtual void RenderPuzzleMakerGlow() {}                                                    // 6
    virtual void RenderPuzzleMakerUI(int, int) {}                                              // 7
    virtual bool ShouldRenderWorld() { return !showing_; }                                     // 8
    virtual void UpdateSnapshot(void *) {}                                                     // 9
    virtual bool GetDepthShadowState(void *) { return false; }                                 // 10
    virtual void OnKeyCodeTyped(int) {}                                                        // 11
    virtual void OnKeyCodeReleased(int) {}                                                     // 12
    virtual void OnMousePressed(int) {}                                                        // 13
    virtual void OnMouseReleased(int) {}                                                       // 14
    virtual void OnMouseDoublePressed(int) {}                                                  // 15
    virtual void OnMouseWheeled(int) {}                                                        // 16
    virtual void OnCursorMoved(int, int) {}                                                    // 17
    virtual void NewPuzzle(bool) { reset(); }                                                  // 18
    virtual void LoadPuzzle(const char *file);                                                // 19
    virtual void SavePuzzle(bool autosave);                                                   // 20
    virtual void CompilePuzzle() {}                                                           // 21
    virtual void CancelCompile() {}                                                           // 22
    virtual bool IsCompiling() { return false; }                                               // 23
    virtual void SetActive(bool active);                                                       // 24
    virtual bool GetActive() const { return active_; }                                         // 25
    virtual bool HasUnsavedChanges() { return dirty_; }                                        // 26
    virtual bool HasUncompiledChanges() { return chamber_ && chamber_->preview_dirty; }       // 27
    virtual bool HasErrors() { return true; }                                                  // 28
    virtual bool IsOverLimits() { return false; }                                              // 29
    virtual bool IsSaving() { return false; }                                                 // 30
    virtual void TakeScreenshotAsync(void (*)(const char *), bool, bool) {}                     // 31
    virtual const PuzzleInfo &GetPuzzleInfo() const { return info_; }                           // 32
    virtual void SetPuzzleInfo(const PuzzleInfo &info);                                        // 33
    virtual bool CanShowInGameMenu() { return !showing_ || active_; }                            // 34
    virtual void RestartSounds();                                                             // 35
    virtual void StopSounds();                                                                // 36
    virtual float GetCurrentCompileProgress(int *, void *, int *step) {                        // 37
        if (step)
            *step = 0;
        return 0.0f;
    }
    virtual void GetTagsForCurrentPuzzle(void *) {}                                            // 38
    virtual bool RequestQuitGame(int);                                                         // 39
    virtual bool CanQuitGame();                                                                // 40
    virtual void QuitGame();                                                                   // 41
    virtual void PostInit(void *frame) { frame_ = frame; }                                     // 42
    virtual void LevelInitPreEntity() { in_level_ = false; }                                   // 43
    virtual void LevelInitPostEntity();                                                        // 44
    virtual void LevelShutdownPostEntity() { in_level_ = false; }                              // 45
    virtual void Shutdown();                                                                  // 46
    virtual void LoadPuzzle_Dev(const char *) {}                                              // 47
    virtual void SavePuzzle_Dev(const char *file);                                             // 48
    virtual void ExportPuzzle_Dev(const char *) {}                                            // 49
    virtual void PublishPuzzle_Dev() {}                                                       // 50
    virtual void AutoSave_Dev() { SavePuzzle(true); }                                          // 51
    virtual void UpdateSaveFileVersion(void *, const char *) {}                                // 52
    virtual bool IsInCoopSession();                                                            // 53

private:
    void reset();
    void refresh();
    void emit(const char *event);
    void command(unsigned index, const char *name);
    void save(const std::filesystem::path &file, bool autosave);

    std::optional<puzzle::Chamber> chamber_;
    std::array<std::string, 6> strings_;
    PuzzleInfo info_{};
    void *engine_ = nullptr;
    void *frame_ = nullptr;
    bool showing_ = false;
    bool active_ = false;
    bool in_level_ = false;
    bool quitting_ = false;
    bool dirty_ = false;
};

void IPuzzleMaker::emit(const char *event) {
    if (frame_) {
        if (auto method = slot<void (*)(void *, const char *)>(frame_, 281))
            method(frame_, event);
    }
}

void IPuzzleMaker::command(unsigned index, const char *name) {
    if (engine_) {
        if (auto method = slot<void (*)(void *, const char *)>(engine_, index))
            method(engine_, name);
    }
}

void IPuzzleMaker::refresh() {
    info_.title = view(strings_[0]);
    info_.description = view(strings_[1]);
    info_.puzzle_file = view(strings_[2]);
    info_.map_file = view(strings_[3]);
    info_.screenshot_file = view(strings_[4]);
    info_.directory = view(strings_[5]);
}

void IPuzzleMaker::reset() {
    chamber_.reset();
    strings_.fill("");
    info_ = {};
    info_.created = std::time(nullptr);
    dirty_ = false;
    refresh();
}

void IPuzzleMaker::Show(bool show) {
    showing_ = show;
    if (!show) {
        StopSounds();
    } else if (in_level_) {
        RestartSounds();
    }
}

void IPuzzleMaker::LoadPuzzle(const char *file) {
    reset();
    if (!file || !*file)
        return;
    strings_[2] = file;
    const std::filesystem::path path(file);
    strings_[5] = path.parent_path().string();
    puzzle::Chamber header;
    chamber_ = puzzle::load(path, &header);
    strings_[0] = std::move(header.title);
    strings_[1] = std::move(header.description);
    if (header.created)
        info_.created = header.created;
    info_.modified = header.modified;
    info_.file_id = header.file_id;
    info_.coop = header.coop;
    refresh();
}

void IPuzzleMaker::save(const std::filesystem::path &file, bool autosave) {
    if (!chamber_ || file.empty() || strings_[5].empty() || (!autosave && strings_[0].empty()))
        return;
    auto pending = *chamber_;
    pending.title = strings_[0];
    pending.description = strings_[1];
    pending.created = info_.created;
    pending.modified = std::time(nullptr);
    pending.file_id = info_.file_id;
    pending.coop = info_.coop;
    if (puzzle::save(file, pending)) {
        info_.modified = pending.modified;
        chamber_ = std::move(pending);
        dirty_ = false;
    }
}

void IPuzzleMaker::SavePuzzle(bool autosave) {
    const auto path = autosave ? std::filesystem::path(strings_[5]) / "autosave.p2c" :
                                 std::filesystem::path(strings_[2]);
    save(path, autosave);
}

void IPuzzleMaker::SavePuzzle_Dev(const char *file) {
    if (file)
        save(file, false);
}

void IPuzzleMaker::SetActive(bool active) {
    if (active_ == active)
        return;
    active_ = active;
    command(104, active ? "cl_puzzlemaker_activate" : "cl_puzzlemaker_deactivate");
}

void IPuzzleMaker::SetPuzzleInfo(const PuzzleInfo &info) {
    std::array fields{copy_string(info.title), copy_string(info.description), copy_string(info.puzzle_file),
                      copy_string(info.map_file), copy_string(info.screenshot_file), copy_string(info.directory)};
    info_.created = info.created;
    info_.modified = info.modified;
    info_.file_id = static_cast<std::uint32_t>(info.file_id);
    info_.coop = info.coop;
    strings_ = std::move(fields);
    dirty_ = chamber_.has_value();
    refresh();
}

void IPuzzleMaker::RestartSounds() {
    if (active_ && showing_ && in_level_)
        emit("P2Editor.OnEditorStartup");
}

void IPuzzleMaker::StopSounds() { emit("P2Editor.OnEditorExit"); }

bool IPuzzleMaker::CanQuitGame() {
    if (quitting_ || !active_)
        return true;
    if (!engine_)
        return false;
    const auto connected = slot<bool (*)(void *)>(engine_, 25);
    return connected && !connected(engine_);
}

bool IPuzzleMaker::RequestQuitGame(int) {
    if (CanQuitGame())
        return true;
    if (HasUnsavedChanges())
        return false;
    SetActive(false);
    return true;
}

void IPuzzleMaker::QuitGame() {
    SetActive(false);
    quitting_ = true;
    command(108, "quit");
}

void IPuzzleMaker::LevelInitPostEntity() {
    in_level_ = true;
    if (showing_)
        RestartSounds();
}

void IPuzzleMaker::Shutdown() {
    reset();
    showing_ = active_ = in_level_ = quitting_ = false;
    engine_ = frame_ = nullptr;
}

bool IPuzzleMaker::IsInCoopSession() {
    if (!engine_)
        return false;
    const auto max_clients = slot<int (*)(void *)>(engine_, 20);
    return max_clients && max_clients(engine_) > 1;
}

namespace {

IPuzzleMaker puzzle_maker;

}  // namespace

extern "C" {

__attribute__((visibility("protected"))) IPuzzleMaker *g_pPuzzleMaker = &puzzle_maker;

__attribute__((visibility("default"))) void *CreateInterface(const char *, int *result) {
    // The archive does not identify a verified registration name for this object.
    if (result)
        *result = 1;
    return nullptr;
}

}  // extern "C"
