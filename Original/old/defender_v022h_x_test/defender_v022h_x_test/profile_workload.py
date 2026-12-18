import sys,statistics,collections
sys.path.insert(0,sys.argv[1]);from check_binary import CPU,L,g,fresh,setup
names=['READKEYS','OVERGATE','HYPERSPACE','PLAYERSTEP','ALLFSTEP','BUILDHMAP','PLAYERPICKUP','ALLSTEP','SMARTBOMB','DAMAGE','SHOTSTEP','BXERASE','LASERASE','PLANETCHECK','PLAYERDRAW','WAVEQUIET','PLAYERBURST','HUMANS','ALLDRAW','EXDRAW','HUMBURST','BONUSDRAW','SHOTDRAW','ALLBURST','RADARTICK','WAVECHECK','BAITERTICK','SCOREHUD','RESTARTCHECK','DELAY']
# Count instructions by top-level calls in MAIN, including nested routines.
for scenario in ('idle','scroll','combat','explosions'):
 c=fresh(); counts=collections.Counter(); stats=collections.Counter(); cur=[None,0]; orig=c.step
 def step():
  if c.pc==L['MAIN']:cur[0]=None
  if c.pc in targets and c.s==0xbdfd:cur[0]=targets[c.pc]
  if cur[0]:counts[cur[0]]+=1
  orig()
 targets={L[n]:n for n in names}; c.step=step
 ow=c.w
 def w(a,v):
  if 0xe200<=a<0xe400:stats['pcg']+=1
  ow(a,v)
 c.w=w
 if scenario in ('combat','explosions'):
  for k in range(42):setup(c,k,wait=255,age=0,fall=0,abduct=0,target=0)
  for k in range(15):setup(c,k,ex=(30+k*13)%256,ey=50+(k%5)*32,wait=0,mutant=0,age=0)
  if scenario=='explosions':
   for k in range(15):setup(c,k,wait=255,age=2,bx=30+k*13,by=50+(k%5)*32)
   setup(c,20,ex=180,ey=100,wait=0,mutant=0)
 t0=c.steps
 for t in range(24):
  c.set('SHOTCOOL',255)
  c.frame(('L','SPACE') if scenario!='idle' else ())
  stats['miss']+=c.get('OVMISS');stats['loan']+=c.get('LOANCOUNT')
 print(scenario, 'instructions/frame',round((c.steps-t0)/24), 'PCG writes/frame',round(stats['pcg']/24),'loans/frame',round(stats['loan']/24,1),'miss',stats['miss'], 'top',[(n,round(v/24)) for n,v in counts.most_common(8)],flush=True)
