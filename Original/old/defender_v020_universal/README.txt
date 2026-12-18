DEFENDER V0.20 UNIVERSAL — speed and gameplay refinement
Aamber Pegasus with 28K expanded RAM. Load AND execute at $5000.
MAME debugger: load /Users/philip/Pegasus/DEFENDER/defender_v020.bin,5000
Monitor: G 5000.
Q up, A down, K left/thrust, L right/thrust, SPACE fire/restart,
M smart bomb, H hyperspace (one press; provisional 1-in-8 fatal risk).

Changes from V0.19:
- Ship horizontal maximum speed 7 pixels/update (was 4), acceleration
  2 quarter-pixels/update (was 1). Baiter stays at 5 pixels/update.
- Skip inactive enemy contexts without loading/saving them. Skip inactive
  laser-hit pass. Fixed delay reduced from 512 to 64 loop iterations.
- Shift terrain lookup base once, unroll four tiles per iteration; seven
  repeated table entries protect the wrap. Original terrain geometry and
  radar unchanged. 40-pixel tapered single laser retained.
- Catch and carry up to ten humans; additional passengers rendered beside
  primary human. Each catch and safe delivery earns 500 independently.
  Group delivered together on descent; ship death loses all passengers.
- Small expanding four-pixel human explosion on laser hit or fatal fall;
  one active human burst (latest event wins). Existing local 250/500
  bonus graphics also show one active event at a time.
- End-of-wave summary adds HUM 00–10 alongside existing survival bonus.
- All six aliens, score, extra lives, bombs, hyperspace, wave progression,
  planet loss/restoration, game over and restart retained.

Instruction-count benchmark, same test harness/settings (not actual FPS):
                    V0.19       V0.20
Idle                 8190        6513
Thrust              11290       10789
Thrust + fire       13372       12020
Vertical             8261        6584
Crowded + fire      15195       13435
Faster scrolling increases PCG writes in the benchmark, so these counts
are not a guarantee of proportional real-time improvement. MAME and
physical Pegasus timing/playability have not been measured. Crowded
frames can still exhaust the 44 dynamic overlay slots and omit pixels.

Binary 26448 bytes, $5000-$B74F inclusive, 882 bytes larger than V0.19.
Observed low stack $BBFB in 29-enemy smart-bomb stress; 1195 bytes above
first free byte $B750. Observed margin, not a formal stack bound.
14/14 machine-code interpreter regression suites passed, including ten
simultaneous rescues, individual scores, death, exact human burst and
survivor graphics, 7 vs 5 cruise speed, and previous rendering tests.
Build.py verifies all 2048 terrain camera positions and keyboard mapping.
No emulator/hardware execution. Keep V0.19 as rollback.
Rebuild using python3 build.py; listing included, not independently
assembled with LWASM. Run each check_*.py separately. Benchmark:
python3 benchmark.py .
SHA256: 4d5fa915b92455d32df353f2ff37819e8d5ee63697e39751c951670484721693
