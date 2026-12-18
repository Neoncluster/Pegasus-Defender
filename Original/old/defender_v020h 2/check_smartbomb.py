from check_binary import *
# Verify actual keyboard scanner combinations, not merely host model.
import itertools
for bits in itertools.product((0,1),repeat=6):
 c=fresh();c.keys={k for k,b in zip(g['key_matrix'],bits) if b};invoke(c,'READKEYS');assert c.get('KEYS')==__import__('functools').reduce(lambda a,b:a|b,(v[3] for v,b in zip(g['scan'],bits) if b),0)
print('64 actual keyboard combinations including M: PASS')
# White flash covers entire display; no PCG contents altered; restore exact screen.
c=fresh();c.frame();original=bytes(c.m[0xbe00:0xc000]);pcg=[bytes(p) for p in c.pcg];c.push(0x4fff,2);c.pc=L['WHITEFLASH'];c.to(L['WFWAIT']);assert c.m[0xbe00:0xc000]==bytes([0xa0])*512;assert len(c.pixels())==65536;assert c.s==0xbbfd;c.to(0x4fff);assert c.m[0xbe00:0xc000]==original and [bytes(p) for p in c.pcg]==pcg and c.s==0xbdff
print('Full 256x256 white flash, exact screen and PCG restoration; stack low water',hex(c.minsp),': PASS')
# Wrap seam, partial left edge, visible and invisible enemies, pending spawn, abducted human.
c=fresh();c.set('CAM',2000)
for k in range(42):setup(c,k,wait=255,age=0,abduct=0,fall=0)
for k,wx in enumerate((2000,2047,0,207,208,1992,1991,400)):
 setup(c,k,ex=wx,ey=100,wait=0)
setup(c,0,abduct=1,target=1);setup(c,8,ex=50,ey=70,wait=2);setup(c,15,ex=1992,ey=100,wait=0,mutant=2);setup(c,16,ex=1995,ey=80,wait=0,mutant=2)
for j,wx in enumerate((2047,208,2000,600,207,0,500)):
 a=L['SHOTS']+6*j;c.w16(a,wx);c.m[a+2:a+6]=bytes([100,1 if j<4 else 0,0,20])
c.set('LASACTIVE',1);c.set('KEYS',64);invoke(c,'SMARTBOMB')
assert c.get('BOMBS')==2 and c.get('LASACTIVE')==1 and c.get('LIVES')==3 and c.get('BOMBACT')==1
for k in (0,1,2,3,5,16):assert context(c,k)[3]==255 and context(c,k)[7]==1,(k,context(c,k))
for k in (4,6,7,15):assert context(c,k)[3]==0,(k,context(c,k))
assert context(c,8)[3]==2 and context(c,0)[5]==0 and context(c,0)[11]==1 and context(c,0)[14]==107 and c.get('H1LOST')==0
assert [c.m[L['SHOTS']+6*j+5] for j in range(7)]==[0,20,0,20,0,0,20]
for _ in range(4):invoke(c,'SMARTBOMB');assert c.get('BOMBS')==2
for count in (1,0):c.set('KEYS',0);invoke(c,'SMARTBOMB');c.set('KEYS',64);invoke(c,'SMARTBOMB');assert c.get('BOMBS')==count
c.set('KEYS',0);invoke(c,'SMARTBOMB');c.set('KEYS',64);invoke(c,'SMARTBOMB');assert c.get('BOMBS')==0 and c.get('BOMBACT')==0
print('Visible enemy/explosion selection, edge clipping, off-screen enemies and pending arrivals retained, abducted human released, hazards removed, independent laser, three bombs and hold/release: PASS')
c=fresh();c.set('DEATH',2);c.set('KEYS',64);invoke(c,'SMARTBOMB');assert c.get('BOMBS')==3
# Worst case all active and visible; verify actual gameplay pipeline including full flash and effects.
c=fresh();c.set('SHOTCOOL',255)
for k in range(18):setup(c,k,ex=8+13*k,ey=48+(k%6)*25,wait=0)
c.frame(('M',));assert c.get('BOMBS')==2 and c.get('LIVES')==3;assert all(context(c,k)[3]==255 and context(c,k)[7]==1 for k in range(18));check(c)
miss=[c.get('OVMISS')];peak=c.get('BXCOUNT')
for _ in range(42):c.frame(('M',));check(c);miss.append(c.get('OVMISS'));peak=max(peak,c.get('BXCOUNT'))
assert c.get('BOMBS')==2 and all(not context(c,k)[7] for k in range(42));assert c.minsp>0x5000+len(binary)
print('18 simultaneous explosions through all 15 animation ages, no unexpected pixels or stack collision; peak object UDGs',peak,'failed requests',sum(miss),'low stack',hex(c.minsp),': PASS')
# Radar refresh on a non-normal radar phase when bomb is fired.
c=fresh();c.frame();c.set('PHASE',1);c.keys={'M'};c.to(L['RADAR']);assert c.get('BOMBACT')==1;c.to(L['MAIN']);check(c)
print('Radar forced to refresh on activation outside its ordinary 4-update cadence: PASS')
