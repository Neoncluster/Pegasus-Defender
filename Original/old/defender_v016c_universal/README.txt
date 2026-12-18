DEFENDER V0.16c UNIVERSAL — faster firing
Aamber Pegasus, expanded 28K RAM. Load and execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v016c.bin,5000
Pegasus monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on the MAME-playable V0.16b. Only the LASER travel/refire logic has
changed: 32 rather than 16 pixels per update, a clamped final step at the
screen edge, and immediate restart at the muzzle if SPACE remains held.
One beam at a time, unchanged 32-pixel beam, no changes to collision
geometry, flight physics, enemy count, explosion art, or software delay.
At the settled ship anchors, unobstructed shots repeat every five updates
instead of ten. Hits may end the shot earlier. Actual wall-clock speed
still depends on rendering workload.

Binary: 21898 bytes, $5000-$A589 inclusive, 6262 bytes remain in program
RAM including stack/workspace. V0.16b remains unchanged.

Rebuild with python3 build.py. Run python3 check_binary.py, check_wave.py,
check_transitions.py, check_firing.py, and benchmark.py . individually.
All included tests passed using the limited 6809 interpreter/PCG model.
No MAME or hardware execution performed. Occasional overlay pool exhaustion
remains possible. Firing workload is slightly higher; no-fire benchmark
instruction counts unchanged from V0.16b. Tests of collision coverage use
stationary targets, not every possible moving-target trajectory.
