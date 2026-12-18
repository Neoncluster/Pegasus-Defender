from check_binary import *

def x(k,c):
 e=context(c,k);return e[0]*256+e[1]
def only(c,k=0):
 for j in range(15):setup(c,j,wait=255,target=0,abduct=0,age=0,fall=0)
 setup(c,k,wait=0)
 c.set('PHASE',0)
def step(c):
 invoke(c,'BUILDHMAP');invoke(c,'ALLSTEP');c.set('PHASE',(c.get('PHASE')+1)&255)
# Patrol can move away from a distant assigned human, and wraps at world seam.
for k,start,target,v in [(0,500,1,1),(1,700,2,-2),(0,2047,1,1),(1,0,2,-2)]:
 c=fresh();only(c,k);setup(c,k,ex=start,ey=80,target=target)
 step(c);assert x(k,c)==(start+v)&2047 and context(c,k)[2]==81 and context(c,k)[4]==target
print('Distant assigned targets do not steer patrol; both directions and seam: PASS')
# Near target: align precisely, descend, abduct, ascend and mutate.
for offset in (-18,18):
 c=fresh();only(c);wx,hy=g['humans'][0];setup(c,0,ex=wx-3+offset,ey=190,target=1)
 for t in range(170):
  step(c)
  if context(c,0)[5]:break
 assert context(c,0)[5]==1 and x(0,c)==wx-3 and context(c,0)[2]==hy-7,(t,context(c,0))
 for _ in range(420):
  step(c)
  if context(c,0)[6]:break
 assert context(c,0)[6]==1 and c.get('H1LOST')==1
print('Approach from either side, precise alignment, descent, pickup and mutation: PASS')
# High altitude directly above target does not immediately descend into abduction.
c=fresh();only(c);wx,hy=g['humans'][0];setup(c,0,ex=wx-3,ey=48,target=1);step(c);assert x(0,c)==wx-2 and not context(c,0)[5]
print('High-altitude arrivals cruise before abduction: PASS')
# Scheduled arrival counts, dead enemy never reactivated, no early wave completion.
c=fresh();assert [context(c,k)[3] for k in range(15)]==[0]*5+[96]*5+[192]*5
for k in range(5):setup(c,k,wait=255)
for t in range(1,194):
 step(c);invoke(c,'WAVECHECK')
 assert c.get('WAVE')==1 and all(context(c,k)[3]==255 for k in range(5))
 assert [context(c,k)[3] for k in range(5,15)]==[max(0,96-t)]*5+[max(0,192-t)]*5
print('Three groups of five: updates 0, 96, 192; killed enemies remain dead; no premature next wave: PASS')
# Local terrain lookup is correct for every world block.
assert bytes(c.m[L['PATROLHEIGHT']:L['PATROLHEIGHT']+256])==bytes(sum(g['world'][i:i+8])//8-50 for i in range(0,2048,8))
print('256 terrain altitude lookup entries: PASS')
