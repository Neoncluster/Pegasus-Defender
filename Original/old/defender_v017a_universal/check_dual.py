"""Exercise both beam slots in the actual generated machine code."""
from check_binary import *

def clean():
 c=fresh();c.set('SHOTCOOL',255)
 for k in range(15):setup(c,k,wait=254)
 return c

for face in (0,1):
 c=clean();c.set('FACE',face);c.set('XP',80 if face else 160)
 start=12 if face else 16;delta=4 if face else -4
 for t in range(20):
  c.frame(('SPACE',));check(c)
  assert c.get('LASACTIVE') and c.get('LASCOL')==start+delta*(t%5),(face,t)
  assert bool(c.get('LAS2ACTIVE'))==(t>=2),(face,t)
  if t>=2:assert c.get('LAS2COL')==start+delta*((t-2)%5),(face,t,c.get('LAS2COL'))
 for _ in range(6):c.frame();check(c)
 assert not c.get('LASACTIVE') and not c.get('LAS2ACTIVE')
print('Both directions: two simultaneous beams, staggered starts by 2/3 updates, 32 pixels/update, release drains both: PASS')
# Directly exercise the two independent collision contexts and the world seam.
count=0
for cam in (0,2040):
 for face in (0,1):
  for slot in (1,2):
   c=clean();c.set('CAM',cam);c.set('XP',80 if face else 160);c.set('FACE',face);c.set('KEYS',32)
   if slot==2:
    c.set('LAS2ACTIVE',1);c.set('LAS2COL',12 if face else 16);c.set('LAS2DIR',face);c.set('LAS2Y',104)
    c.set('LASACTIVE',1);c.set('LASCOL',12 if face else 16);c.set('LASDIR',face);c.set('LASY',80)
   else:
    c.set('LAS2ACTIVE',1);c.set('LAS2COL',12 if face else 16);c.set('LAS2DIR',face);c.set('LAS2Y',80)
    c.set('LASACTIVE',1);c.set('LASCOL',12 if face else 16);c.set('LASDIR',face);c.set('LASY',104)
   setup(c,0,ex=(cam+(132 if face else 100))%2048,ey=102,wait=0)
   invoke(c,'DUALLASER');assert context(c,0)[3]==255,(cam,face,slot)
   assert c.get('LASACTIVE')==(slot==2) and c.get('LAS2ACTIVE')==(slot==1)
   count+=1
print(count,'independent slot collisions, both directions and world seam; other beam survives: PASS')
# Reversing between launches produces two opposite-facing beams.
c=clean();c.frame(('SPACE',));c.frame(('L','SPACE'));c.frame(('L','SPACE'));check(c)
assert c.get('LASACTIVE') and c.get('LAS2ACTIVE') and c.get('LASDIR')==0 and c.get('LAS2DIR')==1
for t in range(100):
 c.frame((('K' if t%9<4 else 'L'),'SPACE',('A' if t<60 else 'Q')));check(c)
print('Opposite directions, reversals, vertical movement and bottom boundary: PASS')
# Active second beam must disappear on player death.
c=clean()
for _ in range(3):c.frame(('SPACE',))
c.set('SHOTCOOL',0);invoke(c,'PLAYERHIT');assert not c.get('LASACTIVE') and not c.get('LAS2ACTIVE')
c.pc=L["MAIN"];c.frame();check(c);assert c.r16(L["LAS2OLD"])==0
print('Death clears both beam slots: PASS')
