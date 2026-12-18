AAMBER PEGASUS DEFENDER V0.08 UNIVERSAL - ALIEN ABDUCTION TEST

Load defender_v008.bin at $B000 (3229 bytes, $0C9D). Start at $B000.
MAME debugger example: load "/your/path/defender_v008.bin",b000,c9d
Resume and use G B000. in the monitor, or your usual SI loading method.
Controls: Q up, A down, K left/thrust, L right/thrust, SPACE laser.
One stock-RAM build; direct hardware access. Other monitor versions and real
hardware are not yet confirmed. V0.07 is unchanged.

New: exact user-supplied 9x7 alien bitmap, with 16-bit shifted rows. One alien
cruises horizontally, aligns above one of two available humanoids, descends,
abducts and carries the human upward. If it reaches the top, the human is lost;
the alien respawns. Shooting it during ascent temporarily returns the human to
its original ground position on the next update. Falling/catching, mutation,
enemy bullets, multiple simultaneous enemies and score are not implemented.
If both humans are unavailable the alien patrols. Restart to reset humans.

Behavior reference: original Williams Defender source, defb6.src, routines
LANDS0, LANDSA, LANDG, LANDF, LKIL1, AFALL and SCZ00:
https://github.com/mwenge/defender/blob/master/src/defb6.src
This is an adaptation of the behavior sequence, not an exact port of the arcade
velocity/timing constants. Horizontal player acceleration, vertical speed and
controls are unchanged from V0.07. The existing provisional laser is retained.

Memory: 3229 bytes of 3584 program RAM, leaving 355 bytes for stack/workspace.
108 of 128 glyph slots as in V0.07. The abducted human shares the alien's four
reusable glyphs. Actual MAME and hardware frame rates need testing.

Rebuild: python3 build.py
Regression: python3 check_binary.py
The Python interpreter executes emitted opcodes with a simplified PCG and
keyboard model; no scan IRQ timing or real hardware emulation. Assembly is
provided as generated source. No independent external assembler verification.
