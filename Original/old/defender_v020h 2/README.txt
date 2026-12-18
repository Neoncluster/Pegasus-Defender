DEFENDER V0.20g UNIVERSAL — bonus spacing refinement
Aamber Pegasus expanded RAM. Load and execute at $5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace.

Changes from V0.20f:
- Move BONUS X, HUMANS count and human sprite row up one character row (16 pixels).
- COMPLETED to BONUS baseline gap: 64 -> 48 pixels.
- ATTACK WAVE, COMPLETED, GAME OVER, native font and 3x8 humans unchanged.
- Sequential reveal every three ticks and 100-tick final hold unchanged.
- Exactly six binary bytes changed, in four bonus-screen address operands.
- Binary size unchanged: 26059 bytes.

Targeted machine-code simulation: check_v020e.py, check_v020f.py and
check_summary.py rerun successfully for V0.20g. Other logs are inherited
from V0.20f, not new test runs. No MAME or hardware testing performed.
Rebuild with python3 build.py.
