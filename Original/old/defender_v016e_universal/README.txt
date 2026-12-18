DEFENDER V0.16e UNIVERSAL — graphics refresh and conservative rendering upgrade
Aamber Pegasus, 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v016e.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on V0.16d. This release retains the 15 Landers, 10 humanoids, staggered
arrivals, flight physics, single-laser firing cadence (five updates), explosions,
AI, controls, radar and existing HUD. No Bombers or mines yet. No new HUD/radar
artwork in this release.

Art: approved revised cockpit, final Thrust 2, original restored Thrust 3,
all four idle and four thrust frames, plus the 32-pixel fragmented beam.
20 SVG artwork groups (both directions, hulls and lasers) matched exactly.
The laser hit envelope is intentionally unchanged, including its dotted tail.

Renderer: keep the previous object screen cells visible through simulation;
erase them just before base rendering. Newly allocated object tiles are composed
against RAM copies of base glyphs; cache the exact glyph bitmap and skip unchanged
scanline uploads. Avoid redundant stationary terrain copies when safe; unroll
the terrain lookup loop. Reserve 58 terrain codes including blank, down from 64;
add the six codes $5A-$5F to the shared pool (35 -> 41). Radar stays at 16.
The existing dynamic object renderer still erases/replaces cells during the draw
phase; this is NOT a fully retained or double-buffered renderer. Severe crowds
can still exhaust the pool; no guarantee that all debris or objects remain
visible in those circumstances. See RENDERING_RESULTS.txt for stress numbers.
The 58-slot terrain bound includes all pairs of camera views and the blank glyph.

Binary: 25,485 bytes, $5000-$B38C inclusive; 2,675 bytes to screen RAM,
before stack and any reserved workspace. Keep V0.16d as fallback.
Rebuild: python3 build.py
Tests: python3 check_binary.py; python3 check_wave.py; python3 check_patrol.py;
python3 check_transitions.py; python3 check_firing.py; python3 check_rendering.py
Optional comparison: python3 check_rendering.py /path/to/unpacked/v016d
Benchmark: python3 benchmark.py .
All tests listed in the included results passed in the limited interpreter.
Not independently assembled or executed in MAME or on hardware. Real flicker
and speed require playtesting. The benchmark instruction count is about 1%
higher in scrolling/firing cases, but PCG writes are substantially reduced.
