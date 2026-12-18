DEFENDER V0.17a UNIVERSAL — terrain/sprite stability and dual fire
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v017a.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on playtested V0.17. HUD, radar, art, enemy populations and flight
physics unchanged. Score and smart bomb inventory remain cosmetic.
Two independent 32-pixel beams use the existing art and travel speed.
At a stationary starting position, held fire launches twice per five updates.
Secondary beam uses shared overlay slots; both beams reset on death.

Terrain uploads now use reserved top-right screen cell $BE1F, rather than
changing the destination mountain cell. Old ship/laser footprints restore
underlying terrain directly. Newly allocated sprite tiles are prepared in
the same scratch cell before assigning the destination. This addresses
stale glyph flashes but does not eliminate all possible display tearing:
the scratch cell itself can flash, and existing overlay merges and erase
intervals are still visible to asynchronous refresh. No real video timing
is simulated. Shared object capacity increases from 41 to at most 45
(36 permanent plus up to nine borrowed terrain codes); extreme crowds
can still exhaust this pool.

Binary: 26,544 bytes. 1,616 bytes remain before screen RAM, including stack.
Keep V0.17 as fallback. Not tested in MAME or on physical hardware.
Interpreter benchmarks: non-firing instruction counts within 1% of V0.17;
continuous fire around 9–10% higher. Actual frame rate not measured.

Rebuild: python3 build.py
Tests: python3 check_binary.py; python3 check_firing.py; python3 check_patrol.py;
python3 check_rendering.py; python3 check_transitions.py; python3 check_wave.py;
python3 check_hud.py; python3 check_dual.py; python3 check_uploads.py.
Benchmark: python3 benchmark.py .
The old optional paired comparison in check_rendering.py is not applicable
with dual fire enabled. No independent assembler or real video timing verification.
