"""Watch individual terrain PCG writes, not merely final rendered frames."""
from pathlib import Path
from check_binary import CPU,L,g
c=CPU();c.to(L['MAIN']);old=CPU.w
stats={'writes':0,'misses':0};active=False

def w(self,a,v):
 if active and 0xe200<=a<0xe400:
  cell=a-0x2400;code=self.m[cell]&127
  assert 0xbfc0<=cell<0xc000,hex(cell)
  assert cell==self.r16(L['RTDEST'])+L['TGRIDDELTA'],hex(cell)
  assert 0x21<=code<0x60,hex(code)
  assert all(self.m[a]!=code for a in old_refs if a!=cell and a not in changed),(self.get('CAM'),code)
  changed.add(cell)
  stats['writes']+=1
 if active and 0xbfc0<=a<0xc000:
  assert L['TCOPYLOOP']<=self.pc<=L['TCOPYLOOP']+10 or L['TALLOC']<=self.pc<L['RAWUPLOAD'],(hex(self.pc),hex(a))
 if active and 0xbe00<=a<0xbfc0:raise AssertionError(('non-terrain screen write',hex(a)))
 return old(self,a,v)
CPU.w=w
# Prove there are enough physical slots even on arbitrary camera jumps.
views={frozenset(g['maps'][r][(g['blocks'][(cam//8+j)%256]+cam%8)&127] for r in range(2) for j in range(32)) for cam in range(2048)}
max_union=max(len(a|b) for a in views for b in views);assert max_union<=64
print('Maximum union of any two terrain views:',max_union,'of 64 slots including blank.')
active=True
for cam in list(range(0,2048,8))+list(range(2047,-1,-31)):
 old_refs={a for a in range(0xbfc0,0xc000)};changed=set();c.set('CAM',cam);c.push(0x8fff,2);c.pc=L['TERRDRAW'];c.to(0x8fff)
 assert c.m[0xbe3f]==0x20
 for r in range(2):
  for j in range(32):
   expected=g['reverse'][g['maps'][r][(g['blocks'][(cam//8+j)%256]+cam%8)&127]]
   code=c.m[0xbfc0+r*32+j];assert bytes(v^255 for v in c.pcg[code])==expected
print('323 terrain transitions,',stats['writes'],'individual PCG writes: old terrain references protected except intended destination; no non-terrain screen writes; final pixels match.')
