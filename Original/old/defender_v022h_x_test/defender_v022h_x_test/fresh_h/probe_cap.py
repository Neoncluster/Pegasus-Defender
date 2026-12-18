from check_binary import *
from collections import Counter
for name in ['normal','crowded','lowflight','explosions']:
 c=fresh(); cnt=Counter(); orig=c.step
 if name in ('crowded','explosions'):
  for k in range(42):setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
  for k in range(15):setup(c,k,ex=8+k*16,ey=52+(k%5)*34,wait=0 if name=='crowded' else 255,mutant=0,age=0 if name=='crowded' else 2,bx=8+k*16,by=52+(k%5)*34)
 def step():
  if c.pc==L['OVFAIL']:cnt['cap' if c.get('BXCOUNT')==44 else 'terrain exhausted']+=1
  orig()
 c.step=step
 for t in range(48):
  c.set('SHOTCOOL',255);c.frame(('L','SPACE') if t<24 else ('K','SPACE'));check(c);cnt['max']=max(cnt['max'],c.get('BXCOUNT'));cnt['missframes']+=bool(c.get('OVMISS'))
 print(name,cnt,flush=True)
