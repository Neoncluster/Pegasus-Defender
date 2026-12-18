DEFENDER V0.17 UNIVERSAL — HUD and scrolling radar test build
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v017.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on playtested V0.16e. New 128x16 scrolling radar, fixed central 16-pixel
reticule, approved terrain and 2x2 player marker. Radar uses the same 16 codes
and refreshes every fourth update. Camera projection wraps the 2048-pixel world.
Six packed HUD tiles (one reuses the old lives slot): six 5x7 score digits,
three 10x4 lives icons and up to three stacked smart bomb icons. Lives count
updates when a life is lost; reset restores three lives and three bomb icons.
Score stays 000000 and bomb use is not yet implemented. Scoring and actual
smart bomb gameplay remain future work. Layout: HUD left, radar centered.

UDG budget: 58 terrain incl blank, 16 radar, 12 ship/laser, 6 HUD, 36 permanent
object codes. When needed, borrow up to five unused terrain codes. Borrowed
codes must not occur in the underlying visible terrain map, are removed from
the terrain cache before reuse and returned after object erase, before terrain
redraw. This preserves up to 41 dynamic object codes. The same 32-update
crowded stress case as V0.16e yields 73 failed requests in each version.
Extreme crowds still can lose pixels. Gameplay unchanged otherwise.

Binary: 26,365 bytes, $5000-$B6FC inclusive; 1,795 bytes before screen RAM,
including stack space. Retain V0.16e as the working fallback. This is an
interpreter-tested build, NOT yet tested in MAME or on physical hardware.
Scrolling/firing benchmark instruction counts rise around 4%, and graphics
writes increase with scrolling radar. Idle and vertical cases essentially flat.

Rebuild: python3 build.py
Tests: python3 check_binary.py; python3 check_firing.py; python3 check_patrol.py;
python3 check_rendering.py; python3 check_transitions.py; python3 check_wave.py;
python3 check_hud.py. Optional paired comparison: python3 check_rendering.py
/path/to/unpacked/v016e. Benchmark: python3 benchmark.py .
See included results. No timing or independent assembler verification.
