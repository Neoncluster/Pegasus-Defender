"""Measure transient PCG exposure, not real MAME time. Sibling 014b required."""
from pathlib import Path
import runpy,statistics
P=Path(__file__).resolve().parent
for version in ('014b','014c'):
 mod=runpy.run_path(str(P.parent/f'defender_v{version}'/'check_binary.py')); C,L=mod['CPU'],mod['L']; c=mod['fresh'](); windows=[]; full=[]; calls=0
 for cam in range(0,2048,7):
  c.set('CAM',cam);c.push(0x8fff,2);c.pc=L['TERRDRAW']
  while c.pc!=0x8fff:
   if c.pc==L['TALLOC']:
    ret=c.r16(c.s);snapshot=bytes(c.m[0xbfc0:0xc000]);start=c.steps
    c.to(ret);calls+=1;full.append(c.steps-start)
    if version=='014c': assert bytes(c.m[0xbfc0:0xc000])==snapshot,(cam,calls)
   else:c.step()
 print(version, calls,'allocations; mean instructions per allocation:',round(statistics.mean(full),1),flush=True)
 if version=='014c':print('Every allocation restored the complete prior 64-cell terrain map before returning.',flush=True)
