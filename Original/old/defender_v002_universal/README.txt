AAMBER PEGASUS DEFENDER GRAPHICS TEST V0.02 — UNIVERSAL CANDIDATE
One binary. Based on the direct PIA and PCG access in your stage36 SI source.

MAME: start your normal Pegasus machine with -debug -window, boot Monitor.
Break into debugger, load the raw binary with:
  load "/actual/path/defender_v002.bin",b000,44e
Resume (F5). At monitor prompt enter:
  G B000.
Alternatively debugger PC=b000 then resume (only after monitor boot).
Use your normal SI loading workflow if preferred. Reset to exit.

CONTROLS (same PIA key masks as SI):
 A = left (face left), S = right (face right)
 Y = up, N = down
 SPACE or M = longer thrust exhaust (hold with movement keys)
 No keys = stationary ship, animated idle exhaust.

Expected: a white left-facing Defender hull in centre of black screen.
One pixel per update per axis. Exhaust remains five raster rows high;
four temporary patterns each for idle and thrust. Eight PCG slots are
rewritten each update. This is a graphics test, not a playable game.

Binary occupies $B000-$B44D (1102 bytes), stack starts $BDFF,
uses PCG codes $01-$08 and $20. Scratch screen address $BFFF.
Uses existing monitor video scan state; no monitor calls. Intended for
stock 4K RAM and full 16-row screen. Monitor variants not yet tested.
No MAME or hardware execution performed here. Geometry tests cover
2048 direction/state/phase/alignment combinations, and all allowed
screen footprints. These are host-side tests, not CPU emulation.
May flicker due to erasing/reuploading PCG each frame; speed uncalibrated.

build.py regenerates binary and readable 6809 assembly without external
assembler. Python 3 required only if you want to rebuild; not to run.
