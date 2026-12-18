DEFENDER V0.20c UNIVERSAL — arcade-style wave completion
Aamber Pegasus expanded RAM. Load and execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v020c.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Changes from V0.20b:
- Dedicated black wave summary page, inspired by supplied arcade screenshot.
  ATTACK WAVE n / COMPLETED / BONUS X n00 / HUMANS nn, with one
  existing human silhouette revealed every 12 hold ticks. Final count
  remains visible. Bonus still added once at the transition to next wave.
- Upload a full 0–9 and A–Z arcade-inspired font once to the UDG bank.
  Each character uses two 8x16 UDGs; the packed font expands on entry.
  The complete reusable raw UDG font and mapping are included, plus a
  preview generated from the actual machine-code renderer.
- 191 hold ticks, with 1800 delay iterations per tick (not timed in MAME).
  No moving objects, screen clears, or UDG writes during the hold;
  only the new human icon and digits update. On exit, restore the normal
  PCG bank and reset rendering caches before gameplay resumes.
- Same flight handling, momentum (28 updates), enemies, scoring rules,
  weapon behaviour and terrain as V0.20b.

Binary: 26437 bytes ($5000–$B744), +190 bytes over V0.20b.
Observed smart-bomb stress-test stack low water $BBFB, 1206 bytes clear.
16/16 limited 6809 machine-code regression suites passed. All 55 count/rate
combinations verified; additional transitions tested through waves 1, 4, 8,
99, 255, including exact raster checks and zero UDG writes during hold.
No scan-interrupt timing, MAME or physical hardware validation; actual hold
length and visual behaviour on hardware remain to be tested. Keep V0.20b.
Rebuild: python3 build.py.
SHA256: 19aedf342259b122a6f2e74fdeafdea156ff7e12676b4074308e72de9651dfe7
