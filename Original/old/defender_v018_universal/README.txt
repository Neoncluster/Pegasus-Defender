DEFENDER V0.18 UNIVERSAL — live scoring and planet destruction
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v018.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart, M smart bomb.

Based on playtested V0.17c; flight, single 40-pixel tapered laser, Bomber
motion, mines, HUD artwork, radar art, and smart bomb behaviour retained.

Scoring: Lander 150, Mutant 150, Bomber 250 (laser or smart bomb).
Catch a falling human +500, safely set that human down +500, safe low
fall +250. Fatal fall no bonus. Ground pickup/delivery is still possible
but does not award rescue points. Score updates on the existing six-digit
HUD, modulo 1,000,000. No extra life/bomb thresholds or wave-end bonus
in this build. No new points for mines. Lasers cannot shoot mines; smart
bombs still clear visible mines/bullets as in V0.17c.

Planet destruction: when the last of ten humans is permanently lost,
all surviving Landers, including scheduled arrivals, become Mutants.
Bombers remain Bombers. The main terrain and radar terrain disappear;
radar bracket and object markers remain. Further waves remain in space.
New game restores planet, population and score. This is the space-mode
transition, not a separate hyperspace teleport key. No fifth-wave planet
regeneration yet. No new ability to shoot humans was added.

Implementation: existing human-loss routine counts each human once;
shared enemy kill path scores both laser and smart bomb kills; decimal
score addition preserves A/B/X. HUD refreshes when dirty. Blank terrain
map uses existing overlay lifecycle. Radar refresh forced at transition.

Binary 27099 bytes, $5000-$B9DA inclusive, +222 bytes vs V0.17c.
12 limited machine-code interpreter test suites passed, including original
regressions and new score, rescue, planet state and radar checks. Test
checks actual catch/delivery HUD pixels. 18 simultaneous smart-bomb
explosions: low stack $BBFB, 544 bytes above first free byte $B9DB;
existing overlay exhaustion can omit debris, not kill events. No formal
stack bound, cycle-exact refresh simulation, MAME or hardware testing.
Keep V0.17c as fallback. Rebuild: python3 build.py. Test: python3 check_*.py
(individually). Benchmark: python3 benchmark.py .
