DEFENDER V0.20k UNIVERSAL — HUD clean-up and game over alignment
Aamber Pegasus expanded RAM. Load and execute defender_v020k.bin at $5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Changes from V0.20j:
- GAME OVER moved one character (8 pixels) right; same native font.
- Score and lives inset 2 pixels from left edge, glyphs unchanged.
- Wave indicator moved 2 character cells (16 pixels) right, closer to centre
  of the right HUD panel.
- Two-pixel interruptions on either side of the top radar reticule,
  preserving the original 16x3 bracket and underlying terrain/markers.
- Divider at scanline 17, bonus screen, gameplay and timing unchanged.
- 26,171 bytes (+16). No additional UDGs; 44 maximum overlay slots.
- Both previous and revised HUD SVGs included as editable native-pixel vectors.

11 targeted machine-code simulation test suites passed; see logs.
Existing 18-explosion stress case still exceeds overlay budget (no unexpected
pixels or stack collision; low stack $BBFB). No MAME/hardware testing.
Rebuild with python3 build.py.
