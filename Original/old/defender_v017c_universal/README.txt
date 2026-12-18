DEFENDER V0.17c UNIVERSAL — smart bombs and improved Bomber motion
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v017c.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart, M smart bomb.

Based on playtested V0.17b. Single 40-pixel tapered laser and firing speed,
HUD, radar, terrain protection, 15 Landers, 10 initial humans, one Bomber
in wave one and three in subsequent waves retained. No score changes.

M: three bombs at game start. One per press, release before next bomb.
Full white flash using inverse blank character, saving and restoring the
512 screen bytes on stack; no PCG alteration or additional UDG. Short
busy-wait holds the white display. Actual flash duration and visibility
require MAME/hardware playtesting. All currently visible active craft
are killed via shared explosion routine, abducted humans are released
as falling rescue targets, visible mines/bullets removed. Offscreen and
pending enemies/hazards remain. Radar refresh forced and HUD decremented.
Extreme simultaneous explosions can run out of glyphs; some debris is
omitted (18-craft stress: 1636 failed requests, 45 peak glyphs). All kills
and explosion timers still execute. Mines/bullets are cleared rather
than given individual explosion animations. No bomb activation when dead.

Bomber AI adapted from Williams defb6.src TIEST/TIE, not cycle-exact:
https://github.com/mwenge/defender/blob/master/src/defb6.src#L976-L1148
Constant horizontal 2 pixels/update, squad direction alternates by wave.
Independent signed 1/16-pixel vertical velocity and fraction, deterministic
LFSR random acceleration, damping, steer away within 16 pixels of player's
altitude and toward player at 32+ pixels when on screen; cruise toward
Y=96 with deadband offscreen; wrap between Y=32 and Y=244. Existing mine
cadence, three slots, animation and 96-update expiry retained. No new art.
M mapping verified against MAME src/mame/ausnz/pegasus.cpp KEY.5 bit 0x20.

Four context passes changed from unrolled calls to compact indexed loops.
Binary 26877 bytes, $5000-$B8FC inclusive, 275 bytes smaller than V0.17b.
1283 bytes to screen RAM including stack. Smart bomb stress low SP $BBFB,
766 bytes clearance to binary end. 240 normal all-enemy stress updates:
low SP $BDEC, peak UDG 45, 278 failed requests, no unexpected final pixels.
Not a formal maximum stack bound. No real video-refresh simulation.
Normal instruction-count benchmark +1.5–3.4% vs prior recorded V0.17b.
Not measured frame rates; activation itself briefly pauses gameplay.

Rebuild: python3 build.py
Tests: run each check_*.py with Python 3 (11 suites). Logs included.
Benchmark: python3 benchmark.py .
No independent assembler or MAME/hardware execution performed.
Keep V0.17b as fallback.
