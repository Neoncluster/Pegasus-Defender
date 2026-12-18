from check_binary import *

def clean(c,face,cam=0):
 invoke(c,'LASERASE')
 for k in range(42):setup(c,k,wait=255,age=0,abduct=0,fall=0)
 for n,v in [('CAM',cam),('XP',80 if face else 160),('YP',100),('FACE',face),('KEYS',32),('LASACTIVE',0)]:c.set(n,v)

def tick(c):
 invoke(c,'LASERASE');invoke(c,'LASER')
 return c.get('LASCOL') if c.get('LASACTIVE') else None

c=fresh()
for face in (0,1):
 clean(c,face);start=12 if face else 15
 seq=[tick(c) for _ in range(15)]
 assert seq==([12,16,20,24,27]*3 if face else [15,11,7,3,0]*3),seq
 c.set('KEYS',0)
 assert tick(c) is None
 print(('Right' if face else 'Left')+': 5 updates between shots, no blank refire update; release stops refiring: PASS')
# Position stationary enemies at each possible horizontal pixel in the beam's
# existing collision envelope, both directions and across world wrap.
count=0
for cam in (0,2040):
 for face in (0,1):
  for x in (range(88,256) if face else range(0,160)):
   clean(c,face,cam);setup(c,0,ex=cam+x,ey=102,wait=0)
   for _ in range(5):
    tick(c)
    if context(c,0)[3]==255:break
   assert context(c,0)[3]==255,(cam,face,x)
   assert c.get('LASACTIVE')==0
   count+=1
print(count,'stationary enemy positions, both directions and wrap seam: no gaps in existing hit envelope: PASS')
# Every attainable horizontal ship anchor position has a legal beam footprint,
# including partial final steps and bottom row.
count=0
for face in (0,1):
 for xp in range(80,161,2):
  clean(c,face);c.set('XP',xp);c.set('YP',250)
  for _ in range(10):
   col=tick(c);assert col is not None and 0<=col<=27
   assert 0xbfe0<=c.r16(L['LASOLD'])<=0xbffb
   count+=1
print(count,'beam placements at lower boundary during reversals: PASS')
