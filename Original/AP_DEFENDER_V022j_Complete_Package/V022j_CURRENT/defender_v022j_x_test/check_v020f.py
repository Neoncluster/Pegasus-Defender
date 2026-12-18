from check_binary import *
from collections import Counter
from PIL import Image
# Compare static bonus layout at every human count and bonus rate.
for wave in (1,2,3,4,5,99,255):
 for count in range(11):
  c=fresh();c.set('WAVE',wave);c.set('WAVETIME',1);c.set('HUMLEFT',count);invoke(c,'WAVESUMMARY')
  assert c.pixels()==summary_pixels(wave,0)
  for n in range(1,count+1):
   c.set('WAVETIME',3*n);invoke(c,'WAVESUMMARY');assert c.pixels()==summary_pixels(wave,n)
print('77 wave/count combinations, exact native font, tightened line spacing and human pixels: PASS')
# Final game over, preserved HUD, shared glyphs, static display, restart.
c=fresh();c.set('LIVES',0);c.set('DEATH',31);c.set('SCOREDIRTY',1)
c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6]=bytes([0,1,2,3,4,5]);invoke(c,'SCOREHUD');hud={p for p in c.pixels() if p[1]<32}
c.pc=L['MAIN'];c.frame();check(c);assert c.get('GAMEOVER')==1
assert {p for p in c.pixels() if p[1]<32}==hud
for ch in 'GAME OVER':
 if ch!=' ':
  k=g['arccodes'][ch];assert bytes(v^255 for v in c.pcg[k])==bytes(g['arcudg'][(k-0x21)*16:(k-0x21+1)*16])
for k in range(9): assert c.m[0xbe6c+k]==g['arccodes']['GAME OVER'[k]]
im=Image.new('1',(256,256));
for p in c.pixels():im.putpixel(p,1)
im.resize((768,768),Image.Resampling.NEAREST).save(P/'game_over_preview.png')
writes=Counter();original=c.w

def watch(a,v):
 if 0xe200<=a<0xe400:writes['pcg']+=1
 if 0xbe00<=a<0xc000:writes['screen']+=1
 original(a,v)
c.w=watch;before=c.pixels()
for _ in range(30):c.frame(('L','M','H'));assert c.pixels()==before
assert not writes,writes
c.w=original;c.frame(('SPACE',));assert c.get('LIVES')==3 and not c.get('GAMEOVER');c.frame();check(c)
print('GAME OVER uses shared arcade glyphs, retains HUD, 30 frames with zero screen/UDG writes, SPACE restart: PASS')
