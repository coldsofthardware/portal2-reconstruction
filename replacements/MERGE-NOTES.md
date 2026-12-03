# Replacement libraries — merge state

Base: first independent handoff implementation (validated in-game 2026-12-03).
Merged in: stats/achievements/leaderboards from the prototype implementation
(steam/stats.cpp), persistent under steam_fake_stats/ including leaderboard
disk persistence. Validated: harness regression suite passes, game boots
in-game with the merged libsteam_api.so.

Validator-applied fixes on top of the original handoff bundle:

- audio/codec.cpp: const-cast for newer speex headers; speex_bits_init moved
  before encoder/decoder init so unconditional destroy in close() is safe on
  both speex 1.0.x and 1.2.x; no dependency on speex internal struct fields.
- vendored/libspeex105.a: static Speex 1.0.5 (i386) — decoded samples match
  retail golden vectors; compressed bytes still diverge (retail is likely a
  Valve-patched 1.0.x). Build vaudio against this for closest parity:
  g++ -Isteam -I<speex-1.0.5>/include ... audio/codec.cpp vendored/libspeex105.a

Known open items: matchmaking/lobbies, networking, inventory/GC depth,
publish-progress broadcasts, full 1,149-export retail surface, community
test chambers browser blocker (shared gap — upstream of workshop surface).
