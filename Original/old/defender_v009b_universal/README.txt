AAMBER PEGASUS DEFENDER V0.09b - AUTOMATIC EXPLOSION DIAGNOSTIC
Requires expanded RAM. Load defender_v009b.bin at $9000 (5032 bytes, $13A8).
Reset MAME, then debugger: load "/your/path/defender_v009b.bin",9000,13a8
Resume, then G 9000. in the monitor.
Expected: before gameplay starts, a single slow explosion at screen position (128,96)
on an otherwise blank display; then the normal ship, terrain and lander appear.
Q/A up/down, K/L thrust left/right, SPACE laser. M directly destroys a visible lander.
Changes: assemble debris masks in RAM, allocate private PCG cells and upload entire
16-row glyphs rather than reading/modifying individual debris pixels in PCG RAM.
The same renderer is used at startup, for M and for laser hits. The startup test
uses 12 delay calls per stage. Gameplay holds stages for two updates as in V0.09a.
If startup is blank but play works, report this. If startup works but kills do not,
report whether M removes the alien and whether laser kills show any debris.
No confirmed diagnosis of the previous MAME failure. No MAME execution in this environment.
The supplied limited CPU interpreter checks the exact machine-code bytes and raster output,
but does not emulate interrupts, timing, or full PIA behavior. V0.09a remains unchanged.
Rebuild: python3 build.py; test: python3 check_binary.py.
