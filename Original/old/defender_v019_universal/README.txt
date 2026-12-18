DEFENDER V0.19 UNIVERSAL — expanded arcade gameplay
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v019.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace (press once; provisional 1-in-8 fatal risk).

Based on V0.18. All six enemy types now supported: Lander 150, Mutant
150, Bomber 250, Pod 1000, Swarmer 150, Baiter 200. Pods split into three
Swarmers; smart bomb scores 1450 per Pod including its three contents.
Baiter arrives after a time limit. Mutants use irregular vertical hops
and pursuit. New enemy art is provisional monochrome approximation;
AI, spawn timing, projectile behaviour and hyperspace are adapted, not
instruction-for-instruction reproductions of the Williams code.
Wave counts: 15/0/0, 20/3/1, 20/4/3, 20/5/4 Landers/Bombers/Pods.
42 reserved enemy contexts including 12 Swarmers and one Baiter.

Ground, falling and abducted humans can be killed by the laser; zero
points for friendly fire. 250 safe fall, 500 catch, 500 safe delivery.
Tiny local 3x5 bonus digits, one active popup (latest award wins).
Wave counter and end-wave survival BONUS display: 100 per human on
wave 1, +100 per wave through 500 maximum. One additional ship and bomb
per 10,000 points. Inventory capped at 99; HUD shows up to three icons.
Wave counter display capped at 99; internal counter wraps after 255.
Last human lost: Landers become Mutants, flash, terrain/radar terrain
vanish. Planet and ten humans restored at wave 5, 10, 15, etc.
Game Over freezes playfield, displays GAME OVER and final score; release
SPACE and press again to restart. Single 40-pixel tapered laser retained;
laser cannot destroy mines; smart bomb clears visible mines/bullets.

Not yet implemented: multiple simultaneous human carries, detailed
terrain-explosion animation, exact arcade difficulty/AI timing, sound,
title/attract mode or persistent high scores. No sound implementation
was attempted in this release. Existing PCG constraints allow 44 dynamic
overlay slots; some debris or sprites may be omitted in very crowded
frames. Terrain table compression trades CPU time for RAM.

Binary 25566 bytes, $5000-$B3DD inclusive, 1533 bytes smaller than V0.18.
29-enemy smart-bomb stress low stack $BBFB, 2077 bytes above first free
byte $B3DE. This is an observed margin, not a formal stack bound.
All 13 limited machine-code interpreter regression suites passed on the
final binary. Geometry and keyboard checks are included in build.py.
Benchmark instruction counts (not cycles or measured hardware FPS):
idle 8190, thrust 11290, fire 13372, vertical 8261, crowded 15195.
No MAME or physical hardware execution; please test playability and speed.
Keep V0.18/V0.17c as rollback. Rebuild using python3 build.py; assembly
listing included for inspection, not independently assembled with LWASM.
Run each check_*.py separately. Benchmark: python3 benchmark.py .
