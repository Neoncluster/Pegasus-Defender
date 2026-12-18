"""Exact ordered screen/PIA/PCG writes and state; no display-interrupt model."""
import sys, importlib.util
from pathlib import Path
import check_binary as new
spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
for y in range(256):
 assert ((y&240)*2)==(y//16)*32
for x in range(65536):
 m=x&2047
 assert (((x+8)&2047)<264)==(m<256 or m>=2040)
print('All 256 row offsets and 65,536 wrapped visibility cases: exact',flush=True)
def prep(m,scenario):
 c=m.fresh(); trace=[]; counts={}; orig=c.w; step=c.step
 def watch(a,v):
  if 0xbe00<=a<0xc000 or 0xe200<=a<0xe400 or 0xe600<=a<=0xe603:trace.append((a,v&255))
  orig(a,v)
 def tick():
  for n in points.get(c.pc,()):counts[n]=counts.get(n,0)+1
  step()
 points={m.L['BXLOOP']:['point'],m.L['BXPIXOK']:['drawpixel'],m.L['EDONSCREEN']:['enemy'],m.L['RENDER']:['ship'],m.L['ALLDRAWLOOP']:['cull']}
 c.w=watch;c.step=tick
 if scenario in ('combat','explosions','mixed'):
  for k in range(42):m.setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
  for k in range(15):m.setup(c,k,ex=(30+k*13)%256,ey=50+(k%5)*32,wait=0,mutant=0,age=0)
  if scenario=='explosions':
   for k in range(15):m.setup(c,k,wait=255,age=2,bx=30+k*13,by=50+(k%5)*32)
   m.setup(c,20,ex=180,ey=100,wait=0,mutant=0)
  if scenario=='mixed':
   for k in range(6):m.setup(c,k,ex=(2040+k*52)%2048,ey=32+k*38,wait=0,mutant=k,age=0)
   m.setup(c,6,wait=255,fall=1,fx=2045,fy=190,drop=220)
 return c,trace,counts
fields=['CAM','XP','YP','FACE','VEL','FRAC','PHASE','LIVES','DEATH','WAVE','WAVETIME','SPACEWORLD','HUMLEFT','CARRY','EXCOUNT','BOMBS','BXCOUNT','LOANCOUNT','OVMISS','LASACTIVE']
for scenario in ('idle','scroll','combat','explosions','mixed'):
 a,at,ac=prep(old,scenario);b,bt,bc=prep(new,scenario);a0,b0=a.steps,b.steps
 for t in range(24):
  keys=() if scenario=='idle' else ('L','SPACE') if scenario!='mixed' or t%12<6 else ('K','Q','SPACE')
  for c in (a,b):c.set('SHOTCOOL',255);c.frame(keys)
  assert at==bt,(scenario,t,'hardware write difference');at.clear();bt.clear()
  assert a.pixels()==b.pixels(),(scenario,t,'pixel difference')
  assert all(a.get(n)==b.get(n) for n in fields),(scenario,t,'state difference')
  assert all(old.context(a,k)==new.context(b,k) for k in range(42)),(scenario,t,'enemy difference')
  assert b.minsp>=0xbbc0
  assert a.m[old.L['SCOREDIGITS']:old.L['SCOREDIGITS']+6]==b.m[new.L['SCOREDIGITS']:new.L['SCOREDIGITS']+6]
 assert ac==bc,(scenario,ac,bc)
 print(scenario,'24 exact hardware write sequences and full frames; instructions',a.steps-a0,b.steps-b0,'path counts',ac,flush=True)
