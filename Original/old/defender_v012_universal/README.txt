AAMBER PEGASUS DEFENDER V0.12 — EXTENDED WORLD
Based on the user-confirmed V0.11. Expanded 12K RAM required.
Load defender_v012.bin at $9000 (5801 bytes, $16A9, ends $A6A8).
MAME debugger: load "defender_v012.bin",9000
Resume and enter G 9000. in the monitor. Do NOT execute at $B000.
Controls: Q up, A down, K left/thrust, L right/thrust, SPACE fire.

World circumference is now 2048 pixels (eight visible screen widths).
Terrain is a varied arrangement of existing mountain motifs with a seamless
world join. No extra terrain UDGs. World coordinates use 16-bit storage,
masked to 11 bits. Humanoids start at world X 112 and 1200; the single
Lander continues hunting when offscreen. Objects and explosion debris
clip at screen edges rather than wrapping onto the opposite screen edge.
Existing acceleration, vertical speed, mutant speed and burst patterns
are unchanged. Still one active alien, two humans, one explosion, and
one falling human. Laser remains screen-relative as in V0.11. No radar yet.

Rebuild: python3 build.py
Regression: python3 check_binary.py
Tests use a limited Python 6809/PCG interpreter, not MAME; no hardware
interrupt timing or cycle-accurate performance testing. The extended
world should be playtested before adding multiple enemies and radar.
Keep V0.11 as the confirmed working fallback.
