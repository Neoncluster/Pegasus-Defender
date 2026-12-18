"""Exercise all reachable fixed and loaned overlay shadow addresses on actual machine code."""
from check_binary import *
import random
c=fresh(); r=random.Random(6809)
codes=[30,31,*range(33,90),*range(118,127)]
assert len(codes)==68
lo=L['OVSHADOW']; hi=L['GAMEINIT']; assert hi-lo==1552
assert L['OVSHADOWBASE']+30*16==lo and L['OVSHADOWBASE']+127*16==hi
cell=0xbe80;buf=L['BUFFER']; n=0
for code in codes:
 addr=L['OVSHADOWBASE']+code*16
 assert lo<=addr<=hi-16
 rows=bytes(r.randrange(256) for _ in range(16))
 for kind in ('new','changed','unchanged'):
  if kind=='changed':rows=bytes(v^0x5a if i%3==0 else v for i,v in enumerate(rows))
  if kind=='new':c.m[L['OVVALID']+code]=0
  before=bytes(c.m[lo:hi]);sentinels=(c.m[lo-1],c.m[hi]);c.set('BXCODE',code);c.w16(L['BXCELL'],cell);c.m[cell]=32
  for k,v in enumerate(rows):c.m[buf+k*4]=v
  c.y=buf;invoke(c,'OVREADY')
  assert c.m[cell]==code and c.m[L['OVVALID']+code]==1
  assert bytes(c.pcg[code])==bytes(v^255 for v in rows)
  expected=bytearray(before);expected[addr-lo:addr-lo+16]=rows
  assert c.m[lo:hi]==expected and sentinels==(c.m[lo-1],c.m[hi]);assert c.s==0xbdff
  n+=1
print(f'{n} shadow uploads (new, changed, unchanged), all 68 reachable glyph codes, adjacent memory intact: PASS')
