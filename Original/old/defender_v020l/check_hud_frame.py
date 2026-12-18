from check_binary import *
from PIL import Image
frame={(x,17) for x in range(256)}|{(x,0) for x in range(64,192) if x not in (118,119,136,137)}|{(x,y) for x in (64,191) for y in range(16)}
def verify(c):
 assert frame<=c.pixels()
 assert not any((x,0) in c.pixels() for x in (118,119,136,137))
 assert c.m[0xbe1b]==0x7f and c.m[0xbe19]==0x20
 assert bytes(c.pcg[0x5f])==bytes([255,0]+[255]*14)
 assert all(c.m[0xbe20+x]==0x5f for x in range(32))
 assert not any(y==16 for x,y in c.pixels())
 assert {(x,15) for x in range(120,136)}<=c.pixels()
 assert not any(y==15 and 64<x<191 and not 120<=x<136 for x,y in c.pixels()), "radar bottom rule still merged"
 assert not c.m[L['OVCLASS']+0x5f]
c=fresh();c.frame();verify(c)
invoke(c,'BXERASE');before=bytes(c.m[0xbe00:0xc000]);pcg=bytes(c.pcg[0x5f])
for n in range(44):
 c.x=0xbe40+n;invoke(c,'OVALLOC');assert c.get('BXCOUNT')==n+1
assert c.get('LOANCOUNT')==11
assert len(set(c.m[L['BXCODES']:L['BXCODES']+44]))==44
assert 0x5f not in c.m[L['BXCODES']:L['BXCODES']+44]
c.x=0xbe40+44;invoke(c,'OVALLOC');assert c.get('BXCOUNT')==44
invoke(c,'BXERASE');assert c.get('LOANCOUNT')==0 and bytes(c.m[0xbe00:0xc000])==before and bytes(c.pcg[0x5f])==pcg
verify(c)
print('44 unique overlay allocations, 11 terrain loans, release and fixed HUD glyph: PASS')
for cam in (0,7,1023,2047,199,1200):
 c.set('CAM',cam);invoke(c,'RADAR');verify(c)
invoke(c,'WHITEFLASH');verify(c)
print('Radar shifts and white flash restore full HUD frame: PASS')
# Exercise the new HUD background merge path and confirm exact restoration.
invoke(c,'BXERASE');before=c.pixels();buf=L['BUFFER'];c.m[buf:buf+64]=bytes(64);c.m[buf+12]=0x80;c.x=0xbe20;c.y=buf;invoke(c,'OVTILE');assert c.pixels()==before|{(0,19)};invoke(c,'BXERASE');assert c.pixels()==before;verify(c)
print('Overlay on divider tile preserves line and restores original background: PASS')
c=fresh();c.frame();verify(c)
im=Image.new('1',(256,256));
for xy in c.pixels():im.putpixel(xy,1)
im.resize((768,768),Image.Resampling.NEAREST).save(P/'gameplay_preview.png')
im.crop((0,0,256,19)).resize((1024,76),Image.Resampling.NEAREST).save(P/'hud_preview.png')
