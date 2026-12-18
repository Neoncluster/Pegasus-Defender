AAMBER PEGASUS DEFENDER V0.09 UNIVERSAL - EXPLOSION TEST

Requires the expanded 12K Pegasus RAM configuration. Load defender_v009.bin
at $9000 (4525 bytes, $11AD), occupying $9000-$A1AC inclusive.
MAME debugger: load "/your/path/defender_v009.bin",9000,11ad
Resume and enter G 9000. in the monitor. IMPORTANT: no longer $B000.
Controls: Q up, A down, K left/thrust, L right/thrust, SPACE laser.
V0.08 remains unchanged. Monitor 2.3 MAME execution of V0.09 is unverified.

New: alien destruction produces an expanding bitmap-fragment explosion.
The original 9x7 alien's 29 lit pixels are grouped into 2x2 fragments, spaced
progressively farther apart; 14 visible expanding stages after the hit.
Debris is anchored to the world, scrolls with the camera, wraps horizontally
and clips vertically. Restores underlying graphics each update. Uses up to
23 temporarily allocated glyphs (including the absent enemy's 4 slots),
not extra PCG hardware. One explosion at a time. Ship physics and abduction
logic unchanged. This is a monochrome interpretation of the original arcade
fragment effect, not identical timings or colour effects. No sound yet.

Original behavior reference: https://github.com/mwenge/defender
Performance during explosions is not established; the current renderer can
be significantly more expensive than normal flight. The interpreter is not
cycle-accurate and does not model scan interrupts. Please test speed, debris
appearance, and background restoration in MAME. Real hardware untested.

Rebuild: python3 build.py
Regression: python3 check_binary.py
Generated assembly included; independent assembler verification not done.
Future ROM edition requires separating writable variables/buffers from ROM
code/data and verifying available EPROM sockets, capacity and address map.
This is a RAM executable, not a burnable ROM image.
