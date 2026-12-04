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
