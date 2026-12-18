from check_binary import *
from collections import Counter

def score(c):return int(''.join(str(n) for n in c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6]))
def isolated():
 c=fresh()
 for k in range(42):setup(c,k,wait=255,age=0,abduct=0,fall=0)
 c.set('SHOTCOOL',255);return c
# Real generated wave data, including reserve slots and space conversion.
for wave,want in [(1,{0:15}),(2,{0:20,2:3,3:1}),(3,{0:20,2:4,3:3}),(4,{0:20,2:5,3:4}),(5,{0:20,2:5,3:4})]:
 c=fresh();c.set('WAVE',wave);invoke(c,'ENEMYINIT');assert Counter(e[6] for k in range(42) if (e:=context(c,k))[3]!=255)==want
print('Arcade wave compositions 1–5: PASS')
# All three new enemy sprites at all 128 pixel alignments, with independent pixel reference.
for k,kind in [(25,3),(29,4),(41,5)]:
 for shift in range(8):
  for dy in range(16):
   c=isolated();setup(c,k,ex=48+shift,ey=80+dy,wait=0,mutant=kind);invoke(c,'ALLDRAW');ap={(x,y) for x,y in c.pixels() if 32<=y<224};ep={(48+shift+x,80+dy+y) for y,r in enumerate(g['alien_rows'][kind-3]) for x,v in enumerate(r) if v=='1'};assert ap==ep,(k,shift,dy,ap-ep,ep-ap)
print('384 new-alien sprite alignments: PASS')
# Pod death spawns three children, no duplication, each grants 150, smartbomb suppresses contents.
for k in range(25,29):
 c=isolated();setup(c,k,ex=140,ey=100,wait=0,mutant=3);c.set('LASACTIVE',1);c.set('LASCOL',17);c.set('LASY',104);invoke(c,'ALLHIT');assert score(c)==1000 and context(c,k)[3]==255
 slots=range(29+(k-25)*3,32+(k-25)*3);assert [context(c,j)[3] for j in slots]==[1,4,7]
 for j in slots:setup(c,j,ex=140,ey=100,wait=0);c.set('LASACTIVE',1);invoke(c,'ALLHIT');assert context(c,j)[3]==255
 assert score(c)==1450
c=isolated();setup(c,25,ex=140,ey=100,wait=0,mutant=3);c.set('KEYS',64);invoke(c,'SMARTBOMB');assert score(c)==1450 and all(context(c,j)[3]==255 for j in range(29,41))
print('All four pod slots split into three scored swarmers; smart bomb consumes pod: PASS')
# Baiter timer and points, chase different from ordinary lander.
c=isolated();setup(c,0,ex=1000,wait=0);c.set('BAITCLOCK',5);c.set('PHASE',0);invoke(c,'BAITERTICK');assert context(c,41)[3]==1;invoke(c,'ALLSTEP');assert context(c,41)[3]==0;setup(c,41,ex=140,ey=100);c.set('LASACTIVE',1);c.set('LASCOL',17);c.set('LASY',104);invoke(c,'ALLHIT');assert score(c)==200
print('Timed Baiter arrival and 200-point kill: PASS')
# Mutant offscreen and nearby random vertical hops, bounded.
c=isolated();setup(c,0,ex=900,ey=120,wait=0,mutant=1);ys=[]
for _ in range(128):invoke(c,'ALLSTEP');ys.append(context(c,0)[2]);assert 32<=ys[-1]<=244
assert len(set(ys))>5 and any(abs(a-b)>=3 for a,b in zip(ys,ys[1:]));print('Mutant pursuit with irregular vertical hops: PASS')
# Human collisions including ground, falling, abducted. Score must not change.
for state in ('ground','fall','abduct'):
 c=isolated();wx=112;yy=242
 if state=='fall':setup(c,0,fall=1,fx=wx,fy=100,drop=100);yy=100
 if state=='abduct':setup(c,0,ex=wx-3,ey=93,wait=0,abduct=1,target=1);yy=100
 invoke(c,'BUILDHMAP');c.set('LASACTIVE',1);c.set('LASCOL',13);c.set('LASY',yy+2);invoke(c,'HUMANHIT');assert c.get('H1LOST') and c.get('HUMLEFT')==9 and not c.get('LASACTIVE') and score(c)==0
 if state=='fall':assert not context(c,0)[11]
 if state=='abduct':assert not context(c,0)[5]
 invoke(c,'HUMANHIT');assert c.get('HUMLEFT')==9
