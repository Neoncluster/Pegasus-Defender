DEFENDER V0.16d UNIVERSAL — Lander patrol and staggered arrivals
Aamber Pegasus, 28K expanded RAM. Load and execute at $5000.
MAME: load /Users/philip/Pegasus/DEFENDER/defender_v016d.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on MAME-playable V0.16c. All 15 Landers and 10 humanoids retained.
Landers arrive in three groups of five, at game updates 0, 96 and 192.
Assigned targets do not dictate cruise direction: each Lander has a fixed
varied patrol velocity (+/-1 or +/-2 pixels per update), and moves toward a
height approximately 50 pixels above the local mountain contour (8-pixel
averaged terrain lookup). Once at Y>=170 and within 24 wrapped world pixels
of its target, it aligns and descends using the previous abduction timing.
It can select another target if the assigned human becomes unavailable.
Patrol directions, speeds, altitude gate and arrival delays are provisional
Pegasus tuning, not a cycle-exact copy of Williams arcade AI. Patrol velocities
are deterministic per enemy slot, not randomly selected on each arrival.
No individual respawning: scheduled arrivals have a distinct countdown;
destroyed aliens remain marked $FF until wave progression. Player flight,
laser rate, enemy projectiles, Mutants, explosion and terrain routines retained.
Bombers and mines not yet included. Radar updates on its existing cadence.

Binary: 22227 bytes, $5000-$A6D2 inclusive; 5933 bytes remaining before stack
and workspace. V0.16c is unchanged.
Rebuild with python3 build.py. Tests: python3 check_binary.py, check_wave.py,
check_patrol.py, check_transitions.py, check_firing.py; benchmark.py .
All included tests passed in the limited 6809 interpreter and PCG model.
No MAME or real hardware execution performed. The initial performance
benchmark has only five active enemies by design; it is not a like-for-like
comparison with V0.16c's 15 simultaneously active enemies. Shared UDG pool
exhaustion remains possible in busy scenes.
