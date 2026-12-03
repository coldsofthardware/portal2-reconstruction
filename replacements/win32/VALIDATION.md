# Linux i386 replacement validation

This is the historical Linux baseline record from the handoff. The Win32 build and validation procedure is in [WINDOWS-BUILD.md](WINDOWS-BUILD.md).

Build with a C++20 compiler that supports Linux i386, 32-bit C and C++ development libraries, and the i386 Speex development package.

```sh
make all
make check
make check-audio-golden
```

`make check` runs direct ABI and persistence harnesses. `make check-audio-golden` separately enforces retail compressed-frame and decoded-sample bytes. Set `RUN` to an i386 emulator command when the host cannot execute i386 ELF binaries directly. The delivered builds use GCC 12 and were exercised under QEMU i386 with Debian 12 runtime libraries. Their highest imported versions are GLIBC_2.34 and GLIBCXX_3.4.29. [Build and harness log](build/linux-i386/check.log) · [ELF, dependency and hash log](build/linux-i386/binaries.log)

Pass means the stated case passed on these builds. Game execution, real Steam services and native Windows testing remain unverified.

## Steam API

The default mode returns offline failures. `STEAM_FAKE_INTERFACES=1` enables the local interface objects and file-backed Cloud/Workshop backend. `STEAM_FAKE_LOGGED_ON=1` enables the synthetic local logged-on state within that mode. Cloud and Workshop paths are relative to the process working directory. [ABI harness](tests/steam_test.cpp)

| Acceptance case | Result | Evidence |
|---|---|---|
| Linux ABI and bounded flat exports | Pass | ELF32 and Intel 80386 headers. Dynamic symbols match all 31 exports of the documented prototype, including the game server data export. The full 1,149-entry retail surface remains open. |
| Offline client initialization and lifecycle | Pass for return values | Init, InitSafe and IsSteamRunning return false. Client and interface factories return null. User and pipe handles are zero. Retail diagnostic logging and external Steam launch remain open. |
| Offline game server | Pass for return values | Init and InitSafe refuse the traced listen-server arguments. User, pipe and IPC count remain zero. Actual game-server registration remains open. |
| Restart with a missing, empty, nonnumeric or numeric AppID file | Pass | Both 215 and 620 were exercised across the seven recorded cases. The harness also covers an AppID mismatch, a numeric prefix, whitespace, a nonzero `SteamAppId`, a zero-valued prefix and a zero queried AppID. |
| Embedded context | Pass for recovered retail layout | The harness checks the 12-byte record, creator argument, returned field address, cached same-generation result and refresh after shutdown. |
| Version and handle dispatch | Pass for exercised versions and slots | Separate client, user, friends, utils and apps generations, stable factory cache keys, exact version strings, rejection of unsupported versions and use of the local handle. |
| Exact interface coverage | Partial | Typed vtables cover the implemented versions. The harness calls consumed slots and checks the hidden i386 `CSteamID` return with an independent declaration. Exhaustive slot-by-slot runtime parity, several unpublished slots and the other versioned interfaces remain open. |
| User, utils, apps and friends | Partial | Local user handle and ID, logged-on switch, universe, AppID, and nonnull empty persona strings. Authentication, subscriptions and online friends behavior remain open. |
| Coordinator, stats, matchmaking and networking | Fail-closed shells | The factory returns typed interfaces for the documented subset. Remote sessions, stats persistence and achievements, leaderboards, lobbies and network transport remain open. |
| Callback matching and reentrancy | Pass | Multiple objects receive the same callback ID. Duplicate registration, unregistering and registering during dispatch, ID filtering, and repeated pumping are exercised with a byte comparison. |
| Asynchronous call results | Pass for exercised API | The three-slot test object receives slot 1 with I/O-failure bool and 64-bit handle. Cancelled and nonmatching registrations stay silent. Successful results are one-shot. |
| Queue capacity and shutdown | Pass | The harness fills all 128 entries, observes refusal when full, and verifies clearing of stale registrations and pending events. SDK callback flag mutation and slot 2 size enforcement remain open. |
| Cloud file persistence | Pass | Binary payloads, zero-length files, lowercased file names, bounded reads and readback after shutdown. Invalid lengths, path escapes and symbolic-link entries are refused in the tested cases. |
| Cloud sync callbacks | Pass | Broadcasts 1305, 1301 and 1302 are compared byte-for-byte. Reset returns true. Remote quotas, account settings and platform synchronization remain open. |
| Workshop publish and enumerate | Pass | Byte-for-byte 1309 response. Cloud-first input resolution, raw-path fallback, primary and preview bytes on disk, persisted metadata, monotonic IDs and 50-item paging. |
| Workshop update and details | Pass for exercised fields | All update setters and update commit, rollback on missing replacement file, 32-slot exhaustion and recycled handles. Full 9,748-byte detail payload comparison. |
| Workshop subscriptions and actions | Pass | Subscribe, missing-item result code, list, unsubscribe, played and completed records, and readback across shutdown. |
| Workshop download and cache | Pass | Result fields, cache bytes, cached content read, close at EOF and missing-file details. |
| Workshop delete and later operations | Partial | Delete emits the specified result and retains the files, matching the prototype divergence. Progress broadcasts, remote UGC access and full details semantics remain open. |
| In-game integration | Unverified | The archive records prior prototype boot runs. This workspace has harnesses and captures. |

