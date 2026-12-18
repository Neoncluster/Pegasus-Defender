from check_binary import *
from PIL import Image
import xml.etree.ElementTree as ET
from collections import Counter
# Exact static layout from the user-approved vector, not from the renderer.
ns='{http://www.w3.org/2000/svg}'
ref={}
for group in ET.parse(P/'approved_hud_reference.svg').getroot().findall(ns+'g'):
    pts=set()
    for rect in group:
        x,y,w,h=(int(rect.get(k,'1')) for k in ('x','y','width','height'))
        pts.update((a,b) for a in range(x,x+w) for b in range(y,y+h))
    ref[group.get('id')]=pts
frame=ref['radar-frame']|ref['radar-reticule']|ref['divider']
fixed=frame|ref['lives']|ref['score']|ref['smart-bombs']|ref['wave-indicator']
reserved=set(range(14,30))|set(range(0x70,0x76))|{0x5f}|set(range(0x60,0x70))
def verify(c):
    pts={p for p in c.pixels() if p[1]<32}
    assert frame<=pts
    assert not any(y>=23 for x,y in pts)
    assert {p for p in pts if p[1]==22}==ref['divider']
    assert c.m[0xbe18]==0x7f and c.m[0xbe19]==0x75
    assert bytes(c.m[0xbe28:0xbe38])==bytes(range(14,30))
    assert bytes(c.m[0xbe20:0xbe25])==bytes(range(0x70,0x75))
    assert all(not c.m[L['OVCLASS']+n] for n in reserved)
c=fresh();c.frame();verify(c)
pts={p for p in c.pixels() if p[1]<32}
assert fixed<=pts
# Outside live radar content, every pixel must exactly match the approved layout.
assert {p for p in pts if not (65<=p[0]<=190 and 2<=p[1]<=21)}=={p for p in fixed if not (65<=p[0]<=190 and 2<=p[1]<=21)}
print('Exact approved static geometry, native sprites, score, bombs and wave positions; no stray pixels: PASS')
# Every wave label's two-cell output, including the second digit across the UDG boundary.
for wave in range(1,100):
    c.set('WAVE',wave);invoke(c,'WAVEHUD');expected={(195+x,10+y) for y in range(5) for x,b in enumerate('0'.join(g['tinyfont'][d][y] for d in f'{wave:02}')) if b=='1'}
    assert {(x,y) for x,y in c.pixels() if 192<=x<208 and 10<=y<15}==expected
print('99 wave indicators, two-cell boundary: PASS')
# Repeated radar refresh with unchanged state must perform zero PCG writes.
c=fresh();c.frame();invoke(c,'RADAR');before=c.pixels();writes=Counter();orig=c.w
def watch(a,v):
    if 0xe200<=a<0xe400:writes['pcg']+=1
    orig(a,v)
c.w=watch;invoke(c,'RADAR');assert c.pixels()==before and writes['pcg']==0;c.w=orig
print('Unchanged radar refresh performs zero UDG writes: PASS')
# Max terrain occupancy determines the exact guaranteed dynamic capacity.
views={cam:{g['maps'][r][(g['blocks'][(cam//8+j)%256]+cam%8)&127] for r in range(2) for j in range(32)}-{0x20} for cam in range(2048)}
maxcam=max(views,key=lambda x:len(views[x]));mincam=min(views,key=lambda x:len(views[x]))
for cam in (0,maxcam,mincam,2047,199,1200):
    c=fresh();c.set('CAM',cam);invoke(c,'TERRDRAW');invoke(c,'RADAR');verify(c)
    before=bytes(c.m[0xbe00:0xc000]);pcg={n:bytes(c.pcg[n]) for n in reserved}
    cap=min(44,11+57-len(views[cam]))
    for n in range(44):
        c.x=0xbe40+n;invoke(c,'OVALLOC');assert c.get('BXCOUNT')==min(n+1,cap)
    codes=set(c.m[L['BXCODES']:L['BXCODES']+cap]);assert len(codes)==cap and not codes&reserved
    assert c.get('LOANCOUNT')==cap-11
    invoke(c,'BXERASE');assert c.get('LOANCOUNT')==0 and bytes(c.m[0xbe00:0xc000])==before and all(bytes(c.pcg[n])==v for n,v in pcg.items())
    verify(c);invoke(c,'WHITEFLASH');verify(c)
    print(f'Camera {cam}: {cap} unique dynamic allocations, {cap-11} terrain loans, correct safe release and unchanged HUD: PASS')
# Edge-case effect cannot overwrite the HUD.
c=fresh();c.frame();invoke(c,'BXERASE');before=c.pixels();buf=L['BUFFER'];c.m[buf:buf+64]=bytes(64);c.m[buf+12]=0x80;c.x=0xbe20;c.y=buf;invoke(c,'OVTILE');assert c.pixels()==before
c.set('BXX',128);c.set('BYY',22);invoke(c,'BXPIX');assert c.pixels()==before
print('Effect clipping protects complete 32-line reserved HUD band: PASS')
c=fresh();c.frame();verify(c)
im=Image.new('1',(256,256))
for xy in c.pixels():im.putpixel(xy,1)
im.resize((768,768),Image.Resampling.NEAREST).save(P/'gameplay_preview.png')
im.crop((0,0,256,23)).resize((1536,138),Image.Resampling.NEAREST).save(P/'hud_preview.png')
