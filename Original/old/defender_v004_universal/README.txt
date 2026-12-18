DEFENDER V0.04 — CONTROLS, LOW FLIGHT AND LASER TEST
One universal candidate for stock 4K Aamber Pegasus. V0.03 is untouched.

LOAD
Extract defender_v004.bin, load at $B000 using your normal SI/V0.03 method.
MAME debugger: load "/your/path/defender_v004.bin",b000,c84
Resume (F5), at monitor prompt: G B000.
Reset to exit. Requires normal 16-row display. Raw binary, no load header.

CONTROLS
 Q = up
 A = down
 K = turn left and thrust left
 L = turn right and thrust right
 SPACE = fire (hold for repeated shots; one active at a time)
 Release K/L = coast, then stop. Opposite direction brakes/reverses.
 If both K and L are held, L takes priority.

CHANGES
 V0.03 acceleration, friction, maximum velocity and anchor easing constants
 are unchanged. Actual frame timing may differ because of extra rendering.
 Ship can descend to Y=250 (last hull pixel at scanline 255); the bottom
 PCG row is clipped safely. Terrain is scenery, not a collision obstacle.
 Composites terrain with ship and beam, restores terrain when they leave.
 First laser implementation: 32-pixel horizontal beam, aligned to cell
 columns, one raster scanline high, advances 16 pixels per update. Direction
 and vertical position locked at firing; screen-relative (not yet world-space).
 Beam skips cells occupied by the ship. No enemies, laser collision, humanoids
 or rescue logic yet. Temporary terrain and exhaust artwork unchanged.

MEMORY
 3204 bytes at $B000-$BC83; 380 bytes remaining to $BE00 including stack
 and monitor workspace. Stack starts $BDFF, same as V0.03/SI.
 100 PCG slots allocated: 88 terrain/blank, 8 ship, 4 beam; 28 free.
 No monitor subroutine calls. Tested V0.03 baseline by user, not this build.

VALIDATION
 build.py generates machine code and readable assembly. Host-side tests in
 TEST_RESULTS.txt cover geometry, upload boundaries, keyboard matrix, camera
 arithmetic and sequential terrain/ship/laser composition. These are reference
 calculations, not machine-code execution. No MAME execution or independent
 assembler check performed by author. Keyboard scan matrix verified against
 https://github.com/mamedev/mame/blob/master/src/mame/ausnz/pegasus.cpp
