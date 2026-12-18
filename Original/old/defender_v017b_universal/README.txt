DEFENDER V0.17b UNIVERSAL — single longer laser, Bombers, animated mines
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v017b.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart.

Based on playtested V0.17a. Double-fire routine removed. One 40-pixel beam
with approved tapered pattern, mirrored for left fire, 32 pixels/update.
Five updates per shot at initial anchors. HUD and radar unchanged; score
and smart bombs remain cosmetic. 35 permanent object glyphs plus up to
10 borrowed terrain glyphs (45 maximum).

Wave one: one Bomber plus all 15 Landers. Wave two onward: three staggered
Bombers plus all 15 Landers. Test population, not final arcade schedule.
Bombers patrol horizontally at 2 pixels/update, do not abduct, share enemy
explosions. They drop stationary mines while visible, on a staggered
32-update cadence. Three dedicated mine slots (96-update lifetime),
X/cross animation every four updates, player collision on mine center.
Four existing enemy bullet slots retained. Mines expire; shooting mines
with the laser is not implemented.

Corner artifact fix: no runtime PCG upload through the top-right cell.
Terrain and new overlay glyphs upload through their intended screen cell.
Old/new terrain pinning and overlay shadow caching retained. Because the
new glyph is visible during its upload, brief local flashes may still occur.
No scan-synchronous or hardware blanking solution is implemented.
Not tested in MAME or on physical hardware.

Binary: 27152 bytes, $5000-$BA0F inclusive. 1008 bytes remain before screen
RAM, including stack. Lowest stack in 240-update all-enemy stress: $BDEE
(990 bytes above first byte after program). Future versions need RAM recovery.
Stress tests can still exhaust 45 object slots. See PERFORMANCE.txt.

Rebuild: python3 build.py
Tests: python3 check_binary.py; python3 check_bomber.py; python3 check_firing.py;
python3 check_hud.py; python3 check_patrol.py; python3 check_rendering.py;
python3 check_transitions.py; python3 check_uploads.py; python3 check_wave.py.
Benchmark: python3 benchmark.py .
Optional historical baseline comparison in check_rendering.py is not
applicable because enemy count and weapon art changed. No independent
assembler verification or actual video timing simulation.
Keep V0.17a and V0.17 as fallback builds.
