DEFENDER V0.05 UNIVERSAL — HUMANOID PICKUP TEST
For Aamber Pegasus, stock 4K RAM. V0.04 is unchanged.

LOAD
Extract defender_v005.bin, load at $B000 using the same method as SI/V0.04.
MAME debugger: load "/your/path/defender_v005.bin",b000,a40
Resume (F5), at monitor prompt: G B000.
Reset to exit. Raw binary, normal 16-row screen.

CONTROLS
 Q up, A down, K left thrust, L right thrust, SPACE fire.
 Release K/L to coast. Opposite direction brakes/reverses.
 If both are held, L has priority.

PICKUP TEST
 Two stationary humanoids on the low flat sections of terrain. Fly down close
 to a person and align the hull above them. Pickup is automatic; then climb
 and the person should follow beneath the hull as you fly, fire or reverse.
 Only one can be carried. No drop, rescue score, landers, or falling humans
 yet; reset to repeat the pickup. Near the bottom edge the carried figure
 can be clipped until the ship climbs. Pickup uses a provisional proximity
 threshold, not exact pixel collision. World wraps at 256 pixels.
 Acceleration, friction, maximum velocity, anchor easing and delay constants
 unchanged from V0.04; extra rendering may change actual update speed.
 Terrain redraw/composition preserves the original V0.04 atlas, using a
 compressed startup table. Laser behavior remains provisional.

MEMORY
 2624 bytes at $B000-$BA3F; 960 bytes to $BE00 including stack/workspace.
 104 allocated PCG codes (88 terrain/blank, 8 ship, 4 beam, 4 humanoids).
 No monitor calls. Universal candidate, not confirmed across all monitors.

VALIDATION
 build.py reproduces raw machine code and readable assembly. check_binary.py
 runs that machine code in a limited Python 6809 instruction interpreter with
 a modeled Pegasus PCG and keyboard. Tests check exact pixels, camera wrap,
 pickups from both facings, firing, reversing, low flight, stack bounds and
 writes. This is not MAME, an independent assembler check, or cycle-accurate
 emulation; timing, video refresh and real hardware remain unverified.
 Run both scripts with Python 3; see TEST_RESULTS.txt.
