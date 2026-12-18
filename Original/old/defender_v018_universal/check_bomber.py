from check_binary import *

def isolated():
 c=fresh()
 for k in range(18):setup(c,k,wait=255,age=0,abduct=0,fall=0)
 c.set('SHOTCOOL',255)
 return c

# Independent exact five-byte beam artwork, no ship or enemies in the way.
pattern='1000100010010010101010101101101111111111'
assert len(pattern)==40
for face in (0,1):
 for y in (40,47,48,63,100,239,254):
  c=isolated();c.set('LASDIR',face);c.set('LASACTIVE',1);c.set('LASCOL',12);c.set('LASY',y);invoke(c,'LASER')
  col=c.get('LASCOL');row=y//16
  actual={x-col*8 for x,yy in c.pixels() if yy==y and col*8<=x<col*8+40}
  assert actual=={i for i,v in enumerate(pattern if face else pattern[::-1]) if v=='1'},(face,y,actual)
  assert not c.get('LAS2ACTIVE')
print('40-pixel approved tapered laser in both directions, seven scanline positions: PASS')
# Bomber visuals, movement, no abduction, across 8 horizontal and 16 vertical alignments.
rows=['011111','100001','101101','101101','100001','111110']
for shift in range(8):
 for dy in range(16):
  c=isolated();setup(c,15,ex=48+shift,ey=80+dy,wait=0,mutant=2)
  invoke(c,'ALLDRAW');actual={(x,y) for x,y in c.pixels() if 32<=y<224}
  expect={(48+shift+x,80+dy+y) for y,row in enumerate(rows) for x,v in enumerate(row) if v=='1'}
  assert actual==expect,(shift,dy,actual-expect,expect-actual)
print('128 Bomber render alignments: pixel-perfect PASS')
# Directly run enemy step, verify independent mine pool, shape, expiry, and hit.
c=isolated();setup(c,15,ex=200,ey=88,wait=0,mutant=2);c.set('PHASE',17)
invoke(c,'ALLSTEP');e=context(c,15);assert e[0]*256+e[1]==198 and e[5]==0 and e[6]==2
mine=L['SHOTS']+24;my=e[2]+8;assert c.r16(mine)==201 and c.m[mine+2:mine+6]==bytes([my,0,0,96]);assert not any(c.m[L['SHOTS']:mine])
for ph,shape in [(0,[(0,0),(-1,-1),(1,-1),(-1,1),(1,1)]),(4,[(0,0),(-1,0),(1,0),(0,-1),(0,1)])]:
 invoke(c,'BXERASE');c.set('PHASE',ph);invoke(c,'SHOTDRAW')
 actual={(x,y) for x,y in c.pixels() if y>=32};assert actual=={(201+dx,my+dy) for dx,dy in shape},(ph,actual)
invoke(c,'BXERASE');c.set('PHASE',1);invoke(c,'SHOTSTEP');assert c.r16(mine)==201 and c.m[mine+2]==my and c.m[mine+5]==95
c.m[mine+5]=1;invoke(c,'SHOTSTEP');assert c.m[mine+5]==0
c.set('XP',160);c.set('YP',100);c.set('SHOTCOOL',0);c.w16(mine,166);c.m[mine+2:mine+6]=bytes([103,0,0,10]);invoke(c,'SHOTSTEP');assert c.get('DEATH')==1 and c.get('LIVES')==2 and c.m[mine+5]==0
print('Bomber patrol, separate stationary mine slots, X/cross art, expiration and player collision: PASS')
c=isolated();setup(c,15,ex=140,ey=102,wait=0,mutant=2);c.set('LASCOL',17);c.set('LASY',104);c.set('LASACTIVE',1);invoke(c,'ALLHIT');assert context(c,15)[3]==255 and context(c,15)[7]==1
print('Bomber destroyed by single laser; shared explosion activated: PASS')
c=fresh();assert [context(c,k)[3] for k in range(15,18)]==[0,255,255];assert all(context(c,k)[6]==2 for k in range(15,18))
invoke(c,'ENEMYINIT');assert [context(c,k)[3] for k in range(15,18)]==[0,96,160]
print('Wave 1 one Bomber, wave 2 onward three staggered Bombers, 15 Landers retained: PASS')
