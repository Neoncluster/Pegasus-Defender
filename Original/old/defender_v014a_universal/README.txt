DEFENDER V0.14a UNIVERSAL — FOUR-ENEMY PERFORMANCE TEST
Load defender_v014a.bin at $9000 in your 12K expanded Aamber Pegasus.
MAME debugger: load "defender_v014a.bin",9000
Resume and execute G 9000. (not B000).
Q up, A down, K left/thrust, L right/thrust, SPACE fire.

V0.14a keeps all four aliens, four humans, radar, terrain cache, 2048-pixel
world, rescue mechanics and shared explosion geometry from V0.14.
Optimisations: skip inactive fall/burst/collision work, use paired 16-bit
context loads/stores when fields are adjacent, initialise blank overlay tiles
without reading their blank glyph first, halve the software delay from $0400
 to $0200. Movement and acceleration constants per update are unchanged;
real-time movement and animation speed can change due to shorter updates.

Binary: 8973 bytes; 2803 bytes remain in expanded program RAM before stack
and workspace. V0.14 and V0.13b are unchanged.
Known limitation: two allocation misses on one of ten frames of the
simultaneous explosion test, as in V0.14. Terrain destination tiles may
briefly show partial upload; no margin scratch-cell writes in tested frames.
No new aliens or waves yet. 15 Landers and 10 humans remain the eventual
first-wave target, not implemented here.

Run build.py, check_binary.py, check_transitions.py with Python 3.
Targeted tests rerun in the limited interpreter; no actual MAME or hardware
execution, no scan IRQs or hardware cycle timing. Full older suite not rerun.
Test actual speed, responsiveness, explosions, humanoid rescues and radar.
