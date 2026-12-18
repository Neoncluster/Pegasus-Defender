"""Compare actual generated code with V0.14b (sibling directory required)."""
from pathlib import Path
import runpy,random
P=Path(__file__).resolve().parent
old=runpy.run_path(str(P.parent/'defender_v014b'/'check_binary.py'))
new=runpy.run_path(str(P/'check_binary.py'))
# Both interpreters execute the bytes, with the same key inputs and initial state.
fields=['CAM','XP','YP','FACE','PHASE','VEL','FRAC','KEYS','CARRY','ARMED','RESCUES','SAFEID','LASACTIVE','LASCOL','LASY','LASDIR','H1X','H2X','H3X','H4X','H1LOST','H2LOST','H3LOST','H4LOST','OVMISS']
rng=random.Random(6809)
keys=[tuple(k for k in ('Q','A','K','L','SPACE') if rng.randrange(4)==0) for _ in range(120)]
for scenario in ('normal','crowded','explosions','rescue'):
 a=old['fresh']();b=new['fresh']()
 for c,mod in ((a,old),(b,new)):
  if scenario=='crowded':
   for k in range(4):mod['setup'](c,k,ex=30+44*k,ey=72+12*k)
  if scenario=='explosions':
   for k in range(4):mod['setup'](c,k,wait=64)
   mod['setup'](c,0,age=5,bx=66,by=80);mod['setup'](c,1,age=5,bx=186,by=105)
  if scenario=='rescue':
   for k in range(4):mod['setup'](c,k,wait=64)
   mod['setup'](c,0,fall=1,fx=166,fy=100,drop=100);mod['setup'](c,1,fall=2,fx=200,fy=112,drop=112)
 for t,k in enumerate(keys):
  a.frame(k);b.frame(k)
  assert [a.get(n) for n in fields]==[b.get(n) for n in fields],(scenario,t,'state')
  assert all(old['context'](a,i)==new['context'](b,i) for i in range(4)),(scenario,t,'context')
  assert a.pixels()==b.pixels(),(scenario,t,'pixels')
  start=new['L']['SHIPSHADOW'];assert all(b.m[start+i*16:start+(i+1)*16]==bytes(v^255 for v in b.pcg[i+1]) for i in range(12)),(scenario,t,'shadow')
 print(scenario,': 120 frames match state and full screen pixels; ship/laser shadow matches PCG.',flush=True)
# Dirty the hardware PCG and the shadow, then boot again. Check dedicated glyphs.
b=new['fresh']();b.m[new['L']['SHIPSHADOW']:new['L']['SHIPSHADOWEND']]=bytes([165])*192
for i in range(1,13):b.pcg[i][:]=bytes([85])*16
b.pc=0x9000;b.to(new['L']['MAIN']);assert b.m[new['L']['SHIPSHADOW']:new['L']['SHIPSHADOWEND']]==bytes(192);assert all(b.pcg[i]==bytes([255])*16 for i in range(1,13));print('Re-entry: dedicated PCG glyphs and shadow reset successfully.',flush=True)
