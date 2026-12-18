DEFENDER V0.16b UNIVERSAL — performance optimisation
Aamber Pegasus, expanded 28K RAM. Load and execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v016b.bin,5000
Pegasus monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on the MAME-playable V0.16a. All 15 Landers, 10 humanoids, bullets,
collisions, lives, explosions, radar and finite waves retained. No changes
to software delay, movement constants, or AI scheduling.
Optimisations: precomputed terrain phase/world tile maps, unrolled enemy
context traversal in original order, early ground-pickup rejection,
clamped mutant pursuit arithmetic, unrolled radar base copy and tile
checks, direct final bitmap upload for new tiles on blank sky, faster
nonblank tile copying and terrain scratch table clearing.

Binary: 21882 bytes, $5000-$A579 inclusive; 6278 bytes remain in the
$5000-$BDFF program area including stack/workspace. The prior version is
unchanged. Expanded RAM is traded for execution speed.

Rebuild with python3 build.py. Run python3 check_binary.py, check_wave.py,
check_transitions.py, and benchmark.py . individually. Comparison requires
V0.16a directory: python3 compare_v016.py PATH_TO_V016a.
Tests use a limited 6809 interpreter and PCG model, not MAME or hardware.
Instruction counts are not cycle counts or measured frame rates. 400 scripted
comparison frames matched final pixels and gameplay state. The 120-frame
reference run has 9 exhausted-overlay updates; occasional missing debris
or overlay pixels remain possible. Real display timing, MAME performance,
and compatibility across all monitor versions remain unverified.
