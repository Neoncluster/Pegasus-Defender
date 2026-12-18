from pathlib import Path
import struct
P=Path(__file__).resolve().parent; BASE=0xB000
b=bytearray(); labels={}; fix=[]; listing=[]
def label(n):
 assert n not in labels; labels[n]=BASE+len(b); listing.append(n+':')
def emit(s,*v): listing.append('        '+s); b.extend(v)
def word(s,op,v):
 a=len(b);emit(s,op,0,0)
 if isinstance(v,str):fix.append((a+1,v,2,False))
 else:b[a+1:a+3]=struct.pack('>H',v)
def ext(s,op,v):word(s+' '+(f'${v:04X}' if isinstance(v,int) else '>'+v),op,v)
def immw(s,op,v):word(s+' #'+(f'${v:04X}' if isinstance(v,int) else v),op,v)
def br(s,op,n):
 a=len(b);emit(s+' '+n,op,0);fix.append((a+1,n,1,True))
def call(n):ext('JSR',0xBD,n)
def i(s,op,v):emit(f'{s} #${v:02X}',op,v)
def z(s,op):emit(s,op)
def d(s,op,n):
 a=len(b);emit(s+' <'+n,op,0);fix.append((a+1,n,1,False))
def idx(s,op,p):emit(s,op,p)
def data(n,vals):label(n);emit('FCB '+','.join(f'${v:02X}' for v in vals),*vals)
ext('JMP',0x7e,'START')
for n,v in [('XP',100),('YP',100),('FACE',0),('KEYS',0),('PHASE',0),('XORIG',0),('SHIFT',0),('VSHIFT',0),('ROWCNT',0),('COLCNT',0),('SCAN',0),('S0',0),('S1',0),('S2',0),('S3',0),('OLDVALID',0)]:data(n,[v])
data('OLD',[0,0]);data('NEW',[0,0]);data('PTR',[0,0]);data('EXTPTR',[0,0]);data('BUFFPTR',[0,0])
label('START'); i('LDA',0x86,0xB0);emit('TFR A,DP',0x1f,0x8b);immw('LDS',0xce,0xbdff) # LDS uses prefix, fix below
# Replace LDU opcode with prefixed LDS; easier fix immediately
b[-3:]=bytes([0x10,0xce,0xbd,0xff]);listing[-1]='        LDS #$BDFF'
# exact SI PIA setup
for val,ports in [(0,[0xe601,0xe603]),(255,[0xe600]),(15,[0xe602]),(4,[0xe601,0xe603]),(2,[0xe602])]:
 i('LDA',0x86,val)
 for port in ports:ext('STA',0xb7,port)
# state reset; use blank glyph $20 initialized directly
for n,v in [('XP',100),('YP',100),('FACE',0),('PHASE',0),('OLDVALID',0)]:i('LDA',0x86,v);d('STA',0x97,n)
immw('LDX',0x8e,0xbe00);i('LDA',0x86,0x20)
label('CLEAR');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,0xc000);br('BNE',0x26,'CLEAR')
i('LDB',0xc6,0)
label('BLANK');emit('TFR B,A',0x1f,0x98);z('COMA',0x43);ext('STA',0xb7,0xe600);i('LDA',0x86,255);ext('STA',0xb7,0xe3ff);z('INCB',0x5c);i('CMPB',0xc1,16);br('BNE',0x26,'BLANK')
label('MAIN');call('READKEYS');call('MOVE');call('RENDER');d('INC',0x0c,'PHASE');call('DELAY');br('BRA',0x20,'MAIN')
label('READKEYS');z('CLRB',0x5f)
for k,(pa,pb,mask,bit) in enumerate([(0xbf,0x0a,0x20,1),(0x7f,0x0a,0x20,2),(0xf7,2,0x80,4),(0xdf,2,0x80,8),(0xbf,2,0x10,16),(0xdf,2,0x20,16)]):
 i('LDA',0x86,pa);ext('STA',0xb7,0xe600);i('LDA',0x86,pb);ext('STA',0xb7,0xe602);ext('LDA',0xb6,0xe602);i('BITA',0x85,mask);br('BNE',0x26,'K'+str(k));i('ORB',0xca,bit);label('K'+str(k))
d('STB',0xd7,'KEYS');z('RTS',0x39)
label('MOVE')
for k,(bit,var,bound,op,face) in enumerate([(1,'XP',9,0x0a,0),(2,'XP',223,0x0c,1),(4,'YP',0,0x0a,None),(8,'YP',224,0x0c,None)]):
 d('LDA',0x96,'KEYS');i('BITA',0x85,bit);br('BEQ',0x27,'MV'+str(k))
 if face is not None:i('LDA',0x86,face);d('STA',0x97,'FACE')
 d('LDA',0x96,var);i('CMPA',0x81,bound);br('BEQ',0x27,'MV'+str(k));d('DEC' if op==0x0a else 'INC',op,var);label('MV'+str(k))
