from check_binary import *
from collections import Counter
# Real main-loop transition, including graphic cache rebuild and subsequent gameplay.
for wave,count,cam in [(1,10,0),(4,0,781),(8,3,2043),(99,5,1000),(255,1,510)]:
 c=fresh();c.set('WAVE',wave);c.set('CAM',cam);c.set('HUMLEFT',count);c.set('SPACEWORLD',int(not count));c.set('SHOTCOOL',255)
 for k in range(1,11):c.set(f'H{k}LOST',int(k>count))
 for k in range(42):setup(c,k,wait=255,age=0,abduct=0,fall=0,target=0)
 c.frame();assert c.get('WAVETIME')==1;check(c)
 original=c.w;writes=Counter();minsp=c.minsp
 def watch(a,v):
  if 0xe200<=a<0xe400:writes['pcg']+=1
  if 0xbe00<=a<0xc000:writes['screen']+=1
  original(a,v)
 c.w=watch
 bank=tuple(bytes(x) for x in c.pcg);phase=c.get('PHASE');score=bytes(c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6])
 for t in range(2,101+3*count):
  c.frame(('Q','K','SPACE','M','H'));assert c.get('WAVETIME')==t;assert c.get('CAM')==cam and c.get('PHASE')==phase
  assert c.get('BONUSCOUNT')==min(count,t//3);assert c.pixels()==summary_pixels(wave,min(count,t//3))
 assert tuple(bytes(x) for x in c.pcg)==bank and writes['pcg']==0
 assert writes['screen']==count*2+(1 if count==10 else 0),writes
 assert bytes(c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6])==score
 c.w=original;c.frame();assert c.get('WAVETIME')==0;assert c.get('WAVE')==(wave+1 if wave<255 else 1)
 assert int(''.join(map(str,c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6])))==count*100*min(wave,5)
 for t in range(20):
  c.frame(('L','SPACE') if t<10 else ('Q','K'));check(c)
 print(f'Wave {wave}, survivors {count}: {writes["pcg"]} UDG writes and {writes["screen"]} screen writes during hold; next-wave restoration + 20 gameplay updates passed; stack ${c.minsp:04X}')
