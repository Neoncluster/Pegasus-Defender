from check_binary import *
from itertools import product

def model(face,x,y,v,f,cam,keys):
    nf=1 if keys&2 else 0 if keys&1 else face
    nx=x+max(-2,min(2,(80 if nf else 160)-x))
    if keys&4:y=max(32,y-4)
    if keys&8:y=min(250,y+4)
    if nf==face:
        if keys&16:v=max(-28,min(28,v+((4 if v<0 else 2) if nf else (-4 if v>0 else -2))))
        else:v-=(v>0)-(v<0)
    step,nf2=divmod(v+f,4)
    return nf,nx,y,v,nf2,(cam+step+x-nx)&2047
fields=('FACE','XP','YP','VEL','FRAC','CAM')
def state(c):return tuple(signed(c.get(n)) if n=='VEL' else c.get(n) for n in fields)
def setstate(c,values):
    for n,v in zip(fields,values):c.set(n,v)
def run(c,keys):
    before=state(c);c.set('KEYS',keys);sp=c.s;invoke(c,'MOVE');after=state(c)
    assert after==model(*before,keys),(before,keys,after,model(*before,keys))
    assert c.s==sp
    assert (4*(after[-1]+after[1])+after[4]-4*(before[-1]+before[1])-before[4])%8192==after[3]%8192
    return after
c=CPU();c.s=0xbdff;c.dp=0x50;count=0
for face,x,v,f,keys in product(range(2),range(80,161,2),range(-28,29),range(4),(0,17,18,19)):
    cam=(0,1,2046,2047)[(x+v+f+face+keys)%4];setstate(c,(face,x,100,v,f,cam));run(c,keys);count+=1
print(count,'exhaustive flight states: world position, fraction, input priority and stack PASS',flush=True)
for face in (0,1):
    direct=18 if face else 17;opp=17 if face else 18;sign=1 if face else -1
    for cam in (0,2047,1000):
        setstate(c,(face,80 if face else 160,100,28*sign,0,cam))
        a=run(c,opp);assert a[0]!=face and a[3]==28*sign
        for _ in range(28):run(c,0)
        assert state(c)[3]==0
        setstate(c,(face,80 if face else 160,100,28*sign,0,cam))
        vel=[run(c,opp)[3] for _ in range(22)];assert vel[0]==28*sign and vel[7]==0 and vel[-1]==-28*sign,vel
        for i in range(80):run(c,direct if i%2==0 else opp)
print('6 mirrored tap/hold/rapid-toggle sequences at three camera positions: PASS',flush=True)
count=miss=0
for scene in range(3):
    c=fresh();c.set('SHOTCOOL',255)
    if scene==1:c.set('CAM',2044);c.set('YP',244)
    elif scene==2:
        for k in range(15):setup(c,k,ex=12+k*15,ey=40+(k%5)*38,wait=0,mutant=0,age=0)
    for i in range(64):
        keys=(('L',),('K',),(),('L','SPACE'),('K','SPACE'),('Q','L'),('A','K'))[(i//8)%7] if i<56 else (('K','SPACE') if i%2 else ('L','SPACE'))
        before=state(c);alive=not c.get('DEATH') and not c.get('WAVETIME');c.frame(keys)
        if alive and not c.get('DEATH') and not c.get('WAVETIME'):assert state(c)==model(*before,c.get('KEYS')),(scene,i,before,state(c),c.get('KEYS'))
        miss+=bool(check(c));count+=1;assert c.get('BXCOUNT')<=68 and c.minsp>=0xbbc0
print(count,'full keyboard-driven gameplay updates; pixel oracle, overlay capacity and stack PASS; allocation-limited updates',miss,flush=True)
