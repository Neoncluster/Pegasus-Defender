"""Check scratch uploads at instruction-level and immediate destination commit."""
from check_binary import *
c=fresh();counts={'terrain':0,'sprite':0,'commits':0};old=c.w

def watch(a,v):
 if 0xe200<=a<0xe400 and a==0xe21f: # $BE1F+$2400=$E21F
  code=c.m[0xbe1f]&127
  assert all((c.m[cell]&127)!=code for cell in range(0xbe00,0xc000) if cell!=0xbe1f),(hex(c.pc),code)
  if L['TUPLOAD']<=c.pc<L['TERRDRAW']:counts['terrain']+=1
  else:
   assert L['OVREADY']<=c.pc<=L['OVCOMMIT'],hex(c.pc)
   assert c.m[c.r16(L['BXCELL'])]!=code
   counts['sprite']+=1
 if 0xbe20<=a<0xc000 and L['OVCOMMIT']<=c.pc<L['OVINIT']:
  assert c.m[0xbe1f]==32
  assert bytes(x^255 for x in c.pcg[v])==bytes(c.m[L['OVSHADOW']+16*v:L['OVSHADOW']+16*v+16]),(hex(a),v)
  counts['commits']+=1
 old(a,v)
c.w=watch
for k in range(15):setup(c,k,ex=8+k*16,ey=56+(k%5)*29,wait=0)
for t in range(96):
 c.frame(('SPACE','L') if t<48 else ('K','Q','SPACE'));check(c);assert c.m[0xbe1f]==32
assert all(counts.values()),counts
print('96 crowded and reversal updates: scratch writes have no other screen references, sprite shadow matches at commit, scratch restored:',counts)
