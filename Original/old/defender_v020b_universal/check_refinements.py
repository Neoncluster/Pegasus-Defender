from check_binary import *

def score(c):return int(''.join(map(str,c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6])))
def isolated():
 c=fresh()
 for k in range(42):setup(c,k,wait=255,age=0,abduct=0,fall=0,target=0)
 c.set('SHOTCOOL',255);return c
# Catch all ten at once (actual FCATCH loop); all survive and are unavailable for abduction.
c=isolated();c.set('XP',112);c.set('YP',100)
for k in range(10):setup(c,k,fall=k+1,fx=120,fy=106,drop=80)
invoke(c,'BUILDHMAP');invoke(c,'PLAYERPICKUP');assert c.get('CARRY')==1 and c.get('EXCOUNT')==9 and score(c)==5000
assert all(context(c,k)[11]==0 for k in range(10));assert c.get('HUMLEFT')==10
for h in range(1,11):c.a=h;invoke(c,'HAVAILABLE');assert c.a==0
# Draw the group, with no duplicate ground humans, and check against full reference.
c.pc=L['MAIN'];c.frame();check(c)
# Deliver entire group once, including score threshold. Primary is odd id => y236.
c.set('YP',244);c.set('KEYS',8);invoke(c,'PLAYERPICKUP');assert c.get('CARRY')==0 and c.get('EXCOUNT')==0 and score(c)==10000 and c.get('HUMLEFT')==10
assert c.get('LIVES')==4 and c.get('BOMBS')==4;assert len({c.get(f'H{k}X') for k in range(1,11)})==10
invoke(c,'BUILDHMAP');invoke(c,'PLAYERPICKUP');assert score(c)==10000
print('Ten simultaneous catches, group rendering, safe delivery, individual 500+500 awards and extra life: PASS')
# All passengers lost once on ship destruction, then planet transitions.
c=isolated();c.set('XP',112);c.set('YP',100)
for k in range(3):setup(c,k,fall=k+1,fx=120,fy=106,drop=80)
invoke(c,'PLAYERPICKUP');c.set('SHOTCOOL',0);invoke(c,'PLAYERHIT');assert c.get('HUMLEFT')==7 and not c.get('CARRY') and not c.get('EXCOUNT')
assert all(c.get(f'H{k}LOST') for k in range(1,4));invoke(c,'PLAYERHIT');assert c.get('HUMLEFT')==7
print('All carried humans lost once on ship destruction: PASS')
# Human explosion at the actual hit location and safe cleanup, no extra points.
c=isolated();setup(c,0,fall=1,fx=112,fy=100,drop=80);invoke(c,'BUILDHMAP');c.set('LASACTIVE',1);c.set('LASCOL',13);c.set('LASY',102);invoke(c,'HUMANHIT');assert c.get('HBT')==8 and c.r16(L['HBX'])==112 and c.get('HBY')==100
for t in range(8):
 invoke(c,'BXERASE');invoke(c,'HUMBURST');a={(x,y) for x,y in c.pixels() if 32<=y<224};d=(t+1)//2+1;expect={(112+dx*d,100+dy*d) for dx in (-1,1) for dy in (-1,1)} if t<7 else set();assert a==expect,(t,a,expect)
assert score(c)==0
c=isolated();setup(c,0,fall=1,fx=112,fy=241,drop=80);invoke(c,'ALLFSTEP');assert c.get('HBT')==8 and c.get('H1LOST') and c.get('HBY')==242
print('Shot and fatal-fall human bursts, exact particle positions and expiry: PASS')
# Wave summary all counts and bonus tiers, independent raster oracle.
for wave in range(1,6):
 for count in range(11):
  c=isolated();c.set('WAVETIME',1);c.set('WAVE',wave);c.set('HUMLEFT',count);invoke(c,'WAVESUMMARY');a={(x,y) for x,y in c.pixels() if 32<=y<224};e=set()
  for text,x,y in [('BONUS',104,83),(f'{count*wave*100:04}',112,99),(f'HUM {count:02}',104,115)]:
   for j in range(5):
    e|={(x+i*2+dx,y+j*2+dy) for i,v in enumerate(''.join(g['tinyfont'][ch][j]+'0' for ch in text)) if v=='1' for dx in range(2) for dy in range(2)}
  assert a==e,(wave,count,a^e)
print('All 55 end-wave bonus/survivor combinations, exact doubled glyphs: PASS')
# Accelerate in both directions and outrun Baiter at full thrust, without changing Baiter AI.
for direction,keys,face in [(1,18,1),(-1,17,0)]:
 c=isolated();c.set('FACE',face);c.set('XP',80 if face else 160);c.set('KEYS',keys);c.set('CAM',800)
 for t in range(14):invoke(c,'MOVE')
 assert signed(c.get('VEL'))==direction*28
 pos=(c.get('CAM')+c.get('XP')+3)&2047;setup(c,41,ex=pos-direction*40,ey=100,wait=0,mutant=5)
 for t in range(40):
  old=c.get('CAM');invoke(c,'MOVE');assert ((c.get('CAM')-old)&2047)==(direction*7)&2047;invoke(c,'ALLSTEP')
 e=context(c,41);pos=(c.get('CAM')+c.get('XP')+3)&2047;assert ((pos-(e[0]*256+e[1]))*direction)&2047==120
print('7 px/update cruise, both directions, distance from unchanged 5 px/update Baiter increases 80 px in 40 updates: PASS')
