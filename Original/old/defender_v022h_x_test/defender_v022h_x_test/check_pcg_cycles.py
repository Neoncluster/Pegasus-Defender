"""Cycle delta for the changed addressing modes, not a whole CPU timing model.
Compare exact ordered video/PIA writes for 24 updates in each scenario.
The only instruction changes are hoisted +/- $2400 LEAs and removed duplicate gates.
6809: indexed 16-bit displacement adds 4 cycles vs ,R; LEA with that displacement costs 8 cycles;
removed gates cost 3-5 cycles apiece (branch or 5-bit indexed LDA).
"""
import sys, importlib.util, collections
from pathlib import Path
import check_binary as new
spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
def prep(m,scenario):
 c=m.fresh(); count=collections.Counter(); trace=[]; step=c.step; write=c.w
 def tick():
  p=c.pc; o=c.m[p]; post=c.m[p+1]; off=bytes(c.m[p+2:p+4]);
  if o in (0xa4,0xa6,0xa7) and post in (0x89,0xa9) and off==b'\x24\x00':count['long']+=1
  if o in (0x30,0x31) and post in (0x89,0xa9) and off in (b'\x24\x00',b'\xdc\x00'):count['lea']+=1
  step()
 def watch(a,v):
  if 0xbe00<=a<0xc000 or 0xe200<=a<0xe400 or 0xe600<=a<=0xe603:trace.append((a,v&255))
  write(a,v)
 c.step=tick;c.w=watch
 if scenario in ('combat','explosions'):
  for k in range(42):m.setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
  for k in range(15):m.setup(c,k,ex=(30+k*13)%256,ey=50+(k%5)*32,wait=0,mutant=0,age=0)
  if scenario=='explosions':
   for k in range(15):m.setup(c,k,wait=255,age=2,bx=30+k*13,by=50+(k%5)*32)
   m.setup(c,20,ex=180,ey=100,wait=0,mutant=0)
 return c,count,trace
for scenario in ('idle','scroll','combat','explosions'):
 a,ac,at=prep(old,scenario);b,bc,bt=prep(new,scenario);a0,b0=a.steps,b.steps
 for t in range(24):
  for c in (a,b):c.set('SHOTCOOL',255);c.frame(('L','SPACE') if scenario!='idle' else ())
  assert at==bt,(scenario,t,'video/PIA sequence differs');at.clear();bt.clear()
  assert a.pixels()==b.pixels()
 removed=bc['lea']-ac['lea']-((b.steps-b0)-(a.steps-a0));shortened=ac['long']-bc['long'];added=bc['lea']-ac['lea'];assert removed>=0 and shortened>=0
 low=4*shortened-8*added+3*removed;high=4*shortened-8*added+5*removed
 print(scenario, '24 identical ordered screen/PIA/PCG write traces; shortened',shortened,'added LEAs',added,'removed gates',removed,'estimated cycles saved/update',round(low/24),'-',round(high/24),flush=True)
