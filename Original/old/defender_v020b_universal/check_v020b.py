from check_binary import *
def isolated():
 c=fresh()
 for k in range(42):setup(c,k,wait=255,age=0,abduct=0,fall=0,target=0)
 c.set('SHOTCOOL',255);return c
def score(c):return int(''.join(map(str,c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6])))
c=isolated()
for v in range(-28,29):
 for frac in range(4):
  for phase in range(4):
   c.set('VEL',v);c.set('FRAC',frac);c.set('CAM',800);c.set('KEYS',0);c.set('PHASE',phase);invoke(c,'MOVE')
   drag=1;expect=max(v-drag,0) if v>=0 else min(v+drag,0)
   assert signed(c.get('VEL'))==expect,(v,frac,phase)
   assert c.get('CAM')==800+(expect+frac)//4
   assert c.get('FRAC')==(expect+frac)%4
print('912 combinations of signed braking, fractional position and phase: PASS')
for sign in (-1,1):
 c=isolated();c.set('VEL',28*sign);c.set('FRAC',0);c.set('CAM',800);c.set('KEYS',0)
 for t in range(28):
  c.set('PHASE',t);invoke(c,'MOVE')
  if t<27:assert c.get('VEL')
 assert not c.get('VEL');assert 94<=abs(c.get('CAM')-800)<=95
 dist=c.get('CAM')-800
 for _ in range(20):invoke(c,'MOVE')
 assert c.get('CAM')==800+dist
 c.set('VEL',28*sign);c.set('KEYS',17 if sign==1 else 18)
 for _ in range(7):invoke(c,'MOVE')
 assert not c.get('VEL')
 for _ in range(14):invoke(c,'MOVE')
 assert signed(c.get('VEL'))==-28*sign
print('Full-speed braking in 28 updates, opposite thrust reversal in 7 to zero, unchanged max speed: PASS')
c=isolated();c.set('XP',80);c.set('FACE',1);c.set('YP',100);setup(c,0,ex=120,ey=100,wait=0);setup(c,41,ex=20,ey=130,wait=0,mutant=5);c.set('LASACTIVE',1);c.set('LASDIR',1);c.set('LASCOL',11);c.set('LASY',104)
for slot in (0,4):
 a=L['SHOTS']+6*slot;c.w16(a,220);c.m[a+2:a+6]=bytes([160,3 if slot==0 else 0,0,80])
c.pc=L['MAIN'];c.frame();check(c)
assert context(c,0)[3]==255 and context(c,41)[3]==255,(context(c,0),context(c,41))
assert c.get('BAITCLOCK')==255 and score(c)==150 and all(not c.m[L['SHOTS']+6*k+5] for k in range(7))
for t in range(40):
 c.frame();check(c)
 if c.get('WAVETIME'):break
assert c.get('WAVETIME')==1
cam=c.get('CAM');yp=c.get('YP');lives=c.get('LIVES');bombs=c.get('BOMBS');n=score(c)
for t in range(190):
 c.frame(('L','Q','SPACE','M','H'));check(c)
 assert context(c,41)[3]==255 and c.get('CAM')==cam and c.get('YP')==yp and c.get('LIVES')==lives and c.get('BOMBS')==bombs and score(c)==n
c.frame();assert c.get('WAVE')==2 and c.get('WAVETIME')==0 and c.get('BAITCLOCK')==0 and score(c)==1150
print('Last Lander laser kill retires Baiter without points; clears shots/mines; 191-update frozen summary and correct next-wave bonus: PASS')
c=isolated();setup(c,1,wait=12);setup(c,41,wait=0,mutant=5);invoke(c,'WAVEQUIET');assert context(c,41)[3]==0 and c.get('BAITCLOCK')!=255
setup(c,1,wait=255);setup(c,41,wait=1);invoke(c,'WAVEQUIET');assert context(c,41)[3]==255
print('Pending required enemy prevents premature clear; pending Baiter cancels at wave clear: PASS')
# A last-wave rescue must be delivered before the pause locks controls.
c=isolated();setup(c,0,fall=1,fx=166,fy=100,drop=100);c.frame();check(c);assert c.get('CARRY')==1 and c.get('WAVETIME')==0
c.set('YP',234);c.frame(('A',));check(c);assert c.get('CARRY')==0 and c.get('WAVETIME')==1 and score(c)==1000
print('Wave-end rescue can be safely delivered before summary freezes controls: PASS')
