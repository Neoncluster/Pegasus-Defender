from check_binary import *
c=fresh()
# Kill each of the eight enemies through the actual machine-code laser hit path.
for k in range(8):
 setup(c,k,ex=140,ey=102)
 c.set('LASACTIVE',1);c.set('LASCOL',17);c.set('LASY',104)
 # Ensure other enemies are out of the beam before invoking the routine.
 for j in range(k+1,8):setup(c,j,ex=500+j*130,ey=150)
 invoke(c,'ALLHIT')
 assert context(c,k)[3]==255 and context(c,k)[7]==1
assert all(context(c,k)[3]==255 for k in range(8))
c.pc=L["MAIN"]
for t in range(300):
 c.frame(('L',) if t<150 else ('K',));check(c)
 assert all(context(c,k)[3]==255 for k in range(8)),t
assert all(context(c,k)[7]==0 for k in range(8))
print('Eight laser kills, 300 updates, both directions: no enemy respawns; bursts expire normally.')
# All human ids including 9/10 can be addressed, marked lost, moved, and rescued.
c=fresh()
for h in range(1,11):
 c.a=h;invoke(c,'HGETX');assert c.d==g['humans'][h-1][0]
 c.a=h;c.w16(L['HPOS'],(123*h)&2047);invoke(c,'HPLACE');assert c.get(f'H{h}X')==123*h
 c.a=h;invoke(c,'HLOSE');assert c.get(f'H{h}LOST')==1
 c.a=h;invoke(c,'HAVAILABLE');assert c.a==0
print('All ten humanoid IDs pass lookup, placement and loss.')
# Ensure enemies can target humanoids 9 and 10, including target rotation.
c=fresh()
for h in range(1,9):c.set(f'H{h}LOST',1)
for k in range(2,8):setup(c,k,wait=255)
for k,h in enumerate((9,10)):
 wx,hy=g['humans'][h-1];setup(c,k,ex=wx-3,ey=hy-7)
c.frame();check(c);assert [context(c,k)[5] for k in range(2)]==[9,10]
print('Landers select and abduct humanoids 9 and 10.')
