from check_binary import *
# Independent enemy ids, target reservation and ten simultaneous abductions.
c=fresh()
for k,(wx,hy) in enumerate(g['humans']):setup(c,k,ex=wx-3,ey=hy-7,wait=0)
for k in range(10,15):setup(c,k,ex=300+100*k,ey=70,wait=0)
c.frame();check(c);assert [context(c,k)[5] for k in range(10)]==list(range(1,11));assert all(context(c,k)[5]==0 for k in range(10,15))
for k in range(10):setup(c,k,ey=41)
c.set('PHASE',2);c.frame();check(c);assert all(context(c,k)[6] for k in range(10));assert all(c.get(f'H{k}LOST') for k in range(1,11))
print('15 enemies, ten independent targets, ten simultaneous abductions and mutations: PASS')
# Each id can be killed; no return until entire wave and all effects expire.
c=fresh()
for k in range(15):
 for j in range(k+1,15):setup(c,j,ex=500+j*90,ey=150)
 setup(c,k,ex=140,ey=102,wait=0);c.set('LASACTIVE',1);c.set('LASCOL',17);c.set('LASY',104);invoke(c,'ALLHIT');assert context(c,k)[3]==255 and context(c,k)[7]==1
assert all(context(c,k)[3]==255 for k in range(15))
c.pc=L['MAIN']
for t in range(77):
 c.frame();check(c);assert c.get('WAVE')==1 and all(context(c,k)[3]==255 for k in range(15)),t
c.frame();assert c.get('WAVE')==2 and [context(c,k)[3] for k in range(15)]==[0]*5+[96]*5+[192]*5;print('15 laser kills, no individual respawn, next wave after effects plus 64-update pause: PASS')
# Collision, large burst, restart and protection.
c=fresh();c.set('SHOTCOOL',0)
for k in range(15):setup(c,k,wait=255)
setup(c,0,ex=160,ey=100,wait=0);c.frame();check(c);assert c.get('DEATH')==1 and c.get('LIVES')==2
sizes=[]
for i in range(30):
 c.frame();check(c);sizes.append(c.get('DEATH'))
assert c.get('DEATH')==0 and c.get('LIVES')==2 and c.get('SHOTCOOL')>0
print('Hull collision, 30-update player explosion and respawn protection: PASS')
# Explicit projectile at player center. With all enemies dead the wave waits.
c=fresh();c.set('SHOTCOOL',0)
for k in range(15):setup(c,k,wait=255)
a=L['SHOTS'];c.w16(a,164);c.m[a+2:a+6]=bytes([102,3,2,10]);c.frame();check(c);assert c.get('LIVES')==2 and c.get('DEATH')==1 and not c.m[a+5]
print('Moving enemy projectile hit and removal: PASS')
# Verify actual projectile generation from visible alien and movement.
c=fresh();c.set('FIREIDX',0);c.set('PHASE',0);invoke(c,'SHOTFIRE');a=L['SHOTS'];assert c.m[a+5]==48;wx=c.r16(a);yy=c.m[a+2];dx=signed(c.m[a+3]);dy=signed(c.m[a+4]);c.set('PHASE',1);invoke(c,'SHOTSTEP');assert c.r16(a)==(wx+dx)&2047 and c.m[a+2]==yy+dy
print('Aimed shot spawning and signed world-coordinate movement: PASS')
# Zero lives: wait until explosion ends, then release/press space to restart.
c=fresh();c.set('LIVES',1);c.set('SHOTCOOL',0)
for k in range(15):setup(c,k,wait=255)
invoke(c,'PLAYERHIT');assert c.get('LIVES')==0
c.pc=L['MAIN']
for _ in range(31):c.frame();check(c)
assert c.get('DEATH')==31 and c.get('RESTARTARM')==1
c.frame(('SPACE',));assert c.get('LIVES')==3 and c.get('WAVE')==1 and c.get('DEATH')==0
print('Third-life loss and SPACE restart: PASS')
# Rescue existing falling humanoid, independently of other active contexts.
c=fresh()
for k in range(15):setup(c,k,wait=255)
setup(c,0,fall=1,fx=166,fy=100,drop=100);setup(c,1,fall=2,fx=200,fy=112,drop=112)
c.frame();check(c);assert c.get('CARRY')==1 and context(c,0)[11]==0 and context(c,1)[14]==114
c.set('YP',234);c.frame(('A',));check(c);assert c.get('CARRY')==0 and c.get('RESCUES')==1
print('Independent falls, mid-air rescue and ground delivery: PASS')
# Every initial enemy and human is represented in the first radar image.
c=fresh();c.frame();check(c)
cam=c.get('CAM');x=c.get('XP');y=c.get('YP');rp={(xx,min(14,max(11,12+(sum(g['world'][xx*16:xx*16+16])//16-224)//8))) for xx in range(128)}
def mark(wx,yy):rp.add(((wx&2047)//16,yy))
for off in (0,255):
 for yy in (0,1,2,15):mark(cam+off,yy)
py=y//16-1;mark(cam+x+6,py);mark(cam+x+6,py-1);mark(cam+x+22,py)
for hid in range(1,11):mark(c.get(f'H{hid}X'),13);mark(c.get(f'H{hid}X'),14)
for k in range(15):
 e=context(c,k)
 if not e[3]:mark(e[0]*256+e[1]+4,e[2]//16-1)
assert {(xx-64,yy) for xx,yy in c.pixels() if yy<16 and 64<=xx<192}==rp
print('Radar projection for initially active enemies and 10 humanoids: PASS')
