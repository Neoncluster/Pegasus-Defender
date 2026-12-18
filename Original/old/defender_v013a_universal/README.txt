DEFENDER V0.13a UNIVERSAL — VERTICAL SPEED TUNING
Load defender_v013a.bin at $9000 on a 12K expanded Aamber Pegasus.
MAME debugger: load "defender_v013a.bin",9000
Resume and enter G 9000. in the monitor (not B000).
Q up, A down, K left/thrust, L right/thrust, SPACE fire.

CHANGE FROM V0.13: Q/A now move four pixels per game update (was two).
Falling humanoids still move two pixels per update. Horizontal physics,
radar, terrain, enemies, explosions and rescue tolerances are unchanged.

RETAINED: 128 x 16 pixel scanner in top character row, miniature terrain, player,
standing/falling/carried/abducted humans, alien and viewport end markers.
The scanner updates every four game updates. It uses world coordinates;
offscreen objects remain visible on the scanner. Monochrome markers are provisional.
Playfield ceiling is y=32, Lander mutation at y=40. Debris is clipped at y=32.
The original 2048px world and flight/explosion logic are retained.
Terrain cache uses 64 physical glyphs instead of 88, with identical terrain pixels.
Radar uses $60-$6F, $70-$77 are free, $00 also unused by current allocation.
There are still two humans and one alien; multi-object renderer is next.

Binary: 8013 bytes, $9000-$AF4C inclusive. 3763 bytes of 11776-byte program
RAM region remain, including stack/monitor workspace. Direct hardware routines.
Run build.py then check_binary.py with Python 3 (no dependencies).
The Python interpreter is limited and has no IRQs, hardware video timing, or
cycle measurement. Not tested in MAME or on a physical Pegasus. Frame speed may
be lower or less consistent than V0.12; horizontal flight constants themselves unchanged.
Keep V0.13 as the proven fallback. Check radar visibility, wraparound, top
boundary, mutation and explosion overlap, and scrolling speed in MAME.
