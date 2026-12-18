DEFENDER V0.20d UNIVERSAL — arcade bonus screen refinements
Aamber Pegasus expanded RAM. Load and execute at $5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Changes from V0.20c:
- Native 5–7 pixel wide, 7–8 row glyph patterns sampled from the supplied
  Defender sprite sheet, centered within one 8x16 UDG per character.
  A–Z and 0–9 reusable font binary and mapping included.
- Preserves the V0.20c human silhouette on the bonus screen.
- Human icons reveal every 3 hold ticks, then 100 full hold ticks after
  the final human (or 100 ticks with zero survivors). 5000 delay-loop
  iterations per tick, approximately 0.12 s per human and 4 s final hold
  at a nominal uninterrupted 1 MHz CPU. Actual MAME/hardware timing unverified.
- No repeated UDG writes during hold. Only new human cells and count update.
- Bonus score still awarded once on leaving summary, as in V0.20c.
- No changes to flight, terrain, scoring rules, alien or collision behavior.
  The original arcade collision behavior was investigated separately;
  this build does not change collision handling.

16/16 machine-code regression suites passed, including 55 survivor/rate
combinations and five full summary transitions with no UDG writes during hold.
Limited 6809 interpreter, not MAME or physical hardware validation.
Keep V0.20c as fallback. Rebuild with python3 build.py.
