DEFENDER V0.14 UNIVERSAL — FOUR ENEMIES / SCRATCH-CELL FIX
Load defender_v014.bin at $9000 in a 12K expanded Aamber Pegasus.
MAME debugger: load "defender_v014.bin",9000
Resume and enter G 9000. (not B000).
Q up, A down, K left/thrust, L right/thrust, SPACE fire.

Four independent Lander/Mutant contexts, four humans, target reservations,
independent falls and abductions, shared explosion graphics and radar tracking.
Player physics and vertical speed retained. Shared dynamic overlay pool has
35 glyphs (13..31,112..127), with up to four enemy explosion states. Visible
objects are rendered before debris. If the pool fills, extra debris or late
object tiles may be omitted; two simultaneous bursts were tested and two
allocation misses occurred on one frame. No claim of unlimited explosions.
Terrain uploads now use the first intended terrain cell instead of $BE3F.
The old referenced terrain glyphs remain pinned. The destination tile itself
can briefly show a partially uploaded pattern; physical display timing is not
modeled. No scratch writes in scanner margins during gameplay.
Binary: 8968 bytes ($9000-$B307), 2808 bytes remain before stack/workspace.
Run build.py, check_binary.py, check_transitions.py with Python 3.
Host-side interpreter is limited; no real MAME execution, IRQs or cycle timing.
Full V0.13b regression suite not rerun. Keep V0.13b as known working fallback.
Test speed, scrolling, radar, multiple enemy targeting, rescues, simultaneous
bursts and the upper-right margin. Player death/bullets/waves not added yet.
