from check_binary import *
def score(c):return int(''.join(str(n) for n in c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6]))
def check_display(c):
 from check_hud import FONT
 digits=f'{score(c):06}'
 expected={(6*k+x+1,11+y) for k,d in enumerate(digits) for y,row in enumerate(FONT[int(d)]) for x,v in enumerate(row) if v=='1'}
 assert {(x,y) for x,y in c.pixels() if x<38 and 11<=y<18}==expected

def dead(c):
 for k in range(42):setup(c,k,wait=255)
 # Keep a scheduled enemy to test the normal HUD rather than the new full-screen bonus page.
 setup(c,10,wait=200)
# Score arithmetic and carry, rollover and register preservation.
c=fresh()
for value in (0,90,990,9990,99990,999990,999999):
 for a in (15,25,50):
  c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6]=bytes(map(int,f'{value:06}'));c.a=a;c.b=77;c.x=0x1234;invoke(c,'ADDSCORE');assert score(c)==(value+a*10)%1000000;assert (c.a,c.b,c.x)==(a,77,0x1234)
print('Decimal scoring and carry through six digits, register preservation: PASS')
c=fresh();dead(c)
for k,t,pts in [(0,0,150),(1,1,150),(15,2,250)]:
 old=score(c);setup(c,k,ex=140,ey=102,wait=0,mutant=t);c.set('LASACTIVE',1);c.set('LASCOL',17);c.set('LASY',104);invoke(c,'ALLHIT');assert score(c)==old+pts and context(c,k)[3]==255
 invoke(c,'ALLHIT');assert score(c)==old+pts
print('Laser scoring 150/150/250 and no repeated kill award: PASS')
c=fresh();dead(c);setup(c,0,ex=100,ey=80,wait=0);setup(c,15,ex=120,ey=80,wait=0,mutant=2);c.set('KEYS',64);invoke(c,'SMARTBOMB');assert score(c)==400;invoke(c,'SMARTBOMB');assert score(c)==400
print('Smart bomb scores each killed craft once: PASS')
c=fresh();dead(c);setup(c,0,fall=1,fx=166,fy=100,drop=100);c.frame();assert score(c)==500 and c.get('CARRY')==1;check_display(c);c.set('YP',234);c.frame(('A',));assert score(c)==1000 and c.get('CARRY')==0;check_display(c);c.frame(('A',));assert score(c)==1000
c=fresh();dead(c);setup(c,0,fall=1,fx=166,fy=240,drop=230);c.frame();assert score(c)==250 and not c.get('H1LOST');c.frame();assert score(c)==250
c=fresh();dead(c);setup(c,0,fall=1,fx=166,fy=240,drop=100);c.frame();assert score(c)==0 and c.get('H1LOST') and c.get('HUMLEFT')==9
c=fresh();dead(c);c.set('CAM',0);c.set('XP',106);c.set('YP',238);c.frame();assert c.get('CARRY')==1 and score(c)==0;c.set('YP',200);c.frame();c.set('YP',234);c.frame(('A',));assert c.get('CARRY')==0 and score(c)==0
print('Catch +500, safe delivery +500, safe low fall +250, fatal fall 0; ground pickup cannot farm points: PASS')
c=fresh();dead(c);c.frame()
for k in range(1,10):c.a=k;invoke(c,'HLOSE');invoke(c,'HLOSE')
assert c.get('HUMLEFT')==1;invoke(c,'PLANETCHECK');assert not c.get('SPACEWORLD')
setup(c,0,wait=0,ex=60,ey=100);setup(c,1,wait=96,ex=900,ey=100);setup(c,15,wait=0,mutant=2,ex=600,ey=100);c.a=10;invoke(c,'HLOSE');c.pc=L['MAIN'];c.set('PHASE',1);c.frame();check(c);assert c.get('SPACEWORLD') and c.get('HUMLEFT')==0 and context(c,0)[6]==context(c,1)[6]==1 and context(c,15)[6]==2 and context(c,2)[3]==255
assert c.m[L['TSCREEN']:L['TSCREENEND']]==bytes([32])*64
# Radar excludes the terrain line but preserves bracket and active markers.
for cam in (0,31,511,1023,2047):
 c.set('CAM',cam);invoke(c,'RADAR');offset=(cam//16-56)%128
 rp=set()
 def mark(wx,y):rp.add((((wx&2047)//16-offset)%128,y))
 for dx in (6,22):
  for y in (c.get('YP')//16-1,c.get('YP')//16-2):mark(cam+c.get('XP')+dx,y)
 for e in [context(c,k) for k in range(42)]:
  if not e[3]:
   x=e[0]*256+e[1];y=e[2]//16-1;mark(x+4,y)
   if e[6]==1:mark(x+20,y)
 rp={(x,y+3) for x,y in rp}
 rp|={(x,1) for x in range(128)}|{(x,y) for x in (0,127) for y in range(2,22)}|{(x,22) for x in range(128)}
 rp|={(x,y) for x in range(56,72) for y in (3,20)}|{(x,y) for x in (56,71) for y in (4,19)}
 actual={(x-64,y) for x,y in c.pixels() if 64<=x<192 and y<32};assert actual==rp,(cam,actual-rp,rp-actual)
 c.pc=L['MAIN'];c.frame(('L',));check(c)
invoke(c,'ENEMYINIT');assert all(context(c,k)[6]==1 for k in range(15)) and all(context(c,k)[6]==2 for k in range(15,18))
c.pc=L['START'];c.to(L['MAIN']);assert not c.get('SPACEWORLD') and c.get('HUMLEFT')==10 and score(c)==0 and all(context(c,k)[6]==0 for k in range(15));c.frame();check(c)
print('Last-human transition, pending/active Lander mutation, Bomber retained, blank world and radar terrain, next wave space mode, new game reset: PASS')
