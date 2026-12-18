DEFENDER V0.16a UNIVERSAL — performance test
Aamber Pegasus, expanded 28K RAM. Load and execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v016a.bin,5000
Pegasus monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on MAME-confirmed V0.16. All 15 Landers, 10 humanoids, bullets,
collisions, lives, explosions, radar and finite waves retained. No changes
 to software delay or movement constants. Optimizations: specialized enemy
context transfers, pointer table, laser vertical prefilter, conservative
 offscreen burst rejection, precomputed ship/exhaust shifts, unrolled blank
 glyph copy and overlay scanline writes. Trade additional RAM for fewer
instructions. The prior baseline remains untouched.

Files: binary, generated assembly, Python build and test scripts, build,
performance, gameplay, transition and equivalence results. Rebuild with
python3 build.py. Run python3 check_binary.py, check_wave.py,
check_transitions.py, and benchmark.py . individually. The comparison script
requires the original V0.16 directory: python3 compare_v016.py PATH_TO_V016.

Tests use a limited 6809 interpreter/PCG model, not MAME or hardware.
Instruction counts are not cycle or frame-rate measurements. Frame-by-frame
comparison covers 400 scripted frames, not every possible game state.
Occasional loss of debris or other overlay pixels when the UDG pool fills
remains unchanged. Real display timing and MAME speed need playtesting.
