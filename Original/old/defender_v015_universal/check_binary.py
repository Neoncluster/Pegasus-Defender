"""Limited 6809 instruction interpreter + Pegasus PCG model for this binary.
Not MAME: no scan interrupts, PIA electrical timing, or cycle measurement.
Checks actual generated machine-code bytes against expected pixels and state.
"""
from pathlib import Path
import contextlib,io,runpy,random
P=Path(__file__).resolve().parent
with contextlib.redirect_stdout(io.StringIO()): g=runpy.run_path(str(P/'build.py'))
L=g['labels']; binary=(P/'defender_v015.bin').read_bytes()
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
  self.keys=set(keys);self.rad_updated=self.get('PHASE')%4==0;self.to(L['MAIN'],limit=200000);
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
 c.push(0x8fff,2);c.pc=L[name];c.to(0x8fff,limit=200000)
def context(c,k):
 a=L['ECONTEXT'+str(k)];return c.m[a:a+16]
def setup(c,k,**kw):
 a=L['ECONTEXT'+str(k)]; offs={'ex':0,'ey':2,'wait':3,'target':4,'abduct':5,'mutant':6,'age':7,'bx':8,'by':10,'fall':11,'fx':12,'fy':14,'drop':15}
 for n,v in kw.items():
  if n in ('ex','bx','fx'):c.w16(a+offs[n],v&2047)
  else:c.m[a+offs[n]]=v

def fresh():
 c=CPU();c.to(L['MAIN']);return c

