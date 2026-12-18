"""Limited 6809 instruction interpreter + Pegasus PCG model for this binary.
Not MAME: no scan interrupts, PIA electrical timing, or cycle measurement.
Checks actual generated machine-code bytes against expected pixels and state.
"""
from pathlib import Path
import contextlib,io,runpy,random
P=Path(__file__).resolve().parent
with contextlib.redirect_stdout(io.StringIO()): g=runpy.run_path(str(P/'build.py'))
L=g['labels']; binary=(P/'defender_v013a.bin').read_bytes()
def signed(x,n=8):return x-(1<<n) if x&(1<<(n-1)) else x
class CPU:
 def __init__(self):
  self.m=bytearray(65536);self.m[0x9000:0x9000+len(binary)]=binary
  self.pcg=[bytearray(16) for _ in range(128)];self.pa=255;self.pb=2;self.keys=set();self.a=self.b=self.x=self.y=self.u=self.s=self.dp=0;self.pc=0x9000;self.n=self.z=self.v=self.c=False;self.minsp=0xffff;self.steps=0
 def r(self,a):
  a&=65535
  if 0xe200<=a<0xe400:return self.pcg[self.m[a-0x2400]&127][(~self.pa)&15]
  if a==0xe602:
   r=255
   for key,(row,mask) in g['key_matrix'].items():
    if key in self.keys and not self.pa&(1<<row):r&=~mask
   return ((r<<4)&255) if self.pb&8 else r
  return self.m[a]
 def w(self,a,v):
  a&=65535;v&=255
  if a==0xe600:self.pa=v
  elif a==0xe602:self.pb=v
  elif 0xe200<=a<0xe400:self.pcg[self.m[a-0x2400]&127][(~self.pa)&15]=v
  elif 0x9000<=a<0xc000:self.m[a]=v
  elif a not in (0xe601,0xe603):raise AssertionError(('unexpected write',hex(a),hex(self.pc)))
 def r16(self,a):return self.r(a)*256+self.r(a+1)
 def w16(self,a,v):self.w(a,v>>8);self.w(a+1,v)
 def f(self):v=self.r(self.pc);self.pc=(self.pc+1)&65535;return v
 def f16(self):return self.f()*256+self.f()
 def push(self,v,n):
  self.s-=n;self.minsp=min(self.minsp,self.s)
  if n==1:self.w(self.s,v)
  else:self.w16(self.s,v)
 def pop(self,n):
  v=self.r(self.s) if n==1 else self.r16(self.s);self.s+=n;return v
 @property
 def d(self):return self.a*256+self.b
 @d.setter
 def d(self,v):self.a=(v>>8)&255;self.b=v&255
 def nz(self,v,n=8):v&=(1<<n)-1;self.n=bool(v&(1<<(n-1)));self.z=v==0;return v
 def sub(self,a,b,n=8):
  v=a-b;r=self.nz(v,n);self.c=v<0;self.v=bool((a^b)&(a^r)&(1<<(n-1)));return r
 def add(self,a,b,n=8):
  v=a+b;r=self.nz(v,n);self.c=v>=(1<<n);self.v=bool((~(a^b))&(a^r)&(1<<(n-1)));return r
 def ix(self):
  p=self.f();reg=['x','y','u','s'][(p>>5)&3];v=getattr(self,reg)
  if p<128:return (v+signed(p&31,5))&65535
  m=p&31
  if m in (0,1):setattr(self,reg,(v+1+m)&65535);return v
  if m==4:return v
  off={5:lambda:signed(self.b),6:lambda:signed(self.a),8:lambda:signed(self.f()),9:lambda:signed(self.f16(),16),11:lambda:signed(self.d,16)}[m]()
  return (v+off)&65535
 def step(self):
  self.steps+=1;at=self.pc;o=self.f();pre=0
  if o==0x10:pre=o;o=self.f()
  if o==0x7e:self.pc=self.f16();return
  if o==0xbd:dest=self.f16();self.push(self.pc,2);self.pc=dest;return
  if o==0x39:self.pc=self.pop(2);return
  if o in (0x34,0x35):
   m=self.f();regs=[(0x02,'a',1),(0x04,'b',1),(0x08,'dp',1),(0x10,'x',2),(0x20,'y',2),(0x40,'u',2),(0x80,'pc',2)]
   for bit,r,n in (reversed(regs) if o==0x34 else regs):
    if m&bit:
     if o==0x34:self.push(getattr(self,r),n)
     else:setattr(self,r,self.pop(n))
   return
  if o==0x1d:self.d=self.nz(signed(self.b),16);return
  if o==0x1f:
   p=self.f();rr={0:'d',1:'x',2:'y',3:'u',4:'s',5:'pc',8:'a',9:'b',11:'dp'};setattr(self,rr[p&15],getattr(self,rr[p>>4]));return
  if 0x20<=o<=0x2f:
   v=signed(self.f());take={0x20:True,0x22:not(self.c or self.z),0x23:self.c or self.z,0x24:not self.c,0x25:self.c,0x26:not self.z,0x27:self.z,0x2b:self.n}[o]
   if take:self.pc=(self.pc+v)&65535
   return
  if o in (0x30,0x31):
   q=self.ix();setattr(self,'x' if o==0x30 else 'y',q);self.z=q==0;return
  if o==0x3a:self.x=(self.x+self.b)&65535;return
  if o==0x3d:self.d=self.a*self.b;self.z=self.d==0;self.c=bool(self.b&128);return
  if o<0x10 or 0x40<=o<0x60:
   if o<16:addr=(self.dp<<8)|self.f();v=self.r(addr);reg=None
   else:reg='a' if o<0x50 else 'b';v=getattr(self,reg)
   k=o&15;store=True
   if k==3:v=self.nz(~v);self.c=True;self.v=False
   elif k==4:self.c=bool(v&1);v=self.nz(v>>1);self.n=False
   elif k==6:old=self.c;self.c=bool(v&1);v=self.nz((v>>1)|(128 if old else 0))
   elif k==7:self.c=bool(v&1);v=self.nz((v>>1)|(v&128))
   elif k==8:self.c=bool(v&128);v=self.nz(v<<1)
   elif k==10:v=self.nz(v-1);self.v=v==127
   elif k==12:v=self.nz(v+1);self.v=v==128
   elif k==13:self.nz(v);self.v=False;store=False
   elif k==15:v=self.nz(0);self.v=self.c=False
   else:raise AssertionError(('unary',hex(at),hex(o)))
   if store:
    if reg:setattr(self,reg,v)
    else:self.w(addr,v)
   return
  # 6809 A/B arithmetic and load/store families.
  mode=(o>>4)&3;k=o&15;group=o>=0xc0;reg='b' if group else 'a';n=8;operation=None
  if k==3:reg='d';n=16;operation='cmp' if pre else 'add' if group else 'sub'
  elif k==12:reg='d' if group else 'x';n=16;operation='load' if group else 'cmp'
  elif k==13 and group:reg='d';n=16;operation='store'
  elif k in (14,15):reg=('s' if group else 'y') if pre else ('u' if group else 'x');n=16;operation='load' if k==14 else 'store'
  else:operation={0:'sub',1:'cmp',4:'and',5:'bit',6:'load',7:'store',10:'or',11:'add'}[k]
  if mode==0:v=self.f() if n==8 else self.f16();addr=None
  else:
   addr=((self.dp<<8)|self.f()) if mode==1 else self.ix() if mode==2 else self.f16();v=self.r(addr) if n==8 else self.r16(addr)
  old=getattr(self,reg)
  if operation=='store':
   (self.w if n==8 else self.w16)(addr,old);self.nz(old,n);self.v=False;return
  if operation=='cmp':self.sub(old,v,n);return
  if operation=='bit':self.nz(old&v,n);self.v=False;return
  if operation=='load':r=self.nz(v,n);self.v=False
  elif operation=='sub':r=self.sub(old,v,n)
  elif operation=='add':r=self.add(old,v,n)
  elif operation=='and':r=self.nz(old&v,n);self.v=False
  elif operation=='or':r=self.nz(old|v,n);self.v=False
  setattr(self,reg,r)
 def to(self,addr,limit=100000):
  for _ in range(limit):
   self.step()
   if self.pc==addr:return
  raise AssertionError(('execution limit',hex(self.pc),hex(addr)))
 def get(self,n):return self.r16(L[n]) if n in g['WORLD'] else self.m[L[n]]
 def set(self,n,v):
  if n in g['WORLD']:self.w16(L[n],v&2047)
  else:self.m[L[n]]=v&255
 def frame(self,keys=()):
  self.keys=set(keys);self.rad_updated=self.get('PHASE')%4==0;self.to(L['MAIN']);
  if not hasattr(self,'rad_expected'):self.rad_expected=set()
  if self.rad_updated:expected(self)
 def pixels(self):
  out=set()
  for cell in range(512):
   code=self.m[0xbe00+cell];x=cell%32*8;y=cell//32*16
   for r,raw in enumerate(self.pcg[code&127]):
    bits=raw if code&128 else raw^255
    for j in range(8):
     if bits&(128>>j):out.add((x+j,y+r))
  return out
