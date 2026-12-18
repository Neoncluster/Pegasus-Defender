"""Check transient screen map exposure during terrain planning, not just final pixels.
Optional argument: directory containing baseline check_binary.py.
Instruction counts are not elapsed wall time or video scan timing.
"""
from check_binary import *
import sys, importlib.util

def measure(m, enforce):
 c=m.fresh(); m.invoke(c,'TERRDRAW'); stats=dict(uploads=0,peak=0,exposure=0,steps=0,dirty_before_commit=0,transitions=0)
 original=c.w
 for cam in [i*7%2048 for i in range(1,129)]+[2047,1023,0,1500,56,7,2040]:
  before=bytes(c.m[0xbfc0:0xc000]); changed=set(); peak=0; start=c.steps; last=start; exposure=0; uploads=0
  def watch(a,v):
   nonlocal peak,last,exposure,uploads
   if 0xbfc0<=a<0xc000:
    exposure+=(c.steps-last)*len(changed);last=c.steps
    if v==before[a-0xbfc0]:changed.discard(a)
    else:changed.add(a)
    peak=max(peak,len(changed))
   if 0xe200<=a<0xe400:
    uploads+=1
    cell=a-0x2400;code=c.m[cell]&127
    assert all((c.m[x]&127)!=code for x in range(0xbe00,0xc000) if x!=cell)
   original(a,v)
  c.set('CAM',cam);c.push(0x4fff,2);c.pc=m.L['TERRDRAW'];c.w=watch
  c.to(m.L['TCOPY']);c.w=original
  exposure+=(c.steps-last)*len(changed)
  stats['dirty_before_commit']+=len(changed);stats['peak']=max(stats['peak'],peak);stats['exposure']+=exposure;stats['uploads']+=uploads;stats['steps']+=c.steps-start;stats['transitions']+=1
  if enforce:
   assert peak<=1 and not changed and bytes(c.m[0xbfc0:0xc000])==before,(cam,peak,changed)
  c.to(0x4fff)
  for r in range(2):
   for j in range(32):
    expected=m.g['reverse'][m.g['maps'][r][(m.g['blocks'][(cam//8+j)%256]+cam%8)&127]]
    code=c.m[0xbfc0+r*32+j];assert bytes(v^255 for v in c.pcg[code])==expected
 return stats
if len(sys.argv)>1:
 spec=importlib.util.spec_from_file_location('baseline',Path(sys.argv[1])/'check_binary.py');old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
 print('V0.20m',measure(old,False))
print('V0.20n',measure(sys.modules['check_binary'],True))
