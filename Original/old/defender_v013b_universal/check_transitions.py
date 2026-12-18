"""Watch individual terrain PCG writes, not merely final rendered frames."""
from pathlib import Path
p=Path(__file__).with_name('check_binary.py');ns={'__file__':str(p)}
exec(p.read_text().split("c=CPU();c.to(L['MAIN']);assert")[0],ns)
CPU,L,g=ns['CPU'],ns['L'],ns['g'];c=CPU();c.to(L['MAIN']);old=CPU.w
stats={'writes':0,'misses':0};active=False

def w(self,a,v):
 if active and 0xe200<=a<0xe400:
  cell=a-0x2400;code=self.m[cell]&127
  assert cell==0xbe3f,hex(cell)
  assert 0x21<=code<0x60,hex(code)
  assert code not in self.m[0xbfc0:0xc000],(self.get('CAM'),code)
  stats['writes']+=1
 if active and 0xbfc0<=a<0xc000:
  assert L['TCOPYLOOP']<=self.pc<=L['TCOPYLOOP']+10,(hex(self.pc),hex(a))
 return old(self,a,v)
CPU.w=w
# Prove there are enough physical slots even on arbitrary camera jumps.
views={frozenset(g['maps'][r][(g['blocks'][(cam//8+j)%256]+cam%8)&127] for r in range(2) for j in range(32)) for cam in range(2048)}
max_union=max(len(a|b) for a in views for b in views);assert max_union<=64
print('Maximum union of any two terrain views:',max_union,'of 64 slots including blank.')
active=True
for cam in list(range(2048))+list(range(2047,-1,-4)):
 c.set('CAM',cam);c.push(0x8fff,2);c.pc=L['TERRDRAW'];c.to(0x8fff)
 assert c.m[0xbe3f]==0x20
 for r in range(2):
  for j in range(32):
   expected=g['reverse'][g['maps'][r][(g['blocks'][(cam//8+j)%256]+cam%8)&127]]
   code=c.m[0xbfc0+r*32+j];assert bytes(v^255 for v in c.pcg[code])==expected
print('2,560 terrain transitions,',stats['writes'],'individual PCG writes: no visible old terrain glyph overwritten; margin restored, final pixels match.')
