from check_binary import *
# Independent reference for scaled, damped 1/16-pixel vertical velocity.
def reference(rng,v,frac,y,player,onscreen):
 rng=(rng>>1)^(0xb8 if rng&1 else 0)
 v+=(rng&7)-4
 v-=int(v/8)
 if onscreen:
  dy=y-player
  if abs(dy)<=16:v+=2 if dy>=0 else -2
  elif abs(dy)>=32:v+=-2 if dy>=0 else 2
 else:
  if y<80:v+=2
  elif y>112:v-=2
 total=v+frac;y+=total//16
 if y<32:y=244
 if y>244:y=32
 return rng,v,total%16,y
c=fresh();c.set('EINDEX',15);c.set('BOMBRNG',0xa5)
count=0;wraps=0;paths=[]
for y0,py,on in [(100,100,True),(95,110,True),(32,44,True),(244,230,True),(44,100,False),(180,100,False),(90,240,True),(225,32,True)]:
 rng,v,frac,y=0xa5,0,0,y0;c.set('BOMBRNG',rng);c.set('EY',y);c.set('YP',py);c.set('EX',100 if on else 900);c.m[L['BOMBVY']:L['BOMBVY']+2]=bytes([0,0]);path=[]
 for t in range(256):
  oldy=y;rng,v,frac,y=reference(rng,v,frac,y,py,on);invoke(c,'BOMBVERT');assert (c.get('BOMBRNG'),signed(c.m[L['BOMBVY']]),c.m[L['BOMBVY']+1],c.get('EY'))==(rng,v,frac,y),(t,y0,py,on);assert abs(v)<64 and 32<=y<=244;wraps+=abs(y-oldy)>100;count+=1;path.append(y)
 paths.append((y0,py,on,min(path),max(path)))
assert wraps>0
print(f'{count} machine-code flight updates match independent fixed-point reference; {wraps} vertical wraps; bounded velocity and playfield Y: PASS')
for path in paths:print('  start, player, visible, min/max:',path)
# Wave direction alternates by squad, not individual bomber, and velocity slots independent.
for wave in (1,2,3,4):
 c=fresh();c.set('WAVE',wave)
 for k in range(18):setup(c,k,wait=255)
 for k in range(15,18):setup(c,k,ex=1000+100*(k-15),ey=80+10*(k-15),wait=0,mutant=2)
 invoke(c,'ALLSTEP');assert all(int.from_bytes(context(c,k)[:2],'big')==1000+100*(k-15)+(-2 if wave&1 else 2) for k in range(15,18));assert len(set(c.m[L['BOMBVY']:L['BOMBVY']+6:2]))>=2
 invoke(c,'ENEMYINIT');assert not any(c.m[L['BOMBVY']:L['BOMBVY']+6])
print('All three Bomber velocity slots independent, same squad direction, direction alternates by wave, velocities reset on wave start: PASS')