def expected(c):
 cam=c.get('CAM');face=c.get('FACE');x=c.get('XP');y=c.get('YP');carry=c.get('CARRY');phase=(c.get('PHASE')-1)&3;keys=c.get('KEYS')
 points={(i,g['world'][(cam+i)&2047]) for i in range(256)}
 human=[{0,1},{1},{1,2},{0,1,2},{0,1,2},{0,1},{0,1},{0,1}]
 def art(wx,yy,rows):
  return {((wx-cam+dx)&2047,yy+dy) for dy,row in enumerate(rows) for dx in row if 32<=yy+dy<256 and ((wx-cam+dx)&2047)<256}
 ctx=[context(c,k) for k in range(8)]
 for hid,(wx,hy) in enumerate(g['humans'],1):
  if carry!=hid and not any(e[5]==hid or e[11]==hid for e in ctx) and not c.get(f'H{hid}LOST'):points|=art(c.get(f'H{hid}X'),hy,human)
 f=(g['thrust'] if keys&16 else g['idle'])[phase];rows=[g['hull'][0]]+[g['hull'][j+1]|{15+i for i,p in enumerate(row) if p=='1'} for j,row in enumerate(f)];origin=x-9*face
 points|={(origin+(23-i if face else i),y+j) for j,row in enumerate(rows) for i in row if y+j<256}
 if carry:points|=art(cam+x+6,y+6,human)
 lasold=c.r16(L['LASOLD'])
 if lasold:
  ly=c.get('LASY');base=(y//16)*32+origin//8;ship={base+32*r+i for r in range(min(2,16-y//16)) for i in range(4)}
  for cell in range(lasold-0xbe00,lasold-0xbe00+4):
   if cell not in ship:points|={(cell%32*8+j,ly) for j in range(8)}
 for e in ctx:
  ex=e[0]*256+e[1];ey=e[2]
  if not e[3]:
   rows=[{i for i in range(9) if bits&(32768>>i)} for bits in (g['mutant_art'] if e[6] else g['lander_art'])];points|=art(ex,ey,rows)
   if e[5]:points|=art(ex+3,ey+7,human)
  if e[11]:points|=art(e[12]*256+e[13],e[14],human)
  if e[7]>1:
   points|={((e[8]*256+e[9]-cam+dx)&2047,e[10]+dy) for dx,dy in g['burst_frames'][e[7]-1] if 32<=e[10]+dy<256 and ((e[8]*256+e[9]-cam+dx)&2047)<256}
 return points

def check(c):
 actual={p for p in c.pixels() if p[1]>=32}; exp=expected(c);miss=c.get('OVMISS');assert not actual-exp,(list(actual-exp)[:12],c.get('CAM'));assert miss or actual==exp,(list(exp-actual)[:12],c.get('CAM'));assert c.s==0xbdff;assert c.m[0xbe3f]==32
 return miss

if __name__=='__main__':
 c=fresh();print('Boot OK',flush=True)
 for k in range(8):setup(c,k,ex=32+45*k,ey=52+17*k)
 for t in range(32):c.frame(('L',) if t<16 else ('K',));assert not check(c)
 print('32 eight-enemy gameplay frames match pixels',flush=True)
 c=fresh()
 for k,(wx,hy) in enumerate(g['humans'][:8]):setup(c,k,ex=wx-3,ey=hy-7)
 c.frame();check(c);assert [context(c,k)[5] for k in range(8)]==list(range(1,9))
 print('Eight separate targets and simultaneous abductions pass',flush=True)
 for k in range(8):setup(c,k,ey=41)
 c.set('PHASE',2);c.frame();check(c);assert all(context(c,k)[6] for k in range(8));assert all(c.get('H%dLOST'%k) for k in range(1,9)) and not any(c.get('H%dLOST'%k) for k in (9,10))
 print('Eight mutations pass',flush=True)
 c=fresh()
 for k in range(8):setup(c,k,wait=64)
 setup(c,0,age=5,bx=66,by=80);setup(c,1,age=5,bx=186,by=105)
 skipped=[]
 for t in range(10):c.frame();skipped.append(check(c))
 print('Two simultaneous explosions, ten frames; skipped allocations:',skipped,flush=True)
 c=fresh();setup(c,0,ex=140,ey=102);c.frame(('SPACE',));check(c);assert context(c,0)[3]==255
 print('Laser hit and explosion trigger pass',flush=True)
 c=fresh()
 for k in range(8):setup(c,k,wait=64)
 setup(c,0,fall=1,fx=166,fy=100,drop=100);setup(c,1,fall=2,fx=200,fy=112,drop=112)
 c.frame();check(c);assert c.get('CARRY')==1 and context(c,0)[11]==0 and context(c,1)[14]==114
 print('Independent falls and mid-air catch pass',flush=True)
 # Direct radar reference for all four enemy contexts plus all four humans.
 c=fresh();c.frame();check(c)
 cam=c.get('CAM');x=c.get('XP');y=c.get('YP');rp={(xx,min(14,max(11,12+(sum(g['world'][xx*16:xx*16+16])//16-224)//8))) for xx in range(128)}
 def mark(wx,yy):rp.add(((wx&2047)//16,yy))
 for off in (0,255):
  for yy in (0,1,2,15):mark(cam+off,yy)
 py=y//16-1;mark(cam+x+6,py);mark(cam+x+6,py-1);mark(cam+x+22,py)
 for hid in range(1,11):
  mark(c.get('H%dX'%hid),13);mark(c.get('H%dX'%hid),14)
 for k in range(8):
  e=context(c,k);mark(e[0]*256+e[1]+4,e[2]//16-1)
 assert {(xx-64,yy) for xx,yy in c.pixels() if yy<32}==rp
 print('All ten humans and eight aliens projected accurately onto radar',flush=True)
 # Assert no margin writes after initialization, even in scrolling frames.
 orig=CPU.w
 def watch(self,a,v):
  assert not (0xbe00<=a<0xbe08 or 0xbe18<=a<0xbe40),hex(a)
  return orig(self,a,v)
 c=fresh();CPU.w=watch
 for t in range(48):c.frame(('L',));check(c)
 CPU.w=orig
 print('48 scrolling frames: no scratch writes in scanner margins',flush=True)
 print('Interpreter only; no MAME or physical scan timing; no full V0.13b regression rerun.',flush=True)
