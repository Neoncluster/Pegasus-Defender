"""Targeted V0.17 tests; optional path to unpacked V0.16e for comparison."""
from check_binary import *
import sys, importlib.util
from statistics import mean

def overlay_integrity(c):
    codes=list(c.m[L['BXCODES']:L['BXCODES']+c.get('BXCOUNT')])
    assert c.get('BXCOUNT')<=68
    for i in range(c.get('BXCOUNT')):
        p=L['BXRECORD']+i*3; cell=c.r16(p); code=codes[i]
        assert c.m[cell]==code, (i,hex(cell),c.m[cell],code)
    for code in codes:
        if c.m[L['OVVALID']+code]:
            assert bytes(v^255 for v in c.pcg[code])==c.m[L['OVSHADOWBASE']+code*16:L['OVSHADOWBASE']+code*16+16],code

def stress(mod):
    c=mod.fresh(); c.set('SHOTCOOL',255)
    for k in range(15): mod.setup(c,k,ex=8+k*16,ey=56+(k%5)*29,wait=0)
    misses=[]; occupancy=[]
    for i in range(32):
        c.frame(('SPACE','L'));mod.check(c);misses.append(c.get('OVMISS'));occupancy.append(c.get('BXCOUNT'))
        if mod is sys.modules['check_binary']: overlay_integrity(c)
    return sum(bool(x) for x in misses),sum(misses),max(occupancy)
# Before BXERASE the previous object's screen references must still be intact.
c=fresh(); c.frame(); n=0
for _ in range(32):
    old=[(c.r16(L['BXRECORD']+i*3),c.m[c.r16(L['BXRECORD']+i*3)]) for i in range(c.get('BXCOUNT'))]
    c.keys={'L','SPACE'}; c.to(L['BXERASE']);assert all(c.m[a]==v for a,v in old);n+=len(old)
    c.to(L['MAIN']);check(c);overlay_integrity(c)
print('Previous overlay cells retained through simulation:',n,'references in 32 updates; cache and screen records consistent.')
# Ship graphics independent expected values, from selected SVG and confirmed last animation preview.
rows=['000000000001100','000000000011110','000000000111111','000101111111110','111111111111111','000000011111100']
assert g['hull']==[{x for x,p in enumerate(r) if p=='1'} for r in rows]
assert g['thrust'][1]==['001100000','011010100','010101010','011011000','001100000']
assert g['thrust'][2]==['001000000','011101010','011010101','010110000','001000000']
print('Cockpit, final Thrust 2 and restored Thrust 3: PASS.')
# In stationary-camera gameplay, no unnecessary terrain copies; full ground and ship/laser composition still checked.
c=fresh()
for k in range(15):setup(c,k,wait=255)
setup(c,0,wait=200)
for _ in range(64):
    c.frame(('A','SPACE'));check(c);overlay_integrity(c)
for _ in range(64):
    c.frame(('Q','SPACE'));check(c);overlay_integrity(c)
print('128 low-flight, ground overlap, laser and cache-integrity updates: PASS.')
new=stress(sys.modules['check_binary']);print('15 nearby Landers plus scheduled Bombers stress: frames with allocation failures, failed requests, peak occupancy:',new)
if len(sys.argv)>1:
    p=Path(sys.argv[1]);spec=importlib.util.spec_from_file_location('baseline',p/'check_binary.py');old=importlib.util.module_from_spec(spec);spec.loader.exec_module(old)
    print('V0.16e same stress:',stress(old))
    a=old.fresh();b=fresh()
    fields=['XP','YP','FACE','VEL','FRAC','CAM','CARRY','ARMED','RESCUES','SAFEID','LIVES','DEATH','WAVE','WAVETIME','SHOTCOOL','FIREIDX','LASACTIVE','LASCOL','LASY','LASDIR','PHASE','RESTARTARM']+[f'H{k}X' for k in range(1,11)]+[f'H{k}LOST' for k in range(1,11)]
    for t in range(240):
        keys=[('L','SPACE'),('A','SPACE'),('K','Q'),('K','SPACE'),('L',),()][(t//40)%6]
        a.frame(keys);b.frame(keys);old.check(a);check(b);overlay_integrity(b)
        assert all(a.get(n)==b.get(n) for n in fields),(t,[(n,a.get(n),b.get(n)) for n in fields if a.get(n)!=b.get(n)])
        assert all(old.context(a,k)==context(b,k) for k in range(15)),t
        assert a.m[old.L['SHOTS']:old.L['SHOTS']+24]==b.m[L['SHOTS']:L['SHOTS']+24],t
    print('240 paired baseline gameplay updates: identical flight, shots, 15 enemy contexts and humanoid state; each version matches its own artwork reference.')
