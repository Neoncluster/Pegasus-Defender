"""Compare exact release and candidate pixels, game state, and instruction counts.
Usage: python compare_speed.py /path/to/defender_v021c_x_test
Neither the instruction interpreter nor these counts model display interrupts or CPU cycles.
"""
import sys, importlib.util, hashlib
from pathlib import Path
from check_binary import fresh,setup,context,L,check,invoke,binary
spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
import check_binary as new
fields=['CAM','XP','YP','FACE','VEL','FRAC','PHASE','LIVES','DEATH','WAVE','WAVETIME','SPACEWORLD','HUMLEFT','CARRY','EXCOUNT','BOMBS','BXCOUNT','LOANCOUNT','OVMISS','LASACTIVE']
for scenario in ('scroll','combat','explosions','reversal'):
 a,b=old.fresh(),new.fresh()
 for m,c in [(old,a),(new,b)]:
  if scenario in ('combat','explosions'):
   for k in range(42):m.setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
   for k in range(15):m.setup(c,k,ex=(30+k*13)%256,ey=50+(k%5)*32,wait=0,mutant=0,age=0)
   if scenario=='explosions':
    for k in range(15):m.setup(c,k,wait=255,age=2,bx=30+k*13,by=50+(k%5)*32)
    m.setup(c,20,ex=180,ey=100,wait=0,mutant=0)
 start=(a.steps,b.steps)
 for t in range(48):
  keys=('L','SPACE') if scenario!='reversal' or t%16<8 else ('K','Q','SPACE')
  for c in (a,b):c.set('SHOTCOOL',255);c.frame(keys)
  assert a.pixels()==b.pixels(),(scenario,t,'pixel difference')
  assert all(a.get(n)==b.get(n) for n in fields),(scenario,t,'state difference')
  assert all(old.context(a,k)==new.context(b,k) for k in range(42)),(scenario,t,'enemy difference')
  assert a.m[old.L['SCOREDIGITS']:old.L['SCOREDIGITS']+6]==b.m[new.L['SCOREDIGITS']:new.L['SCOREDIGITS']+6]
  assert b.minsp>=0xbbc0
 print(scenario, '48 identical full frames and game states; instructions',a.steps-start[0],b.steps-start[1])
# Exercise both new clear paths directly, checking no overrun and register restoration.
c=fresh(); addr=L['BUFFER']; c.x=0x1234;c.y=0x4567;c.u=0x6789
for n in (64,128):
 c.m[addr:addr+128]=bytes([0xa5])*128; before=(c.m[addr-1],c.m[addr+128]);c.y=0x4567;c.u=0x6789
 invoke(c,'CLEARBUF'+str(n));assert c.m[addr:addr+n]==bytes(n);assert c.m[addr+n:addr+128]==bytes([0xa5])*(128-n);assert before==(c.m[addr-1],c.m[addr+128]);assert (c.x,c.y,c.u,c.d)==(addr+n,0x4567,0x6789,0)
print('64/128 byte clears exact, adjacent bytes and Y/U preserved: PASS')