c=CPU();c.to(L['MAIN']);assert c.s==0xbdff
for glyph,code in g['atlas'].items():
 if code<0x60:assert bytes(v^255 for v in c.pcg[code])==glyph,code
print('Machine code: all 64 initial cache glyphs exactly match V0.04 terrain atlas.')
def expected(c):
 cam=c.get('CAM');face=c.get('FACE');x=c.get('XP');y=c.get('YP');carry=c.get('CARRY');phase=(c.get('PHASE')-1)&3;keys=c.get('KEYS')
 points={(i,g['world'][(cam+i)&2047]) for i in range(256)}
 human=[{0,1},{1},{1,2},{0,1,2},{0,1,2},{0,1},{0,1},{0,1}]
 for hid,(wx,hy) in enumerate(g['humans'],1):
  wx=c.get(f'H{hid}X')
  if carry!=hid and c.get('EABDUCT')!=hid and c.get('FALLID')!=hid and not c.get(f'H{hid}LOST'):
   points|={((wx-cam+dx)&2047,hy+dy) for dy,row in enumerate(human) for dx in row if ((wx-cam+dx)&2047)<256}
 frames=g['thrust'] if keys&16 else g['idle'];f=frames[phase]
 rows=[g['hull'][0]]+[g['hull'][j+1]|{15+i for i,p in enumerate(row) if p=='1'} for j,row in enumerate(f)]
 origin=x-9*face
 points|={(origin+(23-i if face else i),y+j) for j,row in enumerate(rows) for i in row if y+j<256}
 if carry:points|={(x+6+i,y+6+j) for j,row in enumerate(human) for i in row if y+6+j<256}
 if c.r16(L['EOLD']):
  points|={((c.get('EX')-cam+dx)&2047,c.get('EY')+dy) for dy,bits in enumerate(g['mutant_art'] if c.get('EMUT') else g['lander_art']) for dx in range(9) if bits&(32768>>dx) and c.get('EY')+dy<256 and ((c.get('EX')-cam+dx)&2047)<256}
  if c.get('EABDUCT'):
   points|={((c.get('EX')-cam+3+dx)&2047,c.get('EY')+7+dy) for dy,row in enumerate(human) for dx in row if c.get('EY')+7+dy<256 and ((c.get('EX')-cam+3+dx)&2047)<256}
 if c.r16(L['FOLD']) and c.get('FALLID'):
  points|={((c.get('FX')-cam+dx)&2047,c.get('FY')+dy) for dy,row in enumerate(human) for dx in row if c.get('FY')+dy<256 and ((c.get('FX')-cam+dx)&2047)<256}
 # Laser ignores ship footprint exactly as V0.04; other background objects merge.
 lasold=c.r16(L['LASOLD']);
 if lasold:
  ly=c.get('LASY');base=(y//16)*32+origin//8;ship={base+32*r+i for r in range(min(2,16-y//16)) for i in range(4)}
  for cell in range(lasold-0xbe00,lasold-0xbe00+4):
   if cell not in ship:points|={(cell%32*8+j,ly) for j in range(8)}
 age=c.get('BAGE')
 if age>1:
  points|={((c.get('BXWORLD')-cam+dx)&2047,c.get('BYCENTER')+dy) for dx,dy in g['burst_frames'][age-1] if 32<=c.get('BYCENTER')+dy<256 and ((c.get('BXWORLD')-cam+dx)&2047)<256}
 # Radar is updated once every four updates. Keep independent expected snapshot.
 if c.rad_updated:
  rp={(xx,min(14,max(11,12+(sum(g['world'][xx*16:xx*16+16])//16-224)//8))) for xx in range(128)}
  def mark(wx,yy):rp.add(((wx&2047)//16,yy))
  for off in (0,255):
   for yy in (0,1,2,15):mark(cam+off,yy)
  py=y//16-1;mark(cam+x+6,py);mark(cam+x+6,py-1);mark(cam+x+22,py)
  for hid in (1,2):
   if carry!=hid and c.get('EABDUCT')!=hid and c.get('FALLID')!=hid and not c.get(f'H{hid}LOST'):
    mark(c.get(f'H{hid}X'),13);mark(c.get(f'H{hid}X'),14)
  if carry:mark(cam+x+6,py+1)
  if c.get('FALLID'):mark(c.get('FX'),c.get('FY')//16-1)
  if not c.get('EWAIT'):
   ey=c.get('EY')//16-1;mark(c.get('EX')+4,ey)
   if c.get('EABDUCT'):ey+=1;mark(c.get('EX')+4,ey)
   if c.get('EMUT'):mark(c.get('EX')+20,ey)
  c.rad_expected={(xx+64,yy) for xx,yy in rp}
 points|=c.rad_expected
 return points

def check(c):
 actual=c.pixels();exp=expected(c)
 assert actual==exp,(c.get('CAM'),c.get('XP'),c.get('YP'),c.get('FACE'),c.get('CARRY'),list(actual-exp)[:12],list(exp-actual)[:12]);assert c.s==0xbdff
def invoke(c,name):
 c.push(0x8fff,2);c.pc=L[name];c.to(0x8fff)
for cam in range(2048):
 c.set('CAM',cam);invoke(c,'TERRDRAW')
 for col in range(32):
  for r in range(2):
   code=c.m[0xbfc0+r*32+col]
   assert 0x20<=code<0x60
   for y in range(16):
    want=sum(128>>j for j in range(8) if g['world'][(cam+8*col+j)&2047]==224+16*r+y)
    assert (c.pcg[code][y]^255)==want,(cam,col,r,y)
print('All 2,048 camera positions: actual terrain routine matches pixels including seam.')
for cam in [0,1,248,255,256,257,510,511,512,1024,1190,1792,2040,2047]:
 c=CPU();c.to(L['MAIN']);c.set('CAM',cam);c.set('EWAIT',64)
 for sx in [0,1,7,8,127,248,249,255,256,257,2040,2041,2047]:
  c.set('EWAIT',0);c.set('EMUT',0);c.set('EX',cam+sx);c.set('EY',48);c.set('PHASE',1);c.frame();check(c)
print('182 integrated lander edge, visibility, seam and world-position frames pass.')
for cam in [0,1,255,256,511,1023,1024,2046,2047]:
 for vel in [-16,-5,-1,0,1,5,16]:
  for frac in range(4):
   c.set('CAM',cam);c.set('VEL',vel);c.set('FRAC',frac);invoke(c,'CAMSTEP')
   assert c.get('CAM')==(cam+(vel+frac)//4)&2047 and c.get('FRAC')==(vel+frac)%4
print('252 machine-code camera fixed-point cases pass.')
for hid,(wx,hy) in enumerate(g['humans'],1):
 for face in (0,1):
  for distant in (0,256,1024):
   c=CPU();c.to(L['MAIN']);c.set('EWAIT',64);c.set('FACE',face);c.set('XP',80 if face else 160);c.set('CAM',wx-c.get('XP')-6+distant);c.set('YP',hy-6);c.frame();check(c)
   assert c.get('CARRY')==(hid if distant==0 else 0),(hid,face,distant,c.get('CARRY'))
print('12 pickup checks pass, including rejecting false pickup in other world sectors.')
c=CPU();c.to(L['MAIN']);c.set('CAM',600);c.set('EX',109);c.set('EY',234);c.set('PHASE',0);c.frame();check(c);c.frame();check(c);assert c.get('EABDUCT')==1 and c.r16(L['EOLD'])==0
for t in range(425):
 c.frame()
 if c.get('EMUT'):break
assert c.get('EMUT') and c.get('H1LOST');check(c)
print('Offscreen abduction, ascent and mutation pass.')
for cam,ex,delta in [(0,140,3),(0,180,-3),(1900,2047,3),(1850,3,-3),(800,100,3),(800,1400,-3)]:
 c=CPU();c.to(L['MAIN']);c.set('EMUT',1);c.set('EX',ex);c.set('CAM',cam);c.set('EY',70);c.frame();check(c);assert c.get('EX')==(ex+delta)&2047,(cam,ex,c.get('EX'))
print('Six mutant pursuit cases across world sectors and seam pass.')
for cam in [0,256,1024,2000]:
 for off in [0,256,1024]:
  c=CPU();c.to(L['MAIN']);c.set('CAM',cam);c.set('EX',cam+140+off);c.set('EY',102);c.set('PHASE',1);c.frame(('SPACE',));check(c);assert c.get('EWAIT')==(64 if off==0 else 0)
  if not off:
   for age in range(2,17):c.frame(('K',));check(c)
print('12 laser cases and 60 explosion frames pass.')
for cam in [0,256,1024,2000]:
 c=CPU();c.to(L['MAIN']);c.set('CAM',cam);c.set('EWAIT',64);c.set('FALLID',1);c.set('FX',cam+166);c.set('FY',100);c.set('DROPY',100);c.set('YP',100);c.frame();check(c);assert c.get('CARRY')==1
 for _ in range(69):c.frame(('A',));check(c)
 assert c.get('CARRY')==0 and c.get('H1X')==(cam+166)&2047 and c.get('RESCUES')==1
print('Four full midair rescue/delivery paths pass.')
for cam in [0,256,2000]:
 for sx in [0,1,7,248,255,256,2040,2047,1024]:
  c=CPU();c.to(L['MAIN']);c.set('CAM',cam);c.set('FALLID',1);c.set('FX',cam+sx);c.set('FY',100);c.set('DROPY',100);c.set('EWAIT',64);c.set('BAGE',7);c.set('BXWORLD',cam+sx);c.set('BYCENTER',100);c.set('YP',160)
  for _ in range(3):c.frame();check(c)
print('81 fall/explosion edge and offscreen frames pass.')
# Radar pixel projection exhaustive, including wrap and last tile.
c=CPU();c.to(L['MAIN']);rb=L['RADBUF']
for wx in range(2048):
 for ry in (0,7,15):
  c.m[rb:rb+256]=bytes(256);c.d=wx;c.set('RRY',ry);invoke(c,'RPOINT')
  ex=bytearray(256);sx=wx//16;ex[(sx//8)*16+ry]=128>>(sx%8)
  assert c.m[rb:rb+256]==ex,(wx,ry)
print('6,144 radar point projections: every world coordinate at three scanlines passes.')
# Test the ceiling with real frame loop, including active explosions.
c=CPU();c.to(L['MAIN']);c.set('EWAIT',255);c.set('BAGE',3);c.set('BXWORLD',160);c.set('BYCENTER',32);c.set('YP',34)
for _ in range(20):
 c.frame(('Q','SPACE'));check(c);assert c.get('YP')>=32
 assert all(y>=32 or 64<=x<192 and y<16 for x,y in c.pixels())
assert c.get('YP')==32
# Mutation happens at y=40, not in radar or margin.
c=CPU();c.to(L['MAIN']);c.set('EABDUCT',1);c.set('ETARGET',1);c.set('EY',42);c.set('EX',109);c.set('PHASE',0)
for _ in range(5):
 c.frame();check(c)
 if c.get('EMUT'):break
assert c.get('EMUT') and c.get('EY')==40 and c.get('H1LOST')
print('Player ceiling y=32, mutation y=40, scanner/margin protection and clipped explosion pass.')
# Cache invariant: no radar slots used for terrain, and all resident mappings reversible.
c=CPU();c.to(L['MAIN']);c.set('EWAIT',255)
for cam in [0,1,4,8,255,256,511,512,1023,1024,1536,2044,2047,0]:
 c.set('CAM',cam);c.frame();check(c)
 for v in range(0x20,0x78):
  phys=c.m[L['TVMAP']+v]
  if phys:assert 0x20<=phys<0x60 and c.m[L['TRMAP']+phys]==v
 assert list(c.m[0xbe08:0xbe18])==list(range(0x60,0x70))
print('Radar/terrain slot separation and cache mapping invariants pass.')
print('Limited interpreter only; no scan IRQs or cycle timing, no MAME execution.')

# Exhaustively exercise the new vertical step on actual machine code.
c=CPU();c.to(L['MAIN']);c.set('EWAIT',255)
for y in range(32,251):
 for keys in (0,4,8,12):
  c.set('YP',y);c.set('KEYS',keys);invoke(c,'MOVE')
  want=max(32,y-4) if keys&4 else y
  if keys&8:want=min(250,want+4)
  assert c.get('YP')==want,(y,keys,c.get('YP'),want)
print('876 vertical movement and ceiling/floor cases pass (4 pixels per update).')
# Start the player above an aligned falling human: the old equal speed
# could not close this gap. Run the complete game loop and pixel checks.
for cam in (0,256,2000):
 c=CPU();c.to(L['MAIN']);c.set('CAM',cam);c.set('EWAIT',255);c.set('FALLID',1);c.set('FX',cam+166);c.set('FY',130);c.set('DROPY',130);c.set('YP',90)
 for t in range(24):
  c.frame(('A',));check(c)
  if c.get('CARRY'):break
 assert c.get('CARRY')==1,(cam,c.get('YP'),c.get('FY'))
 assert t<20
 print('Descending rescue: camera',cam,'caught in',t+1,'updates.')
 for t in range(50):
  c.frame(('A',));check(c)
  if not c.get('CARRY'):break
 assert c.get('RESCUES')==1
print('Three faster descent, midair catch, delivery and display checks pass.')
