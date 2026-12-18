"""Differential audit of V0.22g's changed helpers; no display-interrupt timing model."""
from pathlib import Path
import sys,importlib.util,random
import check_binary as n
spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');o=importlib.util.module_from_spec(spec);spec.loader.exec_module(o)
r=random.Random(6809);a,b=o.fresh(),n.fresh();ats=[];bts=[]
for c,t in [(a,ats),(b,bts)]:
 w=c.w
 def watch(addr,val,w=w,t=t):
  if 0xbe00<=addr<0xc000 or 0xe200<=addr<0xe400 or 0xe600<=addr<=0xe603:t.append((addr,val&255))
  w(addr,val)
 c.w=watch
pairs=((o,a),(n,b))
def blob(m,c,name,size):return bytes(c.m[m.L[name]:m.L[name]+size])
def same(fields=()):
 assert ats==bts;ats.clear();bts.clear()
 assert a.pcg==b.pcg and a.m[0xbe00:0xc000]==b.m[0xbe00:0xc000]
 assert all(a.get(k)==b.get(k) for k in fields),[(k,a.get(k),b.get(k)) for k in fields if a.get(k)!=b.get(k)]
 assert a.s==b.s and b.minsp>=0xbbc0
# All IDs, every occupancy/lost condition, coordinate updates and register preservation.
for i in range(1,11):
 for case in range(64):
  pos=r.randrange(2048);lost=case&1;carry=i if case&2 else 0;extra=int(bool(case&4));hmap=int(bool(case&8));tmap=int(bool(case&16));newpos=r.randrange(2048)
  for m,c in pairs:
   c.set(f'H{i}X',pos);c.set(f'H{i}LOST',lost);c.set('CARRY',carry);c.set('HUMLEFT',10);c.m[m.L['EXTRACARRY']+i]=extra;c.m[m.L['HMAP']+i]=hmap;c.m[m.L['TMAP']+i]=tmap
   c.a=i;c.b=0xa5;m.invoke(c,'HGETX');assert c.d==pos and c.x==m.L[f'H{i}X']
  for fn in ('HAVAILABLE','TARGETFREE'):
   for m,c in pairs:c.a=i;m.invoke(c,fn)
   assert (a.a,a.b,a.z)==(b.a,b.b,b.z),(i,case,fn)
  for m,c in pairs:
   c.w16(m.L['HPOS'],newpos);c.a=i;c.b=0xa5;m.invoke(c,'HPLACE');assert c.get(f'H{i}X')==newpos
   c.a=i;c.b=0xa5;m.invoke(c,'HLOSE');assert c.b==0xa5 and c.get(f'H{i}LOST')==1 and c.get('HUMLEFT')==10-int(not lost)
  same()
print('640 human ID/state combinations: lookup, placement, availability, loss, B preservation exact',flush=True)
# Recreate isolated game for projectile tests. Fire enabled, collision enabled; seven slots, expired and wrapped projectiles.
a,b=o.fresh(),n.fresh();pairs=((o,a),(n,b));ats=[];bts=[]
for c,t in [(a,ats),(b,bts)]:
 w=c.w
 def watch(addr,val,w=w,t=t):
  if 0xbe00<=addr<0xc000 or 0xe200<=addr<0xe400 or 0xe600<=addr<=0xe603:t.append((addr,val&255))
  w(addr,val)
 c.w=watch
for trial in range(240):
 cam=r.randrange(2048);phase=trial%32;fire=trial%42;death=0;cool=0 if trial%3 else 255
 shots=[]
 for j in range(7):
  x=(cam+r.choice([0,1,159,166,167,255,256,2047,r.randrange(2048)]))&2047;y=r.choice([30,31,32,99,100,103,253,254,255,r.randrange(256)]);dx=r.choice([-3,3]) if j<4 else 0;dy=r.choice([-2,2]) if j<4 else 0;ttl=r.choice([0,1,2,48,96]);shots.extend([x>>8,x&255,y,dx&255,dy&255,ttl])
 # every slot can produce a direct collision, while carrying several humans
 j=trial%7
 if trial%5==0:
  x=(cam+166-(3 if j<4 else 0))&2047;shots[6*j:6*j+6]=[x>>8,x&255,100,3 if j<4 else 0,2 if j<4 else 0,10]
 for m,c in pairs:
  m.invoke(c,'BXERASE');c.set('CAM',cam);c.set('PHASE',phase);c.set('FIREIDX',fire);c.set('XP',160);c.set('YP',100);c.set('DEATH',death);c.set('SHOTCOOL',cool);c.set('LIVES',3);c.set('CARRY',1);c.set('HUMLEFT',10);c.set('EXCOUNT',2)
  for h in range(1,11):c.set(f'H{h}LOST',0);c.m[m.L['EXTRACARRY']+h]=int(h in (2,3))
  for k in range(42):m.setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
  m.setup(c,fire,ex=(cam+120)&2047,ey=88,wait=0,mutant=0);c.m[m.L['SHOTS']:m.L['SHOTS']+42]=bytes(shots)
  m.invoke(c,'SHOTSTEP');m.invoke(c,'SHOTDRAW')
 assert blob(o,a,'SHOTS',42)==blob(n,b,'SHOTS',42),(trial,'projectiles')
 same(['LIVES','DEATH','SHOTIDX','FIREIDX','CARRY','HUMLEFT','EXCOUNT','BXCOUNT','LOANCOUNT','OVMISS'])
 assert all(a.get(f'H{h}LOST')==b.get(f'H{h}LOST') for h in range(1,11))
print('240 seven-slot projectile scenarios: movement, clipping, expiry, fire, collision, carried-human loss, exact display writes',flush=True)
# TNEED exact full clear with guards; same terrain loan allocation decisions on exhaustion and after release.
c=n.fresh();start=n.L['TNEED'];c.m[start:start+128]=bytes([0xa5])*128;guards=(c.m[start-1],c.m[start+128]);c.y=0x1234;n.invoke(c,'TNCLEAR');assert c.m[start:start+128]==bytes(128) and guards==(c.m[start-1],c.m[start+128]) and c.y==0x1234
for cam in (0,1,7,63,255,1023,2047):
 for m,c in pairs:
  m.invoke(c,'BXERASE');c.set('CAM',cam);m.invoke(c,'TERRDRAW')
  for cell in range(96):
   c.x=0xbe40+cell;m.invoke(c,'OVALLOC')
   # fill beyond available overlay slots; no graphics corruption or allocation order changes
 same(['BXCOUNT','LOANCOUNT','OVMISS']);assert blob(o,a,'BXCODES',44)==blob(n,b,'BXCODES',44);assert blob(o,a,'OVCLASS',128)==blob(n,b,'OVCLASS',128);assert blob(o,a,'OVVALID',128)==blob(n,b,'OVVALID',128)
 for m,c in pairs:m.invoke(c,'BXERASE')
 same(['BXCOUNT','LOANCOUNT'])
print('128-byte clear with guard bytes; seven terrain views, 672 allocation attempts, exhaustion/release: exact ordered writes',flush=True)
