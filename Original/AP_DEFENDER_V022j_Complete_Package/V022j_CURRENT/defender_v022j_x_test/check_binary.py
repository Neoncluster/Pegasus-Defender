"""Limited 6809 instruction interpreter + Pegasus PCG model for this binary.
Not MAME: no scan interrupts, PIA electrical timing, or cycle measurement.
Checks actual generated machine-code bytes against expected pixels and state.
"""
from pathlib import Path
import contextlib,io,runpy,random
P=Path(__file__).resolve().parent
with contextlib.redirect_stdout(io.StringIO()): g=runpy.run_path(str(P/'build.py'))
L=g['labels']; binary=(P/'defender_v022j_x_test.bin').read_bytes()
def signed(x,n=8):return x-(1<<n) if x&(1<<(n-1)) else x
class CPU:
 def __init__(self):
  self.m=bytearray(65536);self.m[0x5000:0x5000+len(binary)]=binary
  self.pcg=[bytearray(16) for _ in range(128)];self.pa=255;self.pb=2;self.keys=set();self.a=self.b=self.x=self.y=self.u=self.s=self.dp=0;self.pc=0x5000;self.n=self.z=self.v=self.c=False;self.minsp=0xffff;self.steps=0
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
  elif 0x5000<=a<0xc000:self.m[a]=v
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
  if m in (2,3):
   v=(v-(m-1))&65535;setattr(self,reg,v);return v
  if m==4:return v
  off={5:lambda:signed(self.b),6:lambda:signed(self.a),8:lambda:signed(self.f()),9:lambda:signed(self.f16(),16),11:lambda:signed(self.d,16)}[m]()
  return (v+off)&65535
 def step(self):
  self.steps+=1;at=self.pc;o=self.f();pre=0
  if o==0x10:pre=o;o=self.f()
  if o==0x7e:self.pc=self.f16();return
  if o==0xbd:dest=self.f16();self.push(self.pc,2);self.pc=dest;return
  if o==0x39:self.pc=self.pop(2);return
  if o==0x36: # PSHU: write to U, not the hardware S stack.
   m=self.f();regs=[(0x02,'a',1),(0x04,'b',1),(0x08,'dp',1),(0x10,'x',2),(0x20,'y',2),(0x40,'s',2),(0x80,'pc',2)]
   for bit,r,n in reversed(regs):
    if m&bit:
     self.u=(self.u-n)&65535
     (self.w if n==1 else self.w16)(self.u,getattr(self,r))
   return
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
   v=signed(self.f());take={0x20:True,0x22:not(self.c or self.z),0x23:self.c or self.z,0x24:not self.c,0x25:self.c,0x26:not self.z,0x27:self.z,0x2a:not self.n,0x2b:self.n}[o]
   if take:self.pc=(self.pc+v)&65535
   return
  if o in (0x30,0x31,0x33):
   q=self.ix();setattr(self,{0x30:'x',0x31:'y',0x33:'u'}[o],q)
   if o!=0x33:self.z=q==0
   return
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
   elif k==9:old=self.c;self.c=bool(v&128);v=self.nz((v<<1)|old)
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
  elif k==12:reg='d' if group else ('y' if pre else 'x');n=16;operation='load' if group else 'cmp'
  elif k==13 and group:reg='d';n=16;operation='store'
  elif k in (14,15):reg=('s' if group else 'y') if pre else ('u' if group else 'x');n=16;operation='load' if k==14 else 'store'
  else:operation={0:'sub',1:'cmp',4:'and',5:'bit',6:'load',7:'store',8:'xor',10:'or',11:'add'}[k]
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
  elif operation=='xor':r=self.nz(old^v,n);self.v=False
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
  self.keys=set(keys);self.rad_updated=self.get('PHASE')%4==0;self.to(L['MAIN'],limit=400000);
  if not hasattr(self,'rad_expected'):self.rad_expected=set()
  if self.rad_updated:pass
 def pixels(self):
  out=set()
  for cell in range(512):
   code=self.m[0xbe00+cell];x=cell%32*8;y=cell//32*16
   for r,raw in enumerate(self.pcg[code&127]):
    bits=raw if code&128 else raw^255
    for j in range(8):
     if bits&(128>>j):out.add((x+j,y+r))
  return out

