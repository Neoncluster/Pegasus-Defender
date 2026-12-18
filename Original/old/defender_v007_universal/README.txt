DEFENDER V0.07 UNIVERSAL — FIRST LANDER TEST
Aamber Pegasus, stock RAM. V0.06 unchanged.

LOAD
Extract defender_v007.bin and load at $B000, as with V0.06/SI.
MAME debugger: load "/your/path/defender_v007.bin",b000,ba1
Resume (F5), then at monitor prompt: G B000.
Reset to exit. Raw 6809 binary, normal 16-row screen.

CONTROLS
Q up, A down, K left thrust, L right thrust, SPACE fire.
Release K/L to coast. Opposite direction brakes/reverses.
If both horizontal keys are held, L has priority.

NEW
One provisional 8 x 8 monochrome Lander moves independently in world
coordinates, wraps at the screen edge, and slowly descends/ascends between
physical scanlines 48 and 200. It moves horizontally by one pixel every
other update and vertically by one pixel every fourth update. Its four
reusable PCG slots ($11-$14) composite before the ship and laser. The
first Lander starts at world x=40 and y=48. Shoot it with the laser: the
bounding-box hit consumes the shot, the Lander disappears on the following
update, and it respawns at y=48 after 64 updates. The collision is not yet
pixel-perfect. The Lander doesn't abduct, fire or collide with the player
yet. No explosion or score display yet. Humanoid pickup and carrying,
terrain, hull/exhaust art, input mapping, vertical steps, horizontal physics
constants and software delay are unchanged. Added drawing work may affect
actual frame rate; MAME and real hardware speed have not been measured.

MEMORY
2977 bytes ($BA1), $B000-$BBA0 inclusive, 607 bytes remain to $BE00
(including stack and monitor workspace). 108 allocated PCG codes: 88
terrain/blank, 8 ship, 4 laser, 4 humanoid, 4 Lander. 20 unallocated.
Direct hardware, no monitor calls. Universal candidate, not verified on all
monitors. Expanded RAM remains an option if needed for the full game.

VALIDATION
Python 3 build.py generates the raw machine code and assembly listing.
check_binary.py runs actual machine code in a limited 6809 interpreter and
Pegasus PCG/keyboard model. The model does not emulate real scan interrupts,
PIA electrical timing or CPU cycle timing. Not independent assembler or
MAME verification. See TEST_RESULTS.txt.
