AAMBER PEGASUS DEFENDER V0.10 UNIVERSAL - HUMANOID RESCUE TEST

Based on V0.09, confirmed working by the user in MAME. Requires expanded
12K Pegasus RAM. Load defender_v010.bin at $9000 (5043 bytes, $13B3),
occupying $9000-$A3B2 inclusive. MAME debugger:
  load "/your/path/defender_v010.bin",9000
Resume and enter G 9000. in the monitor. Do not execute at $B000.
Controls: Q up, A down, K left/thrust, L right/thrust, SPACE laser.

Shoot a Lander while it is carrying a person. The person falls. Fly under
or close to the falling figure to catch it, then descend with A to return
it safely to the ground. A ground pickup must first climb clear before it
can be delivered. A person dropped from close to the ground can survive;
a higher uncaught fall is fatal. Delivered people remain at their new
world X position, at their original ground depth. Rescue count is internal
only; no score display yet. Falling speed, catch tolerance and safe-drop
height are provisional, not calibrated to the original arcade game.

V0.09 hull, flight constants, explosion fragment positions and animation
stages retained. Falling humans reuse the two standing glyphs belonging to
that human plus two extra glyph slots. One active Lander, one falling human
and one explosion at a time. Landers still do not become Mutants at the
ceiling. Other enemy types, simultaneous explosions, player ship death,
radar, score display and sound are not yet implemented.

Rebuild: python3 build.py
Regression: python3 check_binary.py
Generated assembly, binary, and test reports included. Tests execute the
machine code in a limited Python 6809 / Pegasus PCG model. This does not
model scan interrupts or cycle timing and is not an independent assembler
verification. V0.10 has not been run in MAME or on actual hardware here.
V0.09 remains the confirmed working fallback. ROM packaging is a later task.
