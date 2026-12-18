"""Differential tests for blank lower tiles, clipping and human-map loop."""
from pathlib import Path
import sys, importlib.util, random
import check_binary as n
spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');o=importlib.util.module_from_spec(spec);spec.loader.exec_module(o)
def watch(m):
 c=m.fresh(); t=[]; w=c.w
 def log(a,v):
  if 0xbe00<=a<0xc000 or 0xe200<=a<0xe400 or 0xe600<=a<=0xe603:t.append((a,v&255))
  w(a,v)
 c.w=log;return c,t
a,at=watch(o);b,bt=watch(n);count=0
for typ in range(6):
 for y in list(range(64,80))+[32,239,240,248,255]:
  for x in (2042,0,7,8,80,247,248,255):
   for abduct in (0,1):
    for m,c in ((o,a),(n,b)):
     m.invoke(c,'BXERASE');c.set('CAM',0);c.set('EX',x);c.set('EY',y);c.set('EMUT',typ);c.set('EABDUCT',abduct);c.set('EWAIT',0);m.invoke(c,'EDRAW')
    assert at==bt,(typ,y,x,abduct,'writes');at.clear();bt.clear();assert a.pcg==b.pcg and a.m[0xbe00:0xc000]==b.m[0xbe00:0xc000],(typ,y,x,abduct,'pixels');count+=1
print(count,'alien renders: exact ordered hardware writes, all six types, all vertical alignments, screen edges, carried human',flush=True)
count=0
for y in list(range(64,80))+[32,239,240,248,255]:
 for x in (2042,0,7,8,80,247,248,255):
  for m,c in ((o,a),(n,b)):
   m.invoke(c,'BXERASE');c.set('CAM',0);c.set('FX',x);c.set('FY',y);c.set('FALLID',1);m.invoke(c,'FDRAW')
  assert at==bt,(y,x,'writes');at.clear();bt.clear();assert a.pcg==b.pcg and a.m[0xbe00:0xc000]==b.m[0xbe00:0xc000];count+=1
print(count,'falling human renders identical',flush=True)
r=random.Random(22)
for i in range(100):
 for k in range(42):
  vals={key:r.randrange(11) if r.randrange(4)==0 else 0 for key in ('target','abduct','fall')}
  for m,c in ((o,a),(n,b)):m.setup(c,k,**vals)
 for m,c in ((o,a),(n,b)):m.invoke(c,'BUILDHMAP')
 assert a.m[o.L['HMAP']:o.L['TMAP']+11]==b.m[n.L['HMAP']:n.L['TMAP']+11]
print('100 random human-map rebuilds identical',flush=True)
