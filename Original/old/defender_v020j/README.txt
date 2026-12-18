DEFENDER V0.20j UNIVERSAL — HUD and bonus alignment refinement
Aamber Pegasus expanded RAM. Load and execute at $5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Changes from V0.20i:
- Move the full-width HUD divider from scanline 15 to 17, leaving scanline
  16 black so that the original bottom reticule remains distinguishable.
  The radar's top and side lines stay in place. The terrain/markers and
  reticule remain unchanged. Monochrome terrain may still touch the reticule.
- Use the same reserved UDG $5F for the relocated divider in the second
  character row. Overlay background merge recognizes this glyph.
- Shift the entire wave-completion display 8 pixels right (one character),
  including all numbers and native human sprites. No timing change.
- No changes to flight, scoring, weapons, enemy AI or bonus timing.
- 26,155 bytes (25 fewer). Same UDG budget: 33 dedicated overlays plus 11
  borrowable terrain slots, 44 maximum. Stress-test stack low $BBFB.

11 targeted machine-code simulation suites passed, including 132 radar
positions, 160 HUD combinations, 77 wave/count combinations, 44 overlay
allocations, 323 terrain transitions, wave restore and game over/restart.
The heavy 18-explosion stress case still exceeds the overlay budget, as before.
Not tested in MAME or on physical hardware. Previews from machine-code simulator.
Rebuild with python3 build.py. Load defender_v020j.bin at $5000 and execute there.
