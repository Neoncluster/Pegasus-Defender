from check_binary import *
from collections import Counter
for name in ['normal','crowded','lowflight']:
 c=fresh(); counts=Counter(); samples={}; phase=''; old=c.w; orig=c.step; pending={}; alien=[]
 if name=='crowded':
  for k in range(42):setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
  for k in range(15):setup(c,k,ex=8+k*16,ey=52+(k%5)*34,wait=0,mutant=0)
 def step():
  global phase
  if c.s==0xbdfd:
   if c.pc==L['ALLDRAW']:phase='aliens'
   elif c.pc==L['PLAYERDRAW']:phase='terrain/ship'
   elif c.pc==L['HUMANS']:phase='humans'
   elif c.pc in targets:phase='other'
  orig()
 targets={L[n] for n in ['EXDRAW','HUMBURST','BONUSDRAW','SHOTDRAW','ALLBURST','RADARTICK','WAVECHECK','BXERASE','LASERASE']}
 def w(a,v):
  if 0xbe40<=a<0xc000:
   oldcode=c.m[a]; newcode=v
   if oldcode!=newcode and (0x21<=newcode<0x5a or c.m[L['OVCLASS']+newcode] or 1<=newcode<=13):
    pending[a]=(phase,oldcode,newcode,bytes(c.pcg[newcode&127]),c.steps,c.pc)
  if 0xe240<=a<0xe400:
   cell=a-0x2400; q=pending.pop(cell,None)
   if q:
    ph,oc,nc,stale,st,pc=q
    counts[ph+' assignments followed by upload']+=1
    if ph=='aliens':alien.append((cell,nc,stale,pc))
    if ph=='terrain/ship' and 0x21<=nc<0x5a:
     virt=c.m[L['TRMAP']+nc]
     if virt>=0x21:
      desired=bytes(v^255 for v in g['reverse'][virt]);
      if stale!=desired:
       counts['terrain stale glyph before upload']+=1
       samples.setdefault('terrain',(hex(cell),hex(nc),stale.hex(),desired.hex(),hex(pc)))
  old(a,v)
 c.w=w;c.step=step
 for t in range(48):
  c.set('SHOTCOOL',255)
  keys=(('L','SPACE') if t%48<24 else ('K','SPACE')) if name!='lowflight' else (('A','L','SPACE') if t%48<24 else ('Q','K','SPACE'))
  alien.clear(); pending.clear();c.frame(keys);miss=check(c);counts['frames']+=1;counts['frames with allocation failures']+=bool(miss);counts['failed allocation requests']+=miss
  for cell,nc,stale,pc in alien:
   if c.m[cell]==nc and bytes(c.pcg[nc])!=stale:
    counts['alien glyph differs from final at assignment']+=1
    samples.setdefault('alien',(hex(cell),hex(nc),stale.hex(),bytes(c.pcg[nc]).hex(),hex(pc)))
 print(name,dict(counts),samples,flush=True)