def invoke(c,name):
 c.push(0x4fff,2);c.pc=L[name];c.to(0x4fff,limit=400000)
def context(c,k):
 a=L['ECONTEXT'+str(k)];return c.m[a:a+16]
def setup(c,k,**kw):
 a=L['ECONTEXT'+str(k)]; offs={'ex':0,'ey':2,'wait':3,'target':4,'abduct':5,'mutant':6,'age':7,'bx':8,'by':10,'fall':11,'fx':12,'fy':14,'drop':15}
 for n,v in kw.items():
  if n in ('ex','bx','fx'):c.w16(a+offs[n],v&2047)
  else:c.m[a+offs[n]]=v

def fresh():
 c=CPU();c.pc=L['START'];c.to(L['MAIN']);return c

def expected(c):
 cam=c.get('CAM');face=c.get('FACE');x=c.get('XP');y=c.get('YP');carry=c.get('CARRY');phase=(c.get('PHASE')-1)&3;keys=c.get('KEYS')
 points=set() if c.get('SPACEWORLD') else {(i,g['world'][(cam+i)&2047]) for i in range(256)}
 human=[{0,1},{1},{1,2},{0,1,2},{0,1,2},{0,1},{0,1},{0,1}]
 def art(wx,yy,rows):
  return {((wx-cam+dx)&2047,yy+dy) for dy,row in enumerate(rows) for dx in row if 32<=yy+dy<256 and ((wx-cam+dx)&2047)<256}
 ctx=[context(c,k) for k in range(42)]
 for hid,(wx,hy) in enumerate(g['humans'],1):
  if carry!=hid and not c.m[L['EXTRACARRY']+hid] and not any(e[5]==hid or e[11]==hid for e in ctx) and not c.get(f'H{hid}LOST'):points|=art(c.get(f'H{hid}X'),hy,human)
 f=(g['thrust'] if keys&16 else g['idle'])[phase];rows=[g['hull'][0]]+[g['hull'][j+1]|{15+i for i,p in enumerate(row) if p=='1'} for j,row in enumerate(f)];origin=x-9*face
 if not c.get("DEATH"):points|={(origin+(23-i if face else i),y+j) for j,row in enumerate(rows) for i in row if y+j<256}
 if carry:points|=art(cam+x+6,y+6,human)
 for k,h in enumerate(hid for hid in range(1,11) if c.m[L['EXTRACARRY']+hid]):points|=art(cam+x+10+4*k,y+6,human)
 for prefix,yn,dn in [('LASOLD','LASY','LASDIR')]:
  lasold=c.r16(L[prefix])
  if lasold:
   ly=c.get(yn);base=(y//16)*32+origin//8;ship={base+32*r+i for r in range(min(2,16-y//16)) for i in range(4)}
   for cell in range(lasold-0xbe00,lasold-0xbe00+5):
    if cell not in ship:
     beam='1000100010010010101010101101101111111111';beam=beam if c.get(dn) else beam[::-1]
     points|={(cell%32*8+j,ly) for j in range(8) if beam[(cell-(lasold-0xbe00))*8+j]=='1'}
 for e in ctx:
  ex=e[0]*256+e[1];ey=e[2]
  if not e[3]:
   rows=[{i for i in range(9) if bits&(32768>>i)} for bits in (([g['lander_art'],g['mutant_art'],g['bomber_art']]+g['extra_art'])[e[6]])];points|=art(ex,ey,rows)
   if e[5]:points|=art(ex+3,ey+7,human)
  if e[11]:points|=art(e[12]*256+e[13],e[14],human)
  if e[7]>1:
   points|={((e[8]*256+e[9]-cam+dx)&2047,e[10]+dy) for dx,dy in g['burst_frames'][e[7]-1] if 32<=e[10]+dy<256 and ((e[8]*256+e[9]-cam+dx)&2047)<256}
 for k in range(7):
  a=L['SHOTS']+6*k
  if c.m[a+5]:
   sx=(c.r16(a)-cam)&2047;sy=c.m[a+2]
   if sx<256 and 32<=sy<256:
    points.add((sx,sy))
    if c.m[a+3]==0 and 1<=sx<255:
     offsets=[(-1,0),(1,0),(0,-1),(0,1)] if (c.get('PHASE')-1)&4 else [(-1,-1),(1,-1),(-1,1),(1,1)]
     points.update((sx+dx,sy+dy) for dx,dy in offsets if 32<=sy+dy<256)
 death=c.get('DEATH');age=death//2+1
 if 2<=death<31 and age<16:
  for offset in (-7,7):
   points|={((c.r16(L['PBX'])+offset-cam+dx)&2047,c.get('PBY')+dy) for dx,dy in g['burst_frames'][age-1] if 32<=c.get('PBY')+dy<256 and ((c.r16(L['PBX'])+offset-cam+dx)&2047)<256}
 if c.get('BONUSTTL'):
  sx=(c.r16(L['BONUSX'])-cam)&2047
  if sx<245:
   num='250' if c.get('BONUSKIND')==25 else '500'
   for yy in range(5):
    for xx,v in enumerate('0'.join(g['bonus_font'][d][yy] for d in num)):
     if v=='1':points.add((sx+xx,c.get('BONUSY')+yy))
 if c.get('HBT'):
  d=(8-c.get('HBT'))//2+1; sx=(c.r16(L['HBX'])-cam)&2047; sy=c.get('HBY')
  points|={(sx+dx*d,sy+dy*d) for dx in (-1,1) for dy in (-1,1) if 0<=sx+dx*d<256 and 32<=sy+dy*d<256 and sx<256}
 if c.get('WAVETIME') and c.get('LIVES'):
  points=summary_pixels(c.get('WAVE'), min(c.get('HUMLEFT'),c.get('WAVETIME')//3))
 if c.get('GAMEOVER'):
  points=set()
  scores=c.m[L['HISCORES']:L['HISEND']]
  lines=[('GAME OVER',96,48),("TODAY'S GREATEST",64,80),('PRESS FIRE TO START',56,224)]
  for i in range(5):lines.append((str(i+1)+'    '+''.join(map(str,scores[6*i:6*i+6])),80,112+16*i))
  for text,x,y in lines:
   for i,ch in enumerate(text):
    if ch==' ':continue
    if ch=="'":
     points.update((x+i*8+xx,y+4+yy) for yy,v in enumerate([0x18,0x18,0x10]) for xx in range(8) if v&(128>>xx));continue
    rows=g['arcfont'][ch];off=(8-len(rows[0]))//2
    points.update((x+i*8+off+xx,y+4+yy) for yy,row in enumerate(rows) for xx,v in enumerate(row) if v=='1')
 return points

def summary_pixels(wave,count):
 points=set();title=f'ATTACK WAVE {wave}'
 for text,x,y in [(title,(10-(wave>=100))*8,64),('COMPLETED',96,80),(f'BONUS X {min(wave,5)*100}',88,128),(f'HUMANS {count:02}',96,144)]:
  for i,ch in enumerate(text):
   if ch==' ':continue
   rows=g['arcfont'][ch];off=(8-len(rows[0]))//2
   for j,row in enumerate(rows):
    for k,bit in enumerate(row):
     if bit=='1':points.add((x+i*8+k+off,y+4+j))
 for i in range(count):
  for j,row in enumerate(g['human_art']):
   for k in range(3):
    if row&(128>>k):points.add((58+i*16+k,164+j))
 return points

def check(c):
 actual={p for p in c.pixels() if p[1]>=32}; exp=expected(c);miss=c.get('OVMISS');assert not actual-exp,(list(actual-exp)[:12],c.get('CAM'));assert miss or actual==exp,(list(exp-actual)[:12],c.get('CAM'));assert c.s==0xbdff;assert c.m[0xbe1f]==32 and c.m[0xbe3f]==(32 if c.get('WAVETIME') else 0x5f)
 return miss

if __name__=='__main__':
 c=fresh();misses=[]
 for t in range(120):
  c.frame(('L','SPACE') if t<60 else ('K','Q','SPACE'));misses.append(check(c))
 print('120 gameplay frames: no unexpected pixels; exhausted-overlay updates:',sum(bool(m) for m in misses))