z('RTS',0x39)
# compose hull + exhaust in 4-byte wide, 32-row temporary raster
label('RENDER');d('LDA',0x96,'XP');d('TST',0x0d,'FACE');br('BEQ',0x27,'ORIGOK');i('SUBA',0x80,9);label('ORIGOK');d('STA',0x97,'XORIG');i('ANDA',0x84,7);d('STA',0x97,'SHIFT');d('LDA',0x96,'YP');i('ANDA',0x84,15);d('STA',0x97,'VSHIFT')
# screen address row*32+col
d('LDA',0x96,'YP');i('ANDA',0x84,0xf0);z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);i('LDB',0xc6,32);z('MUL',0x3d);immw('ADDD',0xc3,0xbe00);emit('TFR D,X',0x1f,0x01);d('LDB',0xd6,'XORIG');z('LSRB',0x54);z('LSRB',0x54);z('LSRB',0x54);z('ABX',0x3a);d('STX',0x9f,'NEW')
# clear buffer 128 bytes
immw('LDX',0x8e,'BUFFER');i('LDB',0xc6,128);z('CLRA',0x4f);label('BUFCLR');idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'BUFCLR')
# Y points at first visible raster line in buffer
immw('LDY',0x8e,'BUFFER');b[-3:]=bytes([0x10,0x8e,0,0]);fix[-1]=(fix[-1][0]+1,*fix[-1][1:]);d('LDB',0xd6,'VSHIFT');z('ASLB',0x58);z('ASLB',0x58);emit('LEAY B,Y',0x31,0xa5)
# select hull pointer and exhaust table (dir, thrust)
immw('LDX',0x8e,'HULL_L');d('TST',0x0d,'FACE');br('BEQ',0x27,'HULL_OK');immw('LDX',0x8e,'HULL_R');label('HULL_OK');d('STX',0x9f,'PTR')
immw('LDX',0x8e,'IDLE_L');d('TST',0x0d,'FACE');br('BEQ',0x27,'EXLEFT');immw('LDX',0x8e,'IDLE_R');label('EXLEFT');d('LDA',0x96,'KEYS');i('BITA',0x85,16);br('BEQ',0x27,'EXBASE');emit('LEAX 72,X',0x30,0x88,72);label('EXBASE');d('LDA',0x96,'PHASE');i('ANDA',0x84,3);i('LDB',0xc6,18);z('MUL',0x3d);emit('LEAX D,X',0x30,0x8b);d('STX',0x9f,'EXTPTR');i('LDA',0x86,6);d('STA',0x97,'ROWCNT')
label('COMPOSE');d('LDX',0x9e,'PTR');
for n in ['S0','S1','S2']:idx('LDA ,X+',0xa6,0x80);d('STA',0x97,n)
d('STX',0x9f,'PTR');d('LDX',0x9e,'EXTPTR')
for n in ['S0','S1','S2']:idx('LDA ,X+',0xa6,0x80);d('ORA',0x9a,n);d('STA',0x97,n)
d('STX',0x9f,'EXTPTR');d('CLR',0x0f,'S3');d('LDB',0xd6,'SHIFT');br('BEQ',0x27,'SHIFTOK');label('SHIFTL');d('LSR',0x04,'S0');d('ROR',0x06,'S1');d('ROR',0x06,'S2');d('ROR',0x06,'S3');z('DECB',0x5a);br('BNE',0x26,'SHIFTL');label('SHIFTOK')
for n in ['S0','S1','S2','S3']:d('LDA',0x96,n);idx('STA ,Y+',0xa7,0xa0)
d('DEC',0x0a,'ROWCNT');br('BNE',0x26,'COMPOSE')
# erase old screen cells
d('TST',0x0d,'OLDVALID');br('BEQ',0x27,'NOOLD');d('LDX',0x9e,'OLD');i('LDA',0x86,0x20);call('FILL8');label('NOOLD')
# use scratch screen cell BFFF to select each PCG code, as SI LOADPCG does
immw('LDX',0x8e,'BUFFER');d('STX',0x9f,'BUFFPTR');i('LDA',0x86,1);d('STA',0x97,'COLCNT')
label('UPLOAD');d('LDA',0x96,'COLCNT');ext('STA',0xb7,0xbfff);emit('LDY <BUFFPTR',0x10,0x9e,0);fix.append((len(b)-1,'BUFFPTR',1,False));z('CLRB',0x5f)
label('UPROW');emit('TFR B,A',0x1f,0x98);z('COMA',0x43);ext('STA',0xb7,0xe600);idx('LDA ,Y',0xa6,0xa4);z('COMA',0x43);ext('STA',0xb7,0xe3ff);idx('LEAY 4,Y',0x31,0x24);z('INCB',0x5c);i('CMPB',0xc1,16);br('BNE',0x26,'UPROW');d('LDX',0x9e,'BUFFPTR');idx('LEAX 1,X',0x30,1);d('LDA',0x96,'COLCNT');i('CMPA',0x81,4);br('BNE',0x26,'UPNEXT');emit('LEAX 60,X',0x30,0x88,60);label('UPNEXT');d('STX',0x9f,'BUFFPTR');d('INC',0x0c,'COLCNT');d('LDA',0x96,'COLCNT');i('CMPA',0x81,9);br('BNE',0x26,'UPLOAD');i('LDA',0x86,0x20);ext('STA',0xb7,0xbfff);i('LDA',0x86,255);ext('STA',0xb7,0xe600)
# publish 8 cells
d('LDX',0x9e,'NEW');d('STX',0x9f,'OLD');i('LDA',0x86,1);d('STA',0x97,'OLDVALID')
for off in [0,1,2,3,32,33,34,35]:
 if off==0:idx('STA ,X',0xa7,0x84)
 elif off<16:idx(f'STA {off},X',0xa7,off)
 else:emit(f'STA {off},X',0xa7,0x88,off)
 if off!=35:z('INCA',0x4c)
