"""Differential live-damage and context-save tests against V0.22e."""
import importlib.util,sys,random
from pathlib import Path
import check_binary as n
spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');o=importlib.util.module_from_spec(spec);spec.loader.exec_module(o)
r=random.Random(6809);a,b=o.fresh(),n.fresh();fields=['LIVES','DEATH','SHOTCOOL','EINDEX','BOMBS','HUMLEFT','CARRY','EXCOUNT','SCOREDIRTY','SPACEWORLD']
for test in range(180):
 # include forced contact and misses, all six alien types and all 42 slots
 for m,c in ((o,a),(n,b)):
  m.invoke(c,'BXERASE');c.set('LIVES',3);c.set('DEATH',0);c.set('SHOTCOOL',0);c.set('CAM',0);c.set('XP',160);c.set('YP',100);c.set('CARRY',0)
  for k in range(42):m.setup(c,k,ex=1000,ey=200,wait=255,age=0,fall=0,abduct=0,target=0,mutant=0)
 k=test%42;typ=test%6;x=160 if test%3==0 else 180 if test%3==1 else 1000;y=100 if test%4!=0 else 150
 for m,c in ((o,a),(n,b)):
  m.setup(c,k,ex=x,ey=y,wait=0,mutant=typ);m.invoke(c,'DAMAGE')
 assert all(a.get(f)==b.get(f) for f in fields),(test,'state')
 assert all(o.context(a,k)==n.context(b,k) for k in range(42)),(test,'context')
 assert a.pcg==b.pcg and a.m[0xbe00:0xc000]==b.m[0xbe00:0xc000],(test,'display')
 assert a.m[o.L['SCOREDIGITS']:o.L['SCOREDIGITS']+6]==b.m[n.L['SCOREDIGITS']:n.L['SCOREDIGITS']+6]
 assert a.s==b.s and b.minsp>=0xbbc0
print('180 forced collision cases (including misses), all context slots and six alien types: exact state and display')
