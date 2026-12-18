DEFENDER V0.20b UNIVERSAL — handling and bonus display refinement
Aamber Pegasus with 28K expanded RAM. Load and execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v020b.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Changes from V0.20a:
- Coasting friction 1 quarter-pixel per update; 28 updates from full
  speed to zero, instead of 14. Camera drift about 94–95 pixels.
  Opposite thrust still reaches zero in 7 updates, and maximum speed
  remains 7 pixels/update. Normal acceleration is unchanged.
- Wave summary is visible for 191 updates rather than 63. Three
  centered rows show BONUS, the four-digit bonus total and HUM nn.
  Lettering is doubled in both directions (6 x 10 lit-pixel character
  bounds; 8-pixel character spacing). Existing playfield remains
  behind the overlay. No additional points until normal wave award.
- Ship and enemies stay frozen during the summary. Arcade-style
  Baiter retirement, shot clearing and pending human delivery retained.
- No changes to enemy AI, score values or terrain artwork.

Binary: 26247 bytes, $5000–$B686 inclusive,
280 bytes smaller than V0.20a.
15/15 regression suites pass with the limited machine-code interpreter.
912 braking combinations and all 55 bonus/count raster combinations
verified. Last-Lander/Baiter scenario and 191-update frozen summary
verified. Actual wall-clock display time depends on emulated hardware
speed; target about three seconds, not measured. No MAME or physical
hardware validation. Keep V0.20a as rollback.
Rebuild using python3 build.py.
SHA256: 48da2a3560110173f01169fa0b05b33425c0adbad032854e4e61d225ab24e83f
