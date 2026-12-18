from check_binary import *
HEIGHTS='01210012100000121000001210000121000001000012100100000000000000001210000010000001000001210012100000001210000010001001210000000000'
LIFE=['0110000000','0111000000','1111111100','1111111111']
BOMB=['101110','011111','101110']
FONT=[s.split('/') for s in ['11111/10011/10011/10011/10011/10011/11111','00111/01111/11011/00011/00011/00011/00011','11111/10011/00011/00110/01000/10000/11111','11111/00011/00011/01111/00011/00011/11111','00111/01011/10011/11111/00011/00011/00011','11111/11000/11000/11111/00001/00001/11111','11111/11000/11000/11111/11001/11001/11111','11111/00011/00011/00110/01100/11000/11000','11111/11001/11001/01110/11001/11001/11111','11111/11001/11001/11111/00001/00001/11111']]
def test_radar():
 c=fresh();c.frame()
 for cam in list(range(0,2048,16))+[2047,1,15,17]:
  c.set('CAM',cam);invoke(c,'RADAR');offset=(cam//16-56)%128
  rp={(x,14-int(HEIGHTS[(x+offset)%128])) for x in range(128)}
  def mark(wx,y):rp.add((((wx&2047)//16-offset)%128,y))
  if not c.get('DEATH'):
   for dx in (6,22):
    for y in (c.get('YP')//16-1,c.get('YP')//16-2):mark(cam+c.get('XP')+dx,y)
  ctx=[context(c,k) for k in range(42)]
  for h in range(1,11):
   if not c.get(f'H{h}LOST') and c.get('CARRY')!=h and not c.m[L['EXTRACARRY']+h] and not any(e[5]==h or e[11]==h for e in ctx):
    for y in (13,14):mark(c.get(f'H{h}X'),y)
  if c.get('CARRY'):mark(cam+c.get('XP')+6,c.get('YP')//16)
  for e in ctx:
   if e[11]:mark(e[12]*256+e[13],e[14]//16-1)
   if not e[3]:
    x=e[0]*256+e[1];y=e[2]//16-1;mark(x+4,y)
    if e[5]:mark(x+4,y+1)
    if e[6]==1:mark(x+20,y+bool(e[5]))
  rp={(x,y+3) for x,y in rp}
  rp|={(x,1) for x in range(128)}|{(x,y) for x in (0,127) for y in range(2,22)}|{(x,22) for x in range(128)}
  rp|={(x,y) for x in range(56,72) for y in (3,20)}|{(x,y) for x in (56,71) for y in (4,19)}
  actual={(x-64,y) for x,y in c.pixels() if 64<=x<192 and y<32}
  assert actual==rp,(cam,actual-rp,rp-actual)
 print('132 radar camera positions: exact revised terrain, fixed bracket, player and object marker projection: PASS')
def test_hud():
 c=fresh()
 for lives in range(4):
  for bombs in range(4):
   for start in range(10):
    digits=[(start+i)%10 for i in range(6)];c.set('LIVES',lives);c.set('BOMBS',bombs);c.m[L['SCOREDIGITS']:L['SCOREDIGITS']+6]=bytes(digits);invoke(c,'LIFEHUD')
    ep=set()
    def art(rows,x,y):ep.update((x+i,y+j) for j,r in enumerate(rows) for i,v in enumerate(r) if v=='1')
    for k in range(lives):art(LIFE,12*k+1,4)
    for k in range(bombs):art(BOMB,48,5+4*k)
    for k,digit in enumerate(digits):art(FONT[digit],6*k+1,11)
    ap={(x,y) for x,y in c.pixels() if x<64 and y<22};assert ap==ep,(lives,bombs,digits,ap-ep,ep-ap)
 print('160 HUD combinations: all ten numerals, 0–3 lives and 0–3 bombs: pixel-perfect PASS')
if __name__=='__main__':test_radar();test_hud()
