DEFENDER V0.20m UNIVERSAL — corrected 256x23 HUD
Aamber Pegasus expanded RAM. Load and execute at $5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Built from V0.20k, not the defective V0.20l.
Matches the approved HUD SVG static artwork exactly: one bottom line at y22,
radar frame x64..191 with top at y1, inset reticules y3/4 and y19/20,
life icons x1 y4, score x1 y11, bombs x48 y5, wave indicator x195 y4/10.
Live terrain and object markers retain their actual game-derived positions,
shifted down 3 scanlines. They are not a frozen copy of the sample art.
No extra decorative lines. HUD uses separate glyphs across the two rows.
Radar updates only changed logical scanline pairs; no writes if unchanged.
Playfield effects clipped to y>=32 so they cannot corrupt the HUD.
Game handling, scoring, AI and summary timing unchanged.

UDG tradeoff: 11 dedicated dynamic slots plus up to 33 unused terrain loans,
44 maximum, 38 at worst terrain occupancy. No reduction of terrain cache.
Crowded rendering test: 44 dynamic allocations, zero failed requests.
18-enemy smart bomb stress: same 1677 exhausted requests as V0.20k.
Machine-code simulator benchmark (mean instructions/update, V0.20k -> V0.20m):
 idle 6565 -> 6395; thrust 10845 -> 10301; fire 12076 -> 11533;
 vertical 6635 -> 6450; crowded 13492 -> 13160.
These are instruction counts, not hardware frame rates.
19/19 machine-code regression suites completed successfully.
Build self-checks pass; no MAME or hardware testing performed.
Rebuild with python3 build.py.