The retail `SteamInternal_ContextInit` body at `0x1b370` reads the generation at byte 4, passes the field at byte 8 to the creator, and returns that field's address. The archive's prototype note puts the interface pointer at byte 4. The replacement follows the retail body and initializes its process generation so a fresh zeroed record is initialized on first use. For restart detection, the retail body at `0x189f0` checks a nonzero signed decimal value. The seven recorded file cases agree with that check. The prototype note's broader numeric-prefix rule differs for a zero-valued prefix.

The Workshop store uses `consumer`, `updated` and `change_description` keys when those extra metadata values need to persist. The detail payload uses an invalid UGC handle for preview data access because preview retrieval has no verified handle mapping. These choices are harness-proven for this store. Existing store interoperability and policy for embedded newlines in metadata remain open.

## Linux localization

| Acceptance case | Result | Evidence |
|---|---|---|
| Factory name, errors and singleton | Pass | `Localize_001` identity and invalid-name result. |
| Vtable and implementation-specific exports | Partial | All 42 slots are declared, including two destructor entries and trailing conversion/add operations. The harness calls the documented lookup, formatting, file and conversion slots. Runtime-library RTTI exports and all lifecycle side effects remain open. |
| Names, indices, duplicates and iteration | Pass | First index zero, name-sorted iteration, case-insensitive lookup, hash prefix behavior and duplicate replacement. The retail comparator calls `strcasecmp`; the archive's initial case-sensitive prose differs. |
| Missing token | Pass | Null `Find`, exact wide `FindSafe` fallback and diagnostic. |
| Change callback behavior | Pass | Duplicate install, no notification for a new token, update with same value, set-value and remove. |
| UTF-8 and UTF-32 | Pass for exercised cases | ASCII, Latin-1, Euro, CJK and supplementary-plane character, truncation, null input and zero Linux conversion returns. |
| UTF-8 hit/miss buffers | Pass | Original pointer returned on miss and fixed buffer reused on hits. |
| Substitution | Pass for exercised cases | Positional, named, missing values, null variables, truncation, literal percent and one-digit position parsing. The KeyValues stub and command-line stub use the recovered host slots. |
| Language fallback | Partial | English first, command-line language override and cross-file replacement pass. Steam and registry language discovery and full path-search parity remain open. |
| Conditionals | Partial | Harness covers Linux, POSIX, WIN32, WINDOWS, negation, conjunction, disjunction, single pipe, parentheses and the documented whitespace examples. Host-added expression symbols remain open. |
| All languages and text widths | Pass for exercised cases | Host filesystem enumeration and width query keep the widest of two competing values. |
| UTF-16LE files, save and reload | Pass for exercised cases | Host filesystem slots, duplicate winner and source filename, byte-exact UTF-16LE save with CRLF and tabs, reload replacement and removal. |
| Invalid and incomplete files | Pass for exercised cases | BOM refusal with tracked filenames, wrong-endian refusal, prefix garbage and unterminated quoted value. |
| Asian frequency sequence | Pass for exercised case | Host GAME path, big-endian BOM and cached return. |
| In-game integration | Unverified | Real engine filesystem, UI, and engine lifecycle coverage remain open. |

[Localization ABI harness](tests/localize_test.cpp)

## Linux Speex voice

