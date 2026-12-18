import importlib.util,pathlib,collections,statistics
P=pathlib.Path('/mnt/data')
def load(v):
 p=P/f'defender_v022{v}_x_test'/'check_binary.py';s=importlib.util.spec_from_file_location(v,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
old,new=load('g'),load('h')
def timing(m,p):
 o=m[p];pre=0
 if o==0x10:pre=1;p+=1;o=m[p]
 def ix():
  b=m[p+1];assert not (b>=128 and b&16),hex(b)
  return 1 if b<128 else {0:2,1:3,2:2,3:3,4:0,5:1,6:1,8:1,9:4,11:4}[b&15]
 if o in (0x7e,0xbd,0x39,0x1d,0x1f,0x3a,0x3d):return {0x7e:4,0xbd:8,0x39:5,0x1d:2,0x1f:6,0x3a:3,0x3d:11}[o]
 if o in (0x34,0x35,0x36):
  b=m[p+1];return 5+(b&15).bit_count()+2*(b>>4).bit_count()
 if 0x20<=o<=0x2f:assert not pre;return 3
 if o in (0x30,0x31,0x33):return 4+ix()
 if o<0x10:return 6
 if 0x40<=o<0x60:return 2
 assert o>=0x80,hex(o)
 mode=(o>>4)&3;k=o&15;group=o>=0xc0
 base=(2,4,4,5)[mode]
 if k==3 or (k==12 and not group):base+=2
 elif k in (14,15) or (group and k in (12,13)):base+=1
 else:assert k in (0,1,4,5,6,7,8,10,11),hex(o)
 return base+pre+(ix() if mode==2 else 0)
names='READKEYS OVERGATE HYPERSPACE PLAYERSTEP ALLFSTEP BUILDHMAP PLAYERPICKUP ALLSTEP SMARTBOMB DAMAGE SHOTSTEP BXERASE LASERASE PLANETCHECK PLAYERDRAW WAVEQUIET PLAYERBURST HUMANS ALLDRAW EXDRAW HUMBURST BONUSDRAW SHOTDRAW ALLBURST RADARTICK WAVECHECK BAITERTICK SCOREHUD RESTARTCHECK DELAY'.split()
def instrument(m,c):
 c.cycles=0;c.totals=collections.Counter();c.phase='MAIN';c.cache={};orig=c.step;targets={m.L[n]:n for n in names}
 def step():
  p=c.pc
  if p==m.L['MAIN']:c.phase='MAIN'
  if p in targets and c.s==0xbdfd:c.phase=targets[p]
  key=(p,bytes(c.m[p:p+3]));v=c.cache.get(key)
  if v is None:v=timing(c.m,p);c.cache[key]=v
  c.cycles+=v;c.totals[c.phase]+=v;orig()
 c.step=step;return c

def prep(m,scenario):
 c=m.fresh()
 if scenario in ('combat','explosions','mixed','live_fire'):
  for k in range(42):m.setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
  for k in range(15):m.setup(c,k,ex=(30+k*13)%256,ey=50+(k%5)*32,wait=0,mutant=0,age=0)
  if scenario=='explosions':
   for k in range(15):m.setup(c,k,wait=255,age=2,bx=30+k*13,by=50+(k%5)*32)
   m.setup(c,20,ex=180,ey=100,wait=0,mutant=0)
  if scenario=='mixed':
   for k in range(6):m.setup(c,k,ex=(2040+k*52)%2048,ey=32+k*38,wait=0,mutant=k,age=0)
   m.setup(c,6,wait=255,fall=1,fx=2045,fy=190,drop=220)
  if scenario=='live_fire':
   for j in range(7):
    a=m.L['SHOTS']+6*j;x=30+20*j;c.m[a:a+6]=bytes([x>>8,x&255,80+j*15,3 if j<4 else 0,2 if j<4 else 0,96])
 return instrument(m,c)
if __name__=='__main__':
 for scenario in ('idle','scroll','combat','explosions','mixed','live_fire'):
  a,b=prep(old,scenario),prep(new,scenario);diff=[];av=[];bv=[];start=(a.steps,b.steps)
  for t in range(24):
   keys=() if scenario=='idle' else ('L','SPACE') if scenario!='mixed' or t%12<6 else ('K','Q','SPACE')
   x,y=a.cycles,b.cycles
   for c in (a,b):
    if scenario!='live_fire':c.set('SHOTCOOL',255)
    c.frame(keys)
   assert a.pixels()<=b.pixels(),(scenario,t,'pixel loss') if False else 'pixel loss'
   assert not ({p for p in b.pixels() if p[1]>=32}-new.expected(b))
   assert b.get('OVMISS') or {p for p in b.pixels() if p[1]>=32}==new.expected(b)
   assert all(old.context(a,k)==new.context(b,k) for k in range(42))
   assert all(a.get(n)==b.get(n) for n in ('CAM','XP','YP','LIVES','DEATH','CARRY','HUMLEFT','SHOTIDX','FIREIDX'))
   assert a.m[old.L['SHOTS']:old.L['SHOTS']+42]==b.m[new.L['SHOTS']:new.L['SHOTS']+42]
   av.append(a.cycles-x);bv.append(b.cycles-y);diff.append(av[-1]-bv[-1])
  print(scenario,'cycles avg',round(statistics.mean(av),1),round(statistics.mean(bv),1),'saved%',round(100*(a.cycles-b.cycles)/a.cycles,3),'per-frame saving min/max',min(diff),max(diff),'slower frames',sum(d<0 for d in diff),'instructions',a.steps-start[0],b.steps-start[1],flush=True)
  print('  phase savings per frame',[(n,round((a.totals[n]-b.totals[n])/24,1)) for n in ['MAIN']+names if a.totals[n]!=b.totals[n]],flush=True)
