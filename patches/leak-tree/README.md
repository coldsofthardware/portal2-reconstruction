# Leak-tree patches

The leak source tree at `/home/ubuntu/repos/portal2_src_extracted` is not a git
repository. These unified diffs capture every local modification against the
pristine 7z contents, so the tree can be reconstructed: extract the archive,
normalize line endings where needed, apply with `patch -p1` inside the matching
game/client/portal2/gameui/portal2 directory.

## vgenericwaitscreen-nullcheck.patch

Reconstruction fix (believed to match retail behavior). On PC the game
deliberately passes NULL settings to GenericWaitScreen for lobby creation
progress ("For PC we don't want to cancel lobby creation",
basemodpanel.cpp ~2436), but the leak tree's SetDataSettings dereferences
unconditionally — deterministic crash when opening STANDARD CO-OP. Retail PC
co-op works, so retail must null-check.

## vmainmenu-joinprobe.patch

TEST HARNESS ONLY — not retail behavior. MainMenu::OnOpen reads a per-instance
file `joinlobby_<STEAM_FAKE_INSTANCE>.txt` from the working directory and, if
it contains a nonzero decimal lobby id, broadcasts the
OnSteamOverlayCall::LobbyJoin event exactly as the retail `+connect_lobby`
convar path would. This drives automated two-instance co-op join tests.

## vingamemainmenu-nullsettings.patch

Reconstruction fix. InGameMainMenu::PerformLayout (line ~1440) and OnThink
(line ~1310) dereference the match-session settings KeyValues unconditionally,
but direct `+map` launches have NO match session (console prints the "NO GAME
SESSION" banner) — deterministic segfault on opening the console or menu in
any dev-launched map. Null-safe ternaries with offline/coop/lobby defaults;
semantically exact since no session means offline. Validated: console opens
in-game, SAVE GAME works, transitions survive.

## sos-system-nulloperatorskv.patch

Reconstruction fix. S_GetStack dereferences stackData.m_pOperatorsKV
unconditionally, but null operators KV is a legitimate state the system
itself recognizes (S_InitChannelOperators null-checks it; callers null-check
S_GetStack's return). Crashes on save-restore when queued sounds restart.
Note: the crash only manifests because modern gcc eliminates the null-this
checks Valve wrote into KeyValues methods (e.g. GetFirstSubKey is
`return this ? m_pSub : NULL`) as UB — the codebase was designed
null-this-tolerant. SYSTEMIC FOLLOW-UP: rebuild all modules with
-fno-delete-null-pointer-checks to restore the codebase's design invariant,
which likely fixes additional latent crash families not yet hit.

## makefile-null-pointer-checks.patch

Build-system fix. Adds -fno-delete-null-pointer-checks to release
OptimizerLevel_CompilerSpecific. Valve's tier1 KeyValues (and other code) is
designed null-this tolerant — methods like GetFirstSubKey are written
`return this ? m_pSub : NULL` — but modern gcc eliminates those checks as UB,
turning designed-safe null calls into segfaults. CRITICAL BUILD ORDER:
KeyValues lives in tier1.a — rebuild tier1 BEFORE engine/client/server or
they link unprotected code. Obj dirs must be wiped for flag propagation
(incremental make doesn't notice flag changes).
