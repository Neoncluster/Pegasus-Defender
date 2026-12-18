from check_binary import *
from PIL import Image

def preview(c,name):
 im=Image.new('1',(256,256))
 for xy in c.pixels():im.putpixel(xy,1)
 im.resize((768,768),Image.Resampling.NEAREST).save(P/name)
c=CPU();c.keys={'SPACE'};c.to(L['TIRELEASE']);master=Image.open(P/'title_master.png').convert('1');assert c.pixels()=={(x,y) for y in range(256) for x in range(256) if master.getpixel((x,y))};preview(c,'title_preview.png')
c.to(L['TIRELEASE']);c.keys=set();c.to(L['TIPRESS']);c.to(L['TIPRESS']);c.keys={'SPACE'};c.to(L['MAIN']);assert c.s==0xbdff and c.get('LIVES')==3;c.frame();check(c);print('Exact title pixels, held FIRE rejected, release/press starts game: PASS',flush=True)
values=[100,123450,500,999990,123450,0,10000,999999,250,500000,123449];expected_scores=[]
for value in values:
 c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6]=bytes(map(int,f'{value:06}'));c.set('LIVES',0);c.set('DEATH',31);c.set('SCOREDIRTY',1);c.frame();assert c.get('GAMEOVER');expected_scores=sorted(expected_scores+[value],reverse=True)[:5];want=(expected_scores+[0]*5)[:5];actual=[int(''.join(map(str,c.m[L['HISCORES']+i*6:L['HISCORES']+i*6+6]))) for i in range(5)];assert actual==want,(actual,want);check(c);before=c.pixels();c.frame();assert c.pixels()==before;preview(c,'game_over_preview.png');c.frame(('SPACE',));assert c.get('LIVES')==3 and not c.get('GAMEOVER');assert c.s==0xbdff;c.frame();check(c)
print('11 complete game-over/restart sessions, ranking, ties, zero, six digits, persistence, pixel layout: PASS',flush=True)
c=fresh();c.frame();c.set('HUMLEFT',0)
for i in range(1,11):c.set(f'H{i}LOST',1)
c.to(L['WFWAIT'],limit=400000);assert c.y==0x1000 and len(c.pixels())==65536
c.to(L['PFLASHGAP'],limit=400000);assert c.y==0x2000
between=bytes(c.m[0xbe00:0xc000]);assert len(c.pixels())<65536
for flash in range(2,5):
 c.to(L['WFWAIT'],limit=400000);assert c.y==0x1000 and len(c.pixels())==65536
 c.to(L['WFRESTORE'],limit=400000)
 if flash<4:
  c.to(L['PFLASHGAP'],limit=400000);assert c.y==0x2000 and bytes(c.m[0xbe00:0xc000])==between
c.to(L['SPACEMUTATE'],limit=400000);assert bytes(c.m[0xbe00:0xc000])==between
c.to(L['MAIN'],limit=400000);assert c.get('SPACEWORLD') and not c.get('HUMLEFT');assert c.m[L['TSCREEN']:L['TSCREENEND']]==bytes([32])*64;check(c);assert c.minsp>=0xbbc0;print('Four white flashes, final empty terrain, stack safety, gameplay rendering: PASS',flush=True)
print('Binary end',hex(0x5000+len(binary)),'exclusive, remaining',0xbbc0-0x5000-len(binary),'bytes')