| Acceptance case | Result | Evidence |
|---|---|---|
| Factory and lifetime | Pass | Exact name and result codes, independent allocations, release, and both engine-facing and inner vtable entries. |
| Frame ABI and quality | Pass | 2,072-byte outer and 52-byte inner object assertions. 160 samples per frame. All qualities from −2 through 10 were checked for the expected frame length. |
| Partial inputs | Pass | Split 80+80 input, padded final frame, retry once output room becomes available and pending samples retained across codec reset. |
| Output capacity and malformed tail | Pass | Too-small compressed and PCM buffers, trailing partial compressed bytes, consecutive complete frames and decode return units. |
| Retail compressed bytes | Fail | System Speex 1.2.1 and the separately tested Speex 1.0.5 build differ from the recorded 38-byte quality-5 vector. |
| Retail decoded samples | Fail with delivered dependency | Speex 1.2.1 differs on the recorded first 32 samples. A separately tested Speex 1.0.5 build matched those 32 samples. |
| Embedded codec/private symbols | Open | The factory and registry are exported. System Speex supplies codec services. Retail private DSP export parity remains open. |

[Voice ABI harness](tests/vaudio_test.cpp) · [Retail golden mismatch log](build/linux-i386/vaudio-golden.log) · [Speex 1.0.5 comparison](build/linux-i386/vaudio-legacy.log)

## Linux PuzzleMaker

The library is a headless ABI and serialization probe. It exposes `g_pPuzzleMaker`, 54 virtual slots, the interface RTTI and the factory's refusal path. The archive does not supply a verified PuzzleMaker factory registration string. Editor rendering, item simulation, compile orchestration and preview handoff remain open.

| Archive matrix case | Result | Evidence |
|---|---|---|
| Enumerate and load module | Partial | The harness loads the shared library and checks exported pointer, RTTI, 54 slots and unknown factory replies. Factory success name and actual engine lifecycle remain open. |
| Construct the default chamber | Open | Default chamber construction remains open. |
| Load retail `.p2c` | Partial | v14 strict AppID/version gates, header side effects, independent voxel fields and graph data. v9 migration and default-chamber recovery remain open. |
| Save unchanged chamber | Pass for 33 fixtures | Byte identity apart from modified timestamp. Five additional v14 inputs were rewritten by canonicalization. Four fixtures were refused, comprising two v9 files, wrong AppID and unsupported v15. |
| Save gates and metadata | Pass for tested paths | Title gate, autosave omission of an empty title, timestamp update, compile-time and preview flags, escaped metadata, and inert `load_dev`. Engine screenshot and save timing remain open. |
| Items across the catalog | Partial | Serialization recognizes the documented names, preserves supported fields, compacts indexes and filters unknown types and fields. Actual item creation and defaults remain open. |
| Item placement, rotation and deletion | Partial | Data and angle round-trips pass. Live placement, occupancy checks and deletion remain open. |
| Connections | Partial | Repeated records, index rewriting, unknown type handling and the recorded cube/dropper pair removal. Interactive connection editing and antlines remain open. |
| Default-chamber VMF | Open | Geometry and instance export remain open. |
| Every-item VMF | Open | Entity, brush, side and target-name validation remains open. |
| Voxel row encoding | Pass for exercised cases | Literal `f`, inclusive x/y/z ranges, descending y rows, four independent channels and size-change canonicalization. |
| Compile pipeline | Open | Idle progress and stage ABI are callable. Process argv, cancellation, recovery file and state transitions remain open. |
| Preview | Open | BSP publication and in-game preview remain open. |
| UI activation and deactivation | Partial | Mock engine tests cover active/visible transitions and the exercised activation, deactivation and sound commands. Real input capture and UI remain open. |
| Undo | Open | Scene undo/redo remains open. |

[PuzzleMaker ABI harness](tests/puzzle_test.cpp) · [42 archive fixture results](build/linux-i386/puzzle-fixtures.log)

## Windows and cross-component verification

Windows `steam_api.dll`, `localize.dll`, `vaudio_speex.dll` and the additional inventory candidates remain unbuilt. The 40-slot Windows localization layout, Win32 UTF-16 return conventions, Windows voice calling conventions and Windows callback ABI require platform-specific builds and harnesses. End-to-end Portal 2 boot, gameplay, editor, and preview remain unverified for the delivered Linux artifacts.
