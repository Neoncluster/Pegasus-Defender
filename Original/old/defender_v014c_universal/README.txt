DEFENDER V0.14c UNIVERSAL — TERRAIN UPLOAD TEST
Load defender_v014c.bin at $9000, execute G 9000. (12K expanded Pegasus).
Q up, A down, K left/thrust, L right/thrust, SPACE fire.
Based on V0.14b. No changes to gameplay, controls, delay, radar, terrain artwork,
world size, four enemies, four humanoids, or explosion allocation.
Changes: terrain glyph data stored as pre-inverted 16-byte bitmaps; unrolled
upload; restore the previous destination cell immediately after each upload
until the final new terrain map is committed. This reduces visible intermediate
states and avoids leaving newly assigned tiles displayed prematurely.
Binary 10425 bytes, 1351 bytes remain before stack/workspace.
Interpreter tests: existing targeted gameplay tests, 323 terrain transitions,
480 completed-frame comparisons with 014b, additional upload-window tests.
The PCG is still addressed through visible cells, so a transient can remain;
not synchronized to video refresh. No MAME or real hardware execution here.
Simultaneous explosion allocation misses remain as in 014b.
Performance.txt columns: scenario, 014b instructions/update, PCG writes/update,
then scenario, 014c instructions/update, PCG writes/update. Not MAME FPS.
The comparison scripts require the sibling defender_v014b directory.