z('RTS',0x39)
label('FILL8')
for off in [0,1,2,3,32,33,34,35]:
 if off==0:idx('STA ,X',0xa7,0x84)
 elif off<16:idx(f'STA {off},X',0xa7,off)
 else:emit(f'STA {off},X',0xa7,0x88,off)
z('RTS',0x39)
label('DELAY');emit('LDY #$0800',0x10,0x8e,8,0);label('WAIT');idx('LEAY -1,Y',0x31,0x3f);br('BNE',0x26,'WAIT');z('RTS',0x39)
# user supplied pixel silhouette, cropped to 15x6, points left.
hull=[{11,12},{10,11,12,13},{9,10,11,12,13,14},set(range(3,14)),set(range(15)),set(range(7,13))]
# check original bounds: y2 x14..17 -> x10..13, y3 x13..18 -> x9..14, y4 x7..17 -> x3..13.
# Exhaust is a temporary 5-row-high pattern, extends up to 9 pixels to right of left hull.
idle=[['100','110','101','110','100'],['010','100','111','100','010'],['100','101','110','101','100'],['010','110','100','110','010']]
thrust=[['110010000','101101000','111011011','101100100','110010000'],['101100000','111010100','110101101','101011000','100100000'],['110000000','101101010','111010101','110110000','101010000'],['101010000','110101000','111101011','101100100','110000000']]
def pack(rows,rev=False):
 return bytes(v for row in rows for v in sum(1<<(23-(23-x if rev else x)) for x in row).to_bytes(3,'big'))
data('HULL_L',pack(hull));data('HULL_R',pack(hull,True))
for rev,suff in [(False,'L'),(True,'R')]:
 for name,frames in [('IDLE',idle),('THRUST',thrust)]:
  out=b''.join(pack([set()]+[{15+x for x,p in enumerate(r) if p=='1'} for r in frame],rev) for frame in frames)
  assert len(out)==72;data(name+'_'+suff,out)
label('BUFFER');emit('RMB 128',*([0]*128))
# RMB raw assembler may not emit trailing zeros; use explicit bytes instead.
listing[-1]='        FCB '+','.join(['0']*128)
for at,n,size,relative in fix:
 v=labels[n]
 if relative:
  v-=BASE+at+1;assert -128<=v<=127,(n,v)
 elif size==1:assert v>>8==0xb0,(n,hex(v))
 b[at:at+size]=(v&((1<<(8*size))-1)).to_bytes(size,'big')
assert BASE+len(b)<=0xbd00,hex(BASE+len(b))
(P/'defender_v002.bin').write_bytes(b)
(P/'defender_v002.asm').write_text('; Defender graphics test V0.02; direct Pegasus hardware, based on supplied SI source.\n        ORG $B000\n        SETDP $B0\n'+'\n'.join(listing)+'\n        END START\n')
# Reference geometry checks: all alignments, direction, states and phases; bounds of screen footprints.
for face in [0,1]:
 for frames in [idle,thrust]:
  for frame in frames:
   rows=[hull[0]]+[hull[y+1]|{15+x for x,p in enumerate(r) if p=='1'} for y,r in enumerate(frame)]
   for xs in range(8):
    for ys in range(16):
     buf=bytearray(128)
     for yy,row in enumerate(rows):
      row={23-x for x in row} if face else row
      val=sum(1<<(31-x-xs) for x in row);buf[(yy+ys)*4:(yy+ys+1)*4]=val.to_bytes(4,'big')
     reconstructed={(x,y) for y in range(32) for x in range(32) if buf[y*4+x//8]&(128>>(x%8))}
     assert reconstructed=={((23-x if face else x)+xs,y+ys) for y,row in enumerate(rows) for x in row}
for x in range(9,224):
 for y in range(225):
  for face in (0,1):
   col=(x-9*face)//8; row=y//16
   assert 0<=col<=27 and 0<=row<=14 and 0xbe00+(row+1)*32+col+3<0xbfff
print(f'{len(b)} bytes, ${BASE:04X}-${BASE+len(b)-1:04X}; 2048 geometry cases pass; screen footprint bounds pass')
print('Labels:',labels)