print('Ground, falling and abducted human friendly fire, loss counted once, zero points: PASS')
# Bonus exact font and erasure. Use direct bonus state to isolate from sprites.
for num in (250,500):
 c=isolated();c.set('BONUSTTL',2);c.set('BONUSKIND',num//10);c.w16(L['BONUSX'],100);c.set('BONUSY',100);invoke(c,'BONUSDRAW');actual={(x,y) for x,y in c.pixels() if 32<=y<224};ep={(100+x,100+y) for y in range(5) for x,v in enumerate('0'.join(g['bonus_font'][d][y] for d in str(num))) if v=='1'};assert actual==ep,(num,actual^ep);invoke(c,'BXERASE');invoke(c,'BONUSDRAW');invoke(c,'BXERASE');invoke(c,'BONUSDRAW');assert not {(x,y) for x,y in c.pixels() if 32<=y<224}
print('250/500 local bonus pixels and expiry: PASS')
# Score thresholds and wave bonus.
c=isolated();c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6]=bytes([0,0,9,9,0,0]);c.a=15;invoke(c,'ADDSCORE');assert score(c)==10050 and c.get('LIVES')==4 and c.get('BOMBS')==4;c.a=15;invoke(c,'ADDSCORE');assert c.get('LIVES')==4
for wave in range(1,8):
 c=isolated();c.set('WAVE',wave);c.set('HUMLEFT',7);invoke(c,'WAVEAWARD');assert score(c)==7*100*min(wave,5)
print('10,000-point life/bomb and per-wave survival bonus: PASS')
# Planet restored after every five waves.
c=isolated();c.set('SPACEWORLD',1);c.set('HUMLEFT',0)
for h in range(1,11):c.set(f'H{h}LOST',1)
c.set('WAVE',4);invoke(c,'PLANETRESTORE');assert c.get('SPACEWORLD');c.set('WAVE',5);invoke(c,'PLANETRESTORE');assert not c.get('SPACEWORLD') and c.get('HUMLEFT')==10 and all(not c.get(f'H{h}LOST') for h in range(1,11))
print('Planet regeneration on next five-wave cycle: PASS')
# Actual keyboard read, one teleport per press, and chance of death.
c=isolated();c.keys={'H'};invoke(c,'READKEYS');assert c.get('KEYS')==128;c.set('BOMBRNG',0xa5);invoke(c,'HYPERSPACE');assert c.get('HYPERLATCH')==1 and c.get('CAM')!=0 and not c.get('DEATH');cam=c.get('CAM');invoke(c,'HYPERSPACE');assert c.get('CAM')==cam;c.set('KEYS',0);invoke(c,'HYPERSPACE');assert not c.get('HYPERLATCH');c.set('KEYS',128);c.set('BOMBRNG',16);invoke(c,'HYPERSPACE');assert c.get('LIVES')==2 and c.get('DEATH')==1
print('H keyboard mapping, hyperspace success, hold/release, fatal outcome: PASS')
# Full wave 4 crowd and maximum visible smartbomb (29 active; no spurious drawing/stack overwrite).
c=isolated();c.set('WAVE',4);invoke(c,'ENEMYINIT');active=[k for k in range(42) if context(c,k)[3]!=255]
for j,k in enumerate(active):setup(c,k,ex=8+j*8,ey=48+j%7*25,wait=0)
c.set('SHOTCOOL',255);c.pc=L['MAIN'];c.frame(('M',));check(c);assert all(context(c,k)[3]==255 for k in active) and score(c)==20*150+5*250+4*1450
for _ in range(17):c.frame();check(c)
assert c.minsp>0x5000+len(binary);print('29-enemy smart bomb; no stray pixels or stack collision; low stack',hex(c.minsp),': PASS')
