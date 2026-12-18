"""Instruction-level upload isolation; no claim of scan-synchronous rendering."""
from check_binary import *
c=fresh();counts={'terrain':0,'sprite':0,'corner':0};old=c.w

def watch(a,v):
 if a==0xbe1f or a==0xe21f:
  counts['corner']+=1
  raise AssertionError(('unexpected corner write',hex(c.pc),hex(a)))
 if 0xe200<=a<0xe400:
  cell=a-0x2400;code=c.m[cell]&127
  if L['TUPLOAD']<=c.pc<L['TERRDRAW']:
   assert 0xbfc0<=cell<0xc000
   counts['terrain']+=1
  elif L['OVREADY']<=c.pc<=L['OVCOMMIT']:
   assert cell==c.r16(L['BXCELL'])
   counts['sprite']+=1
  else:
   return old(a,v)
  assert all((c.m[x]&127)!=code for x in range(0xbe00,0xc000) if x!=cell),(hex(c.pc),code,hex(cell))
 old(a,v)
c.w=watch
for k in range(15):setup(c,k,ex=8+k*16,ey=56+(k%5)*29,wait=0)
for t in range(96):
 c.frame(('SPACE','L') if t<48 else ('K','Q','SPACE'));check(c);assert c.m[0xbe1f]==32 and c.m[0xbe3f]==0x5f
assert counts['terrain'] and counts['sprite'] and counts['corner']==0,counts
print('96 crowded/reversal updates: no top-right writes; new terrain and overlay glyphs have no other screen references:',counts)
