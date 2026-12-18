"""Compare the candidate with the prior V0.16a directory, supplied as argv[1]."""
import importlib.util, sys, random
from pathlib import Path
from check_binary import *
spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
fields=['XP','YP','FACE','KEYS','PHASE','VEL','FRAC','CAM','LASACTIVE','LASCOL','LASY','LASDIR','CARRY','ARMED','SAFEID','RESCUES','LIVES','DEATH','WAVE','WAVETIME','SHOTCOOL','FIREIDX','RESTARTARM','PBX','PBY','OVMISS']+[f'H{k}{s}' for k in range(1,11) for s in ['X','LOST']]
rng=random.Random(6809)
frames=0
for scenario in range(4):
 a=old.fresh();b=fresh()
 if scenario==1:
  for k in range(8):
   for m,c in [(old,a),(sys.modules[__name__],b)]:m.setup(c,k,ex=30+k*27,ey=72+k*12)
 if scenario==2:
  for k in range(10):
   for m,c in [(old,a),(sys.modules[__name__],b)]:m.setup(c,k,ex=200+k*160,ey=60+k*12,mutant=1)
 if scenario==3:
  for k in range(6):
   for m,c in [(old,a),(sys.modules[__name__],b)]:m.setup(c,k,wait=255,age=k+1,bx=(k*350-40)&2047,by=50+k*26,fall=k+1,fx=k*350,fy=60+k*25,drop=60+k*25)
 for t in range(100):
  keys=[('L','SPACE'),('K','Q','SPACE'),('A',),(),('Q','L'),('K','A','SPACE')][(t//17+scenario)%6]
  a.frame(keys);b.frame(keys)
  for f in fields:assert a.get(f)==b.get(f),(scenario,t,f,a.get(f),b.get(f))
  for k in range(15):assert old.context(a,k)==context(b,k),(scenario,t,k,old.context(a,k),context(b,k))
  assert a.m[old.L['SHOTS']:old.L['SHOTS']+24]==b.m[L['SHOTS']:L['SHOTS']+24],(scenario,t,'shots')
  assert a.pixels()==b.pixels(),(scenario,t,'pixels',len(a.pixels()^b.pixels()))
  frames+=1
print(frames,'frames: identical gameplay state, all 15 enemy contexts, projectile records and displayed pixels vs V0.16a')
