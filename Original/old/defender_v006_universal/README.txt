DEFENDER V0.06 UNIVERSAL — HUMANOID ART & VERTICAL SPEED
Aamber Pegasus, stock 4K RAM. V0.05 remains unchanged.

LOAD
Extract defender_v006.bin and load at $B000, as with V0.05/SI.
MAME debugger: load "/your/path/defender_v006.bin",b000,a5b
Resume (F5), at monitor prompt: G B000.
Reset to exit. Raw binary, normal 16-row screen.

CONTROLS
Q up, A down, K left thrust, L right thrust, SPACE fire.
Release K/L to coast. Opposite direction brakes/reverses.
If both horizontal keys are held, L has priority.

CHANGES FROM V0.05
- Exact 3 x 8 monochrome humanoid silhouette from the supplied grid.
  Rows (top to bottom): 110,010,011,111,111,110,110,110.
- Vertical movement: two physical scanlines per update, previously one.
  Original vertical limits retained; actual speed depends on frame timing.
- First person at world x=112, y=242, just above the flat contour.
  Second at x=176, y=248, below the mountain contour. Terrain is not solid.
- Pickup thresholds adjusted to each person's height. Carrying and laser
  retained. The carried sprite may be clipped at the bottom until climbing.
- Horizontal acceleration, maximum speed, friction, anchor easing, input
  mapping, delay constant, terrain and ship/exhaust artwork unchanged.
- No aliens, dropping, rescue scoring or radar in this test.

MEMORY
2651 bytes ($A5B), $B000-$BA5A inclusive; 933 bytes remaining to $BE00,
including stack and monitor workspace. 104 allocated PCG codes, unchanged.
Direct hardware, no monitor calls. Universal candidate, not verified on all
monitor versions.

VALIDATION
Run build.py and check_binary.py with Python 3. The latter executes the
actual generated machine code in a limited Python 6809 interpreter and
Pegasus PCG/keyboard model. Exact screen pixels are compared with reference
art and terrain, including wrap, pickup, carrying and laser. This is not
MAME, cycle-accurate hardware or independent assembler validation.
See TEST_RESULTS.txt. Actual speed, flicker and hardware compatibility
remain to be tested. No changes made to previous builds.
