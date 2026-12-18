import sys
from pathlib import Path
from statistics import mean
p=Path(sys.argv[1]);sys.path.insert(0,str(p));from check_binary import CPU,L,g,check
for name,keys in [('idle',()),('thrust',('L',)),('fire',('L','SPACE')),('vertical',('Q',)),('crowded',('L','SPACE'))]:
 c=CPU();c.to(L['MAIN']);counts=[];writes=[];stats=[0];orig=c.w
 def watch(a,v):
  if 0xe200<=a<0xe400:stats[0]+=1
  orig(a,v)
 c.w=watch
 if name=='crowded':
  from check_binary import setup
  for k in range(4):setup(c,k,ex=30+k*44,ey=72+k*12)
 for t in range(32):
  b=c.steps;stats[0]=0;c.frame(keys);check(c);counts.append(c.steps-b);writes.append(stats[0])
 print(name,round(mean(counts[8:])),round(mean(writes[8:])))
