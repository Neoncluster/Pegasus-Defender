from check_binary import *

def score(c):return int(''.join(map(str,c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6])))
def isolated():
 c=fresh()
 for k in range(42):setup(c,k,wait=255,age=0,abduct=0,fall=0,target=0)
 c.set('SHOTCOOL',0);return c
# Check every slot, including first/last and the four pod slots. Verify score,
# exact selected context, explosion start, player death and no double scoring.
for k in range(42):
 kind=0 if k<20 else 2 if k<25 else 3 if k<29 else 4 if k<41 else 5
 c=isolated();setup(c,k,ex=160,ey=100,wait=0,mutant=kind);invoke(c,'DAMAGE')
 assert c.get('LIVES')==2 and c.get('DEATH')==1 and context(c,k)[3]==255 and context(c,k)[7]==1,(k,context(c,k),c.get('EINDEX'))
 assert score(c)==[150,150,250,1000,150,200][kind]
 assert c.get('EINDEX')==k
 if kind==3:
  slots=range(29+(k-25)*3,32+(k-25)*3);assert [context(c,j)[3] for j in slots]==[1,4,7]
 else:assert all(context(c,j)[3]==255 for j in range(42))
 before=score(c);invoke(c,'DAMAGE');assert score(c)==before and c.get('LIVES')==2
print('42 collision slots: both explosions, normal points once, correct Pod splitting, no collateral kills: PASS')
# Mutant at world seam, abductor drops human, and immunity does not destroy either.
c=isolated();c.set('CAM',1900);setup(c,0,ex=12,ey=100,wait=0,mutant=1);invoke(c,'DAMAGE');assert score(c)==150 and context(c,0)[7]==1
c=isolated();setup(c,5,ex=160,ey=100,wait=0,abduct=1,target=1);invoke(c,'BUILDHMAP');invoke(c,'DAMAGE');assert context(c,5)[11]==1 and context(c,5)[5]==0 and c.get('HUMLEFT')==10
c=isolated();setup(c,0,ex=160,ey=100,wait=0);c.set('SHOTCOOL',2);invoke(c,'DAMAGE');assert c.get('SHOTCOOL')==1 and not c.get('DEATH') and context(c,0)[3]==0 and score(c)==0
print('Mutant wraparound, abducted human release, respawn immunity: PASS')
# In-game source sprite and bonus sprite are identical, with no scaling.
c=isolated();c.set('WAVETIME',1);c.set('HUMLEFT',10);invoke(c,'WAVESUMMARY')
for n in range(1,11):
 c.set('WAVETIME',3*n);invoke(c,'WAVESUMMARY')
 x=50+(n-1)*16;y=132
 actual={(px-x,py-y) for px,py in c.pixels() if x-2<=px<x+6 and 128<=py<144}
 expected={(i,j) for j,row in enumerate(g['human_art']) for i in range(3) if row&(128>>i)}
 assert actual==expected,(n,actual,expected)
 assert bytes(v^255 for v in c.pcg[g['arc_human_code']])==bytes([0]*4+[v>>2 for v in g['human_art']]+[0]*4)
print('Ten native 3x8 humanoids, identical to gameplay pixel pattern: PASS')
# Save actual rendered bonus screen.
from PIL import Image
im=Image.new('1',(256,256))
for xy in c.pixels():im.putpixel(xy,1)
im.resize((768,768),Image.Resampling.NEAREST).save(P/'bonus_screen_preview.png')
