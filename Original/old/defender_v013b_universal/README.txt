DEFENDER V0.13b UNIVERSAL — TERRAIN CACHE STABILITY
Load defender_v013b.bin at $9000 on a 12K expanded Aamber Pegasus.
MAME debugger: load "defender_v013b.bin",9000
Resume and enter G 9000. in the monitor (not B000).
Q up, A down, K left/thrust, L right/thrust, SPACE fire.

CHANGE FROM V0.13a: cache allocator pins old visible terrain glyphs as well
as the new terrain map until the new screen is copied. Cache miss uploads
use a scratch cell at $BE3F (far right of the blank scanner margin), then
restore it to blank immediately. This avoids partially uploaded tiles in
the mountains. A brief scratch-cell flash is possible in real display timing.
The 64-glyph terrain allocation and all original terrain artwork are unchanged.
Old and new terrain views together use at most 58 glyphs including blank.
Vertical speed remains four pixels/update; humans fall two pixels/update.
All physics, radar, enemies, rescue, explosions and controls unchanged.

Binary: 8048 bytes, $9000-$AF6F inclusive. 3728 bytes of 11776-byte program
RAM remain, including stack/monitor workspace. No new UDGs.
Run build.py, check_binary.py and check_transitions.py with Python 3.
The Python interpreter has no IRQs, hardware scan timing, or cycle measurement.
Not tested in MAME or on physical hardware. The additional cache pin scan
may slow cache-miss frames. Ordinary screen-map copying is still not atomic.
Keep V0.13a and V0.12 as fallbacks. Check terrain while scrolling/reversing,
particularly when the ship is above the mountains or flying through them.
If glitches remain, note whether they are whole-map tearing, individual tiles,
ship overlap, or a flash in the upper right scratch cell.
