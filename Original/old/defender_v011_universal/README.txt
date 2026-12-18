AAMBER PEGASUS DEFENDER V0.11 UNIVERSAL — MUTANT / RESCUE TEST

Based on V0.10, confirmed playable by the user in MAME. Requires expanded
12K Pegasus RAM. Load defender_v011.bin at $9000 (5184 bytes, $1440),
occupying $9000-$A43F inclusive. MAME debugger:
  load "/your/path/defender_v011.bin",9000
Resume and enter G 9000. in the monitor. Do not execute at $B000.
Controls: Q up, A down, K left/thrust, L right/thrust, SPACE laser.

Allow a Lander to carry a humanoid all the way to the top. It will turn
into the new hollow-centred 9x7 Mutant, and the abducted human is lost.
The Mutant pursues the ship horizontally by the shortest wrapped route
(up to 3 pixels/update), and vertically when within 64 horizontal pixels
(up to 2 pixels/update). This is a simplified adaptation of the original
Williams SCZ0/SCZ6 pursuit logic, not a cycle-exact reproduction. Original
random vertical hops, enemy fire and player collisions are not implemented.
The Mutant can be shot from either side, using exactly the same explosion
routine and fragment table as V0.10/V0.09. The next enemy after destruction
is a normal Lander. One active enemy, one falling human and one explosion
at a time. No additional PCG slots are allocated for the Mutant.

Humanoid falling: reduced from 4 to 2 physical pixels per game update.
Verified constant movement per update even during explosions; real-time
speed may still vary because the game loop is not cycle/frame locked.
Existing rescue tolerances, safe drop threshold, ship physics, controls,
terrain, exhaust and explosion geometry are unchanged.

Rebuild: python3 build.py
Regression: python3 check_binary.py
Generated assembly, binary, and test reports included. Tests execute the
machine code in a limited Python 6809 / Pegasus PCG model. This does not
model scan interrupts or cycle timing and is not independent assembler
verification. V0.11 has not been executed in MAME or on actual hardware
here. Keep V0.10 as the confirmed working fallback.

Next: shared multi-enemy renderer and simultaneous explosions. Other enemy
types, player death, radar, scoring, sound and ROM packaging are later tasks.
