AAMBER PEGASUS DEFENDER V0.09a - EXPLOSION VISIBILITY DIAGNOSTIC
Requires expanded RAM. Load defender_v009a.bin at $9000 (4588 bytes, $11EC).
MAME debugger: load "/your/path/defender_v009a.bin",9000,11ec
Resume, then G 9000. in the monitor. Reset and reload before testing.
Q/A up/down, K/L thrust left/right, SPACE laser. Temporary M key destroys
current lander via the same routine as a successful laser hit. Press once
while the alien is visible; release before testing again after respawn.

Changes from V0.09: render the initial burst stage, hold each of 15 stages
for two game updates (30 total), and add an extra existing delay after the
burst is rendered to increase visible dwell. The flight physics constants,
terrain, humanoids and lander behaviour are unchanged. Extra display delay
and PCG work will slow game updates during the explosion, temporarily.
The original 29-pixel fragment geometry remains unchanged. No new gameplay.

The original missing explosion in MAME is not conclusively diagnosed. V0.09a
is a visibility/trigger diagnostic, not a verified MAME fix. If M and laser
both remove the alien without visible debris, the next step is PCG write
and screen-display debugging in MAME. The Python interpreter regression
passes (see TEST_RESULTS.txt); it does not emulate real timing or interrupts.
V0.09 is untouched. Rebuild: python3 build.py; test: python3 check_binary.py.
