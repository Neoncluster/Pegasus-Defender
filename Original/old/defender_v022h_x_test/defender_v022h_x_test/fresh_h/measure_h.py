import importlib.util,pathlib,collections
P=pathlib.Path('/mnt/data')
def load(v):
 p=P/f'defender_v022{v}_x_test'/'check_binary.py';s=importlib.util.spec_from_file_location(v,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
# Copy timing helper from prior cycle benchmark without loading versions.
s=pathlib.Path('/tmp/defender_cycle_audit/audit.py').read_text();exec(s[s.index('def timing('):s.index('names=')])
for v in ['g','h']:
 m=load(v);c=m.fresh();m.invoke(c,'TERRDRAW');n=collections.Counter();cyc=0;cached={};orig=c.step;old=c.w;active=None
 def step():
  global cyc
  pc=c.pc;k=cached.get(pc)
  if k is None:k=timing(c.m,pc);cached[pc]=k
  cyc+=k;orig()
 def write(a,val):
  global active
  if 0xbfc0<=a<0xc000 and m.L['TALLOC']<=c.pc<m.L['RAWUPLOAD']:
   if active is None:
    active=(a,cyc,c.m[a]);n['selections']+=1
   else:
    assert a==active[0] and val==active[2];n['exposure cycles']+=cyc-active[1];active=None
  if 0xe200<=a<0xe400 and active is not None:n['pcg writes']+=1
  old(a,val)
 c.step=step;c.w=write
 for cam in [i*7%2048 for i in range(1,129)]+[2047,1023,0,1500,56,7,2040]:
  c.set('CAM',cam);m.invoke(c,'TERRDRAW');assert active is None
 print(v,n,'mean exposure',n['exposure cycles']/n['selections'],flush=True)
