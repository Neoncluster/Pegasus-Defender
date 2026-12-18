DEFENDER V0.03 — FLIGHT AND TERRAIN TEST — AAMBER PEGASUS
One universal candidate, stock 4K RAM. V0.02 unchanged.

Extract defender_v003.bin. Load at $B000 using your usual SI or V0.02 method.
MAME debugger command:
  load "/your/path/defender_v003.bin",b000,b88
Resume (F5), then at monitor prompt: G B000.
Reset to exit. Requires standard 16-row monitor display.

CONTROLS
 A = face left; S = face right (select direction, not direct horizontal movement)
 SPACE or M = thrust in facing direction
 Y = up; N = down
 Release thrust = coast, then gradual stop
 Hold opposite direction and thrust to brake and accelerate the other way.

WHAT TO LOOK FOR
 Initially stationary terrain, with idle exhaust. Hold thrust: terrain should
 accelerate smoothly in the opposite direction, up to 4 pixels per update.
 Release: landscape should continue moving and gradually stop. Change facing:
 hull turns and eases to the trailing side of screen. Velocity is preserved.
 The bottom-right cell is now part of the terrain, not a PCG upload scratch cell.
 Ship cannot enter terrain rows yet; no collision, enemies, laser or radar.
 Terrain is intentionally simple, repeating every 128 pixels. Flight constants
 are provisional, not matched to arcade timing. Frame rate is uncalibrated.

IMPLEMENTATION
 Uses direct PCG and PIA access from the working V0.02 / SI approach.
 Preloads 87 nonblank terrain glyphs, plus shared blank and 8 dynamic ship glyphs
 (96 total of 128). Terrain uses only screen code changes during flight.
 Program $B000-$BB87, 2952 bytes. 632 bytes to $BE00, including stack space.
 Stack starts $BDFF. No monitor subroutine calls. This is a stock RAM candidate.

VALIDATION
 Host-side checks: 2048 ship geometry cases; 31104 footprint cases;
 128 complete terrain views; 16896 fixed-point arithmetic cases.
 These are reference calculations, NOT execution of the assembled machine code.
 No MAME execution or independent assembler check performed by author.
 build.py generates both raw machine code and readable assembly. Python 3
 needed only for rebuilding. Source included for review.
