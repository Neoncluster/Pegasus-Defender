DEFENDER V0.14b UNIVERSAL — FOUR-ENEMY PERFORMANCE TEST
Load defender_v014b.bin at $9000 in the 12K expanded Aamber Pegasus.
MAME debugger: load "defender_v014b.bin",9000
Resume and execute G 9000. (not B000).
Q up, A down, K left/thrust, L right/thrust, SPACE fire.

V0.14b is derived from V0.14a. All four aliens, four humanoids, radar,
2048-pixel world, flight physics, rescue and shared explosion retained.
Optimisations: dedicated ship/laser glyph shadow tracks actual PCG contents
and uploads only changed scanlines; fast word-copy terrain screen map;
resident lookup pointer; unrolled word clears for sprite buffers; off-screen
falling humans skip buffer clears. The radar already skips unchanged tiles.
Software delay remains $0200; no artificial clock increase or timing change.

Binary: 9629 bytes ($9000-$B59C); 2147 bytes remain in expanded program RAM
before stack/workspace. V0.14a remains untouched.
Known limitations: two allocation misses on one of ten simultaneous-burst
frames (same as previous build); terrain destination can briefly show a
partial upload. Game timing remains tied to update workload. No new aliens
or waves yet. No MAME or physical hardware execution in these tests.

Tests: build.py, check_binary.py, check_transitions.py. compare_baseline.py
requires previous V0.14a source in a sibling defender_v014a directory.
480 completed frames matched previous state and full screen pixels, and
shadow contents matched PCG. Re-entry shadow initialisation passed.
See PERFORMANCE.txt for measured interpreter workloads, not MAME FPS.
Test speed and responsiveness, especially with several aliens/explosions.
