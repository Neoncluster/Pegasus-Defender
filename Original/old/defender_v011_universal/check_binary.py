"""Limited 6809 instruction interpreter + Pegasus PCG model for this binary.
Not MAME: no scan interrupts, PIA electrical timing, or cycle measurement.
Checks actual generated machine-code bytes against expected pixels and state.
"""
from pathlib import Path
import contextlib,io,runpy,random
P=Path(__file__).resolve().parent
with contextlib.redirect_stdout(io.StringIO()): g=runpy.run_path(str(P/'build.py'))
L=g['labels']; binary=(P/'defender_v011.bin').read_bytes()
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
  if m==0:setattr(self,reg,(v+1)&65535);return v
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
  if k==3:reg='d';n=16;operation='add' if group else 'sub'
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
 def get(self,n):return self.m[L[n]]
 def set(self,n,v):self.m[L[n]]=v&255
 def frame(self,keys=()):self.keys=set(keys);self.to(L['MAIN'])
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
for glyph,code in g['atlas'].items():assert bytes(v^255 for v in c.pcg[code])==glyph,code
print('Machine code: all 88 initialized PCG glyphs exactly match V0.04 terrain atlas.')
def expected(c):
 cam=c.get('CAM');face=c.get('FACE');x=c.get('XP');y=c.get('YP');carry=c.get('CARRY');phase=(c.get('PHASE')-1)&3;keys=c.get('KEYS')
 points={(i,g['heights'][(cam+i)&127]) for i in range(256)}
 human=[{0,1},{1},{1,2},{0,1,2},{0,1,2},{0,1},{0,1},{0,1}]
 for hid,(wx,hy) in enumerate(g['humans'],1):
  wx=c.get(f'H{hid}X')
  if carry!=hid and c.get('EABDUCT')!=hid and c.get('FALLID')!=hid and not c.get(f'H{hid}LOST'):
   points|={((wx-cam+dx)&255,hy+dy) for dy,row in enumerate(human) for dx in row}
 frames=g['thrust'] if keys&16 else g['idle'];f=frames[phase]
 rows=[g['hull'][0]]+[g['hull'][j+1]|{15+i for i,p in enumerate(row) if p=='1'} for j,row in enumerate(f)]
 origin=x-9*face
 points|={(origin+(23-i if face else i),y+j) for j,row in enumerate(rows) for i in row if y+j<256}
 if carry:points|={(x+6+i,y+6+j) for j,row in enumerate(human) for i in row if y+6+j<256}
 if c.r16(L['EOLD']):
  points|={((c.get('ESX')+dx)&255,c.get('EY')+dy) for dy,bits in enumerate(g['mutant_art'] if c.get('EMUT') else g['lander_art']) for dx in range(9) if bits&(32768>>dx) and c.get('EY')+dy<256}
  if c.get('EABDUCT'):
   points|={((c.get('ESX')+3+dx)&255,c.get('EY')+7+dy) for dy,row in enumerate(human) for dx in row if c.get('EY')+7+dy<256}
 if c.r16(L['FOLD']) and c.get('FALLID'):
  points|={((c.get('FX')-cam+dx)&255,c.get('FY')+dy) for dy,row in enumerate(human) for dx in row if c.get('FY')+dy<256}
 # Laser ignores ship footprint exactly as V0.04; other background objects merge.
 lasold=c.r16(L['LASOLD']);
 if lasold:
  ly=c.get('LASY');base=(y//16)*32+origin//8;ship={base+32*r+i for r in range(min(2,16-y//16)) for i in range(4)}
  for cell in range(lasold-0xbe00,lasold-0xbe00+4):
   if cell not in ship:points|={(cell%32*8+j,ly) for j in range(8)}
 age=c.get('BAGE')
 if age>1:
  points|={((c.get('BXWORLD')-cam+dx)&255,c.get('BYCENTER')+dy) for dx,dy in g['burst_frames'][age-1] if 16<=c.get('BYCENTER')+dy<256}
 return points

def check(c):
 actual=c.pixels();exp=expected(c)
 assert actual==exp,(c.get('CAM'),c.get('XP'),c.get('YP'),c.get('FACE'),c.get('CARRY'),list(actual-exp)[:12],list(exp-actual)[:12]);assert c.s==0xbdff
# Exact machine-code execution, all camera alignments incl. wrap at screen edges.
for cam in range(256):
 c.set('CAM',cam);c.set('YP',100);c.set('VEL',0);c.set('FRAC',0);c.frame();check(c)
print('Machine code: 256 camera positions, both standing humanoids and terrain pixels pass.')
# Pick up each person from both facings, then climb while firing and reversing.
c=CPU();c.to(L['MAIN'])
for hid,(world,hy) in enumerate(g['humans'],1):
 for face in (0,1):
  c.set('CARRY',0);c.set('FACE',face);c.set('XP',80 if face else 160);c.set('CAM',world+1-c.get('XP')-7);c.set('YP',hy-6);c.set('VEL',0);c.set('FRAC',0);c.frame();assert c.get('CARRY')==hid;check(c)
  for t in range(32):c.frame(('Q','SPACE','K' if t<16 else 'L'));check(c)
print('Machine code: four pickup cases and 128 carrying/laser/reversal frames pass.')
rng=random.Random(6809)
for t in range(120):
 c.set('EABDUCT',0);c.set('H1LOST',0);c.set('H2LOST',0);c.set('YP',rng.randrange(16,251));c.set('CAM',rng.randrange(256));c.set('CARRY',rng.randrange(3));c.set('XP',rng.randrange(40,81)*2);c.set('FACE',rng.randrange(2));c.frame(tuple(k for k in g['key_matrix'] if rng.randrange(2)));check(c)
print('Machine code: 120 random low-flight/overlap/control frames pass.')
# Check exact vertical steps and saturation, plus rejecting a premature pickup.
for y,keys,want in [(100,('Q',),98),(100,('A',),102),(17,('Q',),16),(16,('Q',),16),(249,('A',),250),(250,('A',),250)]:
 c.set('CARRY',0);c.set('CAM',0);c.set('VEL',0);c.set('FRAC',0);c.set('XP',160);c.set('FACE',0);c.set('YP',y);c.frame(keys);assert c.get('YP')==want;check(c)
c=CPU();c.to(L['MAIN'])
for hid,(world,hy) in enumerate(g['humans'],1):
 c.set('CARRY',0);c.set('FACE',0);c.set('XP',160);c.set('CAM',world+1-160-7);c.set('YP',hy-7);c.set('VEL',0);c.set('FRAC',0);c.frame();assert c.get('CARRY')==0;check(c)
print('Machine code: double-speed vertical steps, both clamps, and individual pickup height thresholds pass.')
# Explicit lander geometry: force phase so no movement, test wrapped and vertical alignments.
for sx in [0,1,7,8,127,153,248,249,255]:
 for ey in [48,55,63,64,100,111,112,199,200,235,241]:
  c.set('EABDUCT',0);c.set('EWAIT',0);c.set('EX',sx);c.set('EY',ey);c.set('EDIR',0);c.set('CAM',0);c.set('VEL',0);c.set('FRAC',0);c.set('PHASE',1);c.set('LASACTIVE',0);c.set('CARRY',0);c.set('XP',160);c.set('FACE',0);c.set('YP',100);c.frame();check(c)
print('Machine code: 99 explicit lander alignment/wrap/ship overlap cases pass.')
# Hit both ways; missed shot does not destroy the lander. Confirm respawn.
for face in (0,1):
 c.set('EWAIT',0);c.set('CAM',0);c.set('VEL',0);c.set('FRAC',0);c.set('PHASE',1);c.set('FACE',face);c.set('XP',80 if face else 160);c.set('YP',100);c.set('EY',102);c.set('EX',108 if face else 140);c.set('LASACTIVE',0);c.frame(('SPACE',));check(c);assert c.get('EWAIT')==64 and c.get('LASACTIVE')==0
 for t in range(64):
  c.frame();check(c)
  assert bool(c.r16(L['EOLD']))==(t==63)
print('Machine code: left/right laser kills and 64-update respawn pass.')
c.set('EWAIT',0);c.set('CAM',0);c.set('VEL',0);c.set('FRAC',0);c.set('PHASE',1);c.set('EX',140);c.set('EY',90);c.set('FACE',0);c.set('XP',160);c.set('YP',100);c.set('LASACTIVE',0);c.frame(('SPACE',));check(c);assert c.get('EWAIT')==0 and c.get('LASACTIVE')==1
# Start a new CPU to test the entire abduction sequence without artificial positions.
c=CPU();c.to(L['MAIN']);c.set('YP',100)
for t in range(1000):
 c.frame();check(c)
 if c.get('EABDUCT')==1:break
else:raise AssertionError('no abduction')
assert c.get('EX')==109 and c.get('EY')==235
print(f'Natural cruise, alignment, descent and first abduction after {t+1} frames pass.')
# Intercept: set player/camera so beam hits at current carried alien position.
c.set('EY',100);c.set('YP',96);c.set('CAM',0);c.set('FACE',0);c.set('XP',136);c.set('PHASE',1);c.set('LASACTIVE',0)
c.frame(('SPACE',));check(c);assert c.get('EWAIT')==64 and c.get('EABDUCT')==1
c.frame();check(c);assert c.get('EABDUCT')==0 and c.get('FALLID')==1 and not c.get('H1LOST')
print('Laser interception releases humanoid into free fall.')
# Second target while first is carried by player; exercise bottom screen clipping.
c=CPU();c.to(L['MAIN']);c.set('CARRY',1);c.set('EX',173);c.set('EY',240);c.set('PHASE',0)
c.frame();check(c);assert c.get('EY')==241 and c.get('ETARGET')==2
c.frame();check(c);assert c.get('EABDUCT')==2
for t in range(500):
 c.frame();check(c)
 if c.get('H2LOST'):break
else:raise AssertionError('no escape')
assert c.get('EABDUCT')==0 and c.get('EWAIT')==0 and c.get('EMUT')==1 and c.get('CARRY')==1
print('Second target selection, bottom clipping, carry ascent, escape/loss and mutant transformation all pass.')
# A lost person cannot be picked up or rendered.
c.set('CARRY',0);c.set('YP',248);c.set('CAM',177-160-7);c.set('XP',160);c.set('FACE',0);c.frame();check(c);assert not c.get('CARRY')
print(f'{c.steps:,} interpreted instructions in final scenario; lowest stack ${c.minsp:04X}; no out-of-range writes. Not MAME or cycle-accurate.')
# Exercise the complete explosion across camera motion, clipping, and overlaps.
max_slots=0; burst_tests=0; delta=[]
for wx,by in [(0,24),(255,24),(0,250),(255,250),(160,104),(112,242),(176,250),(80,128),(128,224)]:
 c=CPU();c.to(L['MAIN']);c.set('EWAIT',64);c.set('BAGE',1);c.set('BXWORLD',wx);c.set('BYCENTER',by);c.set('YP',max(16,min(250,by-4)));c.set('CAM',(wx-160)&255)
 for age in range(2,17):
  before=c.steps;c.frame(('K' if age<9 else 'L','SPACE'));check(c);burst_tests+=1;max_slots=max(max_slots,c.get('BXCOUNT'));delta.append(c.steps-before)
  assert c.get('BAGE')==(age if age<16 else 0)
  assert c.get('BXCOUNT')<=21
  if age==16:assert c.get('BXCOUNT')==0
print(f'{burst_tests} explosion motion/edge/overlap/restoration frames pass; max observed {max_slots} overlay glyphs; maximum {max(delta)} interpreted instructions/frame (not cycles).')
print(f'All {len(g["burst_frames"])*128} explosion glyph-alignment budgets checked in builder; each uses <=21 slots.')
# Rescue-specific state and pixel checks. Use the actual instruction stream.
c=CPU();c.to(L['MAIN']);c.set('EWAIT',64);c.set('FALLID',1);c.set('FX',166);c.set('FY',100);c.set('DROPY',100);c.set('YP',100);c.set('XP',160);c.set('FACE',0);c.frame();check(c)
assert c.get('CARRY')==1 and c.get('FALLID')==0 and c.get('ARMED')==1
for t in range(69):
 c.frame(('A',));check(c)
assert c.get('CARRY')==0 and c.get('RESCUES')==1 and c.get('SAFEID')==1 and c.get('H1X')==166
for t in range(3):c.frame(('A',));check(c);assert c.get('CARRY')==0
for t in range(15):c.frame(('Q',));check(c)
assert c.get('SAFEID')==0
print('Mid-air catch, descent, safe delivery, no immediate repickup, and rearming pass.')
for drop,dead in [(100,True),(230,False)]:
 c=CPU();c.to(L['MAIN']);c.set('EWAIT',64);c.set('FALLID',2);c.set('FX',2);c.set('FY',drop);c.set('DROPY',drop);c.set('YP',16)
 for t in range(130):
  c.frame();check(c)
  if not c.get('FALLID'):break
 assert not c.get('FALLID') and bool(c.get('H2LOST'))==dead
 assert c.get('RESCUES')==int(not dead)
 if not dead:assert c.get('H2X')==2
print('Uncaught high fall is fatal; low drop lands safely at the new world position.')
# Falling figure crosses both cell axes and overlaps lander/ship/terrain and burst.
for fx in [0,7,127,158,248,255]:
 for fy in [23,59,100,111,223,239]:
  c=CPU();c.to(L['MAIN']);c.set('FALLID',1);c.set('FX',fx);c.set('FY',fy);c.set('DROPY',fy);c.set('EWAIT',64);c.set('YP',100);c.set('CAM',(fx-160)&255);c.set('BAGE',7);c.set('BXWORLD',fx);c.set('BYCENTER',fy)
  for t in range(3):c.frame(('L','SPACE'));check(c)
print('108 falling-human and explosion overlap/motion frames pass.')
# Mutant pursuit: near/far, both directions, shortest wrapped route and alignment.
for cam,ex,ey,yp,dx,dy in [(0,140,70,100,3,2),(0,180,130,100,-3,-2),(96,253,70,100,3,2),(90,3,130,100,-3,-2),(0,50,70,100,3,0),(0,162,99,100,1,1),(0,163,100,100,0,0)]:
 c=CPU();c.to(L['MAIN']);c.set('EMUT',1);c.set('EX',ex);c.set('EY',ey);c.set('CAM',cam);c.set('XP',160);c.set('YP',yp);c.frame();check(c)
 assert c.get('EX')==(ex+dx)&255 and c.get('EY')==ey+dy,(cam,ex,ey,c.get('EX'),c.get('EY'))
print('Mutant pursuit: 7 exact movement and pixel cases, including world wrap, pass.')
# Exact mutant bitmap at many alignments, by compensating for one update of pursuit.
for ex in (0,1,7,8,127,248,255):
 for ey in (16,31,48,63,100,235,249):
  c=CPU();c.to(L['MAIN']);c.set('EMUT',1);c.set('EX',ex);c.set('EY',ey);c.set('CAM',0);c.set('XP',160);c.set('YP',100);c.frame();check(c)
print('49 mutant alignment, boundary and overlap pixel cases pass.')
# Hit a mutant from either side; validate exact shared explosion geometry and normal respawn.
for face in (0,1):
 c=CPU();c.to(L['MAIN']);c.set('EMUT',1);c.set('FACE',face);c.set('XP',80 if face else 160);c.set('YP',100);c.set('EY',102);c.set('EX',108 if face else 140);c.set('CAM',0);c.frame(('SPACE',));check(c)
 assert c.get('EWAIT')==64 and c.get('BAGE')==1 and c.get('FALLID')==0
 for t in range(64):c.frame();check(c)
 assert c.get('EMUT')==0 and c.get('EWAIT')==0
print('Mutant laser kills in both directions, shared explosion and normal lander respawn pass.')
# Falling movement exactly 2 pixels per update both with and without explosion activity.
for burst in (0,1):
 c=CPU();c.to(L['MAIN']);c.set('FALLID',1);c.set('FX',20);c.set('FY',80);c.set('DROPY',80);c.set('EWAIT',64);c.set('YP',16);c.set('BAGE',burst);c.set('BXWORLD',20);c.set('BYCENTER',80)
 for t in range(24):
  before=c.get('FY');c.frame();check(c);assert c.get('FY')==before+2
print('48 falling steps: exactly 2 pixels per update, even during shared explosion.')
