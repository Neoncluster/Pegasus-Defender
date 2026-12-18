from check_binary import *
# Real key scan: X must not start the title.
c=CPU(); c.keys={'X'}; c.to(L['TIPRESS']); c.to(L['TIPRESS']); assert c.get('KEYS')==0
c.keys={'SPACE'}; c.to(L['MAIN']);c.frame();assert c.get('HUMLEFT')==10 and not c.get('SPACEWORLD')
# Some humans are already lost; others carried, abducted, falling. Test actual key.
c.set('H2LOST',1);c.set('HUMLEFT',9);c.set('CARRY',1);c.set('EXCOUNT',1);c.m[L['EXTRACARRY']+3]=1
setup(c,0,abduct=4,target=4,ey=80,wait=0,mutant=0)
setup(c,1,fall=5,fx=1000,fy=100,drop=100)
c.keys={'X'};c.to(L['WFWAIT'],limit=400000)
assert c.y==0x1000 and len(c.pixels())==65536
c.to(L['PFLASHGAP'],limit=400000);assert c.y==0x2000
between=bytes(c.m[0xbe00:0xc000]);assert len(c.pixels())<65536
for flash in range(2,5):
 c.to(L['WFWAIT'],limit=400000);assert c.y==0x1000 and len(c.pixels())==65536
 c.to(L['WFRESTORE'],limit=400000)
 if flash<4:
  c.to(L['PFLASHGAP'],limit=400000);assert c.y==0x2000 and bytes(c.m[0xbe00:0xc000])==between
c.to(L['SPACEMUTATE'],limit=400000)
assert bytes(c.m[0xbe00:0xc000])==between
c.to(L['MAIN'],limit=400000)
assert c.get('SPACEWORLD') and c.get('HUMLEFT')==0
assert all(c.get(f'H{i}LOST')==1 for i in range(1,11))
assert not c.get('CARRY') and not c.get('EXCOUNT') and not any(c.m[L['EXTRACARRY']:L['EXTRACARRY']+11])
assert all(not context(c,k)[5] and not context(c,k)[11] for k in range(42))
assert c.minsp>=0xbbc0
assert bytes(c.m[L['TSCREEN']:L['TSCREENEND']])==bytes([32])*64
check(c)
# Holding X in space cannot retrigger; normal play still works.
for keys in [('X',),('X','K'),(),('L',),('SPACE',)]:c.frame(keys);assert c.get('SPACEWORLD') and c.get('HUMLEFT')==0;check(c)
# Other row-six keys do not trigger the debug shortcut.
for keys in [('A',),('SPACE',),('H',),('K',),('L',),('Q',),('M',)]:
 c=fresh(); c.frame(keys); assert c.get('HUMLEFT')==10 and not c.get('SPACEWORLD'),keys
# Restart resets planet, and X can be used again.
c=fresh();c.set('LIVES',0);c.set('DEATH',31);c.frame();c.frame(('X',));assert c.get('GAMEOVER') and not c.get('SPACEWORLD');c.frame(('SPACE',));assert c.get('HUMLEFT')==10;c.frame(('X',));assert c.get('SPACEWORLD') and not c.get('HUMLEFT')
print('X shortcut, no title/gameover activation, mixed human states, four brief flashes, space hold, restart, normal controls and stack: PASS')
print('Binary size:',len(binary),'free:',0xbbc0-0x5000-len(binary))
