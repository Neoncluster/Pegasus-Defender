DEFENDER V0.15 UNIVERSAL — EIGHT ALIENS / FINITE WAVE
Based on MAME-tested V0.14c. Load defender_v015.bin at $9000, run G 9000.
12K expanded Pegasus. Q up, A down, K left/thrust, L right/thrust, SPACE fire.
Eight independent Landers (can become Mutants), ten humanoids, 2048-pixel world.
Laser kills permanently deactivate enemies; explosions and falling humans remain
independent. When all eight are killed, the world remains empty until restart.
Automatic next-wave progression, player death, other alien types not implemented.
Terrain renderer, flight constants, software delay and shared explosion graphics
retained from V0.14c. Offscreen ground sprites skip availability checks and
invisible enemy contexts skip rendering. Human lookup uses compact pointer tables.
Binary 10523 bytes, 1253 bytes below $BE00 (includes stack/workspace requirement).
TEST_RESULTS.txt and TRANSITION_RESULTS.txt record machine-code interpreter tests.
PERFORMANCE.txt records average instructions and PCG writes per update, not FPS.
CPU model does not implement interrupts or physical video scan timing. Not tested
in MAME or real hardware. Population growth raises CPU workload; shared overlay
pool may still drop some debris in busy scenes. Transient upload artefacts remain possible.
Build: python3 build.py; tests: python3 check_binary.py, python3 check_wave.py,
python3 check_transitions.py; benchmark: python3 benchmark.py .
