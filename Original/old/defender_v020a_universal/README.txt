DEFENDER V0.20a UNIVERSAL — flight handling and wave transition refinement
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v020a.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Changes from V0.20:
- Arcade-style Baiter dismissal when all required enemies are destroyed.
  No points for automatic dismissal. Cancel pending Baiter, clear its
  explosion effect and enemy projectiles/mines. Baiter spawn timer
  remains disabled until the next wave. Baiter movement is unchanged.
- Pause movement, firing, smart bombs, hyperspace and enemy simulation
  during the 64-update wave summary. Wait for remaining falling humans,
  explosions, player death animation and delivery of carried humans
  before beginning the summary. Wave bonus awarded once as before.
- Coasting friction now 2 quarter-pixels/update (previously 1 every 4).
  Full-speed camera braking reaches zero in 14 updates instead of
  109–112, depending on phase. Camera drift 45–46 pixels from full speed
  (depending on fractional position). Existing screen anchor easing is
  unchanged. Opposite thrust decelerates at 4 quarter-pixels/update,
  reaching zero in 7 updates instead of 14. Normal acceleration and
  maximum horizontal speed of 7 pixels/update remain unchanged.
- No changes to alien movement, graphics, terrain or previous speed
  optimisations. Actual MAME/physical hardware speed and feel untested.
  The new wave-clear check adds a small amount of per-update work.

Binary: 26527 bytes, $5000-$B79E inclusive, 79 bytes larger than V0.20.
Observed low stack $BBFB in 29-enemy smart-bomb stress; 1116 bytes
above first free byte $B79F. Observed margin, not a formal bound.
15/15 machine-code interpreter regression suites pass. Includes 912
braking cases, both reversal directions, actual final-Lander laser kill
with Baiter, active mines/bullets, frozen summary, score and last-human
rescue delivery. No independent LWASM assembly or MAME/hardware test.
Keep V0.20 as rollback. Rebuild with python3 build.py.
SHA256: 5b2a01ddaa1f2f3c4884a2a1827c08e9d8b067ee41c9ec0ce5c2076de5523bd6
