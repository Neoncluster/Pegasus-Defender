from pathlib import Path
import struct
P=Path(__file__).resolve().parent; BASE=0x5000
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
WORLD={'CAM','EX','ETX','H1X','H2X','FX','BXWORLD','HX','MDX','H3X','H4X'} | {f'H{k}X' for k in range(5,11)}
def data(n,vals):
 if n in WORLD and len(vals)==1: vals=list(int(vals[0]).to_bytes(2,'big'))
 label(n);emit('FCB '+','.join(f'${v:02X}' for v in vals),*vals)
def ld(n):d('LDD',0xdc,n)
def st(n):d('STD',0xdd,n)
def plus(n):d('ADDD',0xd3,n)
def minus(n):d('SUBD',0x93,n)
def add(v):immw('ADDD',0xc3,v&65535)
def cmp(v):emit(f'CMPD #${v:04X}',0x10,0x83,v>>8,v&255)
def wrap():i('ANDA',0x84,7)
def player(offset=0):z('CLRA',0x4f);d('LDB',0xd6,'XP');plus('CAM');add(offset);wrap()
def distance(n,offset=14):player(offset);minus(n);wrap();cmp(16)
def step(n,delta):ld(n);add(delta);wrap();st(n)
def signextend_a():emit('TFR A,B',0x1f,0x89);emit('SEX',0x1d)
def screenpos(n):ld(n);minus('CAM');call('VISIBLE')
def uploadclip():call('CLIPUPLOAD')
def ldy(n):emit('LDY #'+n,0x10,0x8e,0,0);fix.append((len(b)-2,n,2,False))
def sty_dp(n):emit('STY <'+n,0x10,0x9f,0);fix.append((len(b)-1,n,1,False))
def ldy_dp(n):emit('LDY <'+n,0x10,0x9e,0);fix.append((len(b)-1,n,1,False))
ext('JMP',0x7e,'BOOT')
for n,v in [('XP',160),('YP',100),('FACE',0),('KEYS',0),('PHASE',0),('XORIG',0),('SHIFT',0),('VSHIFT',0),('ROWCNT',0),('COLCNT',0),('SCAN',0),('S0',0),('S1',0),('S2',0),('S3',0),('OLDVALID',0),('VEL',0),('FRAC',0),('CAM',0),('LASTCAM',255),('TCODE',0),('TCOUNT',0)]:data(n,[v])
data('OLD',[0,0]);data('NEW',[0,0]);data('PTR',[0,0]);data('EXTPTR',[0,0]);data('BUFFPTR',[0,0]);data('CELL',[0,0]);data('LASOLD',[0,0]);data('LASCOL',[0]);data('LASY',[0]);data('LASDIR',[0]);data('LASACTIVE',[0]);data('LASCOUNT',[0])
data('CARRY',[0]);data('HID',[0]);data('HX',[0]);data('HSHIFT',[0]);data('HROW',[0]);data('HCODE',[0]);data('HYOFF',[0]);data('TSTART',[0]);data('TEND',[0]);data('EX',[40]);data('EY',[48]);data('EDIR',[0]);data('EWAIT',[0]);data('EOLD',[0,0]);data('ESX',[0]);data('EROW',[0,0]);data('ETARGET',[0]);data('EABDUCT',[0]);data('ETX',[0]);data('ETY',[0]);
for n in ['BAGE','BXWORLD','BYCENTER','BXCOUNT','BXLEFT','BXX','BYY','BXCODE','BXMASK']:data(n,[0])
for n in ['BXPTR','BXCELL']:data(n,[0,0])
for n,v in [('FALLID',0),('FX',0),('FY',0),('ARMED',0),('RESCUES',0),('SAFEID',0),('DROPY',0),('EMUT',0),('MDX',0)]:data(n,[v])
data('FOLD',[0,0]);data('EDGE',[0]);data('TSHIFT',[0]);data('TBLOCK',[0]);data('HPOS',[0,0]);data('VISIBLEEN',[0]);data('HSX',[0])
for n in ['RCAM','RTDEST','RRBUF','RROLD','RRCELL','RRNEXT']:data(n,[0,0])
for n in ['TVIRT','TPHYS','TEVICT','RRY','RRX','RRMASK','RRCODE','RRDIRTY','TMISS']:data(n,[0])
data('EINDEX',[0]);data('OVY',[0,0]);data('OVMISS',[0]);data('HTMP',[0]);data('HTRY',[0]);data('TARGTMP',[0]);
for k,v in enumerate([112,1200,560,1760,0,0,0,0,0,0],1):data(f'H{k}X',[v])
for k in range(1,11):data(f'H{k}LOST',[0])
data('HIDX',[0]);
for n in ['LIVES','DEATH','WAVE','WAVETIME','SHOTIDX','FIREIDX','SHOTY','SHOTDX','SHOTDY','SHOTTTL','PBY','SHOTCOOL','RESTARTARM']:data(n,[0])
for n in ['SHOTX','PBX']:data(n,[0,0])
data('HMAP',[0]*11);data('TMAP',[0]*11);data('OVRAW',[0]);data('RROFF',[0]);data('LOANCOUNT',[0]);data('LOANCURSOR',[0]);data('HUDDIGIT',[0]);data('HUDSHIFT',[0]);data('HUDROW',[0]);data('HUDCOUNT',[0]);data('BOMBS',[3]);data('SCOREDIGITS',[0]*6);data('LAS2OLD',[0,0]);data('LAS2COL',[0]);data('LAS2Y',[0]);data('LAS2DIR',[0]);data('LAS2ACTIVE',[0]);data('LAS2MODE',[0]);data('LASCOOL',[0]);data('BOMBLATCH',[0]);data('BOMBRNG',[0xA5]);data('BOMBACT',[0]);data('BOMBTARGET',[0]);data('SPACEWORLD',[0]);data('HUMLEFT',[10]);data('SCOREDIRTY',[0]);data('RESCUECARRY',[0])
for n in ['HYPERLATCH','GAMEOVER','BAITCLOCK','BONUSTTL','BONUSKIND','BONUSY','BONUSX','BONUSXLO','BONUSCOUNT','OLDSCORE','WAVEBONUS','HITID','HITPOS','HITPOSLO']:data(n,[0])
for n in ['EXCOUNT','EXID','HBT','HBX','HBXLO','HBY','HBOFF']:data(n,[0])
label('START'); i('LDA',0x86,0x50);emit('TFR A,DP',0x1f,0x8b);immw('LDS',0xce,0xbdff) # LDS uses prefix, fix below
# Replace LDU opcode with prefixed LDS; easier fix immediately
b[-3:]=bytes([0x10,0xce,0xbd,0xff]);listing[-1]='        LDS #$BDFF'
# exact SI PIA setup
for val,ports in [(0,[0xe601,0xe603]),(255,[0xe600]),(15,[0xe602]),(4,[0xe601,0xe603]),(2,[0xe602])]:
 i('LDA',0x86,val)
 for port in ports:ext('STA',0xb7,port)
# state reset; use blank glyph $20 initialized directly
for n,v in [('XP',160),('YP',100),('FACE',0),('PHASE',0),('OLDVALID',0),('VEL',0),('FRAC',0),('CAM',0),('LASTCAM',255),('LASACTIVE',0),('CARRY',0),('EX',40),('EY',48),('EDIR',0),('EWAIT',0),('ETARGET',0),('EABDUCT',0),('H1LOST',0),('H2LOST',0)]:(immw('LDD',0xcc,v),st(n)) if n in WORLD else (i('LDA',0x86,v),d('STA',0x97,n))
d('CLR',0x0f,'LASOLD');emit('CLR <LASOLD+1',0x0f,0);fix.append((len(b)-1,'LASOLDLO',1,False))
for n in ['LAS2ACTIVE','LAS2MODE','LASCOOL','LAS2OLD','LAS2OLDLO']:d('CLR',0x0f,n)
immw('LDX',0x8e,0);d('STX',0x9f,'EOLD');immw('LDX',0x8e,0xbe00);i('LDA',0x86,0x20)
label('CLEAR');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,0xc000);br('BNE',0x26,'CLEAR')
i('LDB',0xc6,0)
label('BLANK');emit('TFR B,A',0x1f,0x98);z('COMA',0x43);ext('STA',0xb7,0xe600);i('LDA',0x86,255);ext('STA',0xb7,0xe200);z('INCB',0x5c);i('CMPB',0xc1,16);br('BNE',0x26,'BLANK')
ext('LDA',0xb6,'TITLEFLAG');br('BEQ',0x27,'NOTITLE');z('CLRA',0x4f);ext('STA',0xb7,'TITLEFLAG');call('TITLE');call('WSCLEAR');label('NOTITLE')
for n,v in [('H1X',112),('H2X',1200),('FALLID',0),('FX',0),('FY',0),('ARMED',0),('RESCUES',0),('SAFEID',0),('DROPY',0),('EMUT',0),('MDX',0)]:(immw('LDD',0xcc,v),st(n)) if n in WORLD else (i('LDA',0x86,v),d('STA',0x97,n))
immw('LDX',0x8e,0);d('STX',0x9f,'FOLD');d('CLR',0x0f,'BAGE');d('CLR',0x0f,'BXCOUNT');call('TERRINIT');call('RADARINIT');call('SHIPINIT');call('OVINIT');d('CLR',0x0f,'SPACEWORLD');i('LDA',0x86,1);d('STA',0x97,'WAVE');call('MULTIINIT');call('GAMEINIT');call('BUILDHMAP');label('MAIN');d('CLR',0x0f,'OVMISS');call('READKEYS');call('OVERGATE');d('TST',0x0d,'WAVETIME');br('BEQ',0x27,'MAINPLAY');ext('JMP',0x7e,'WSPAUSE');label('MAINPLAY');call('HYPERSPACE');call('PLAYERSTEP');call('ALLFSTEP');call('BUILDHMAP');call('PLAYERPICKUP');call('ALLSTEP');call('SMARTBOMB');call('DAMAGE');call('SHOTSTEP');label('MAINRENDER');call('BXERASE');call('LASERASE');call('PLANETCHECK');call('PLAYERDRAW');call('WAVEQUIET');call('PLAYERBURST');call('HUMANS');call('ALLDRAW');call('EXDRAW');call('HUMBURST');call('BONUSDRAW');call('SHOTDRAW');call('ALLBURST');call('RADARTICK');call('WAVECHECK');d('TST',0x0d,'WAVETIME');br('BEQ',0x27,'MAINCONT');ext('JMP',0x7e,'WSENTER');label('MAINCONT');call('BAITERTICK');call('SCOREHUD');call('RESTARTCHECK');d('INC',0x0c,'PHASE');call('DELAY');br('BRA',0x20,'MAIN')
label('READKEYS');z('CLRB',0x5f)
for k,(pa,pb,mask,bit) in enumerate([(0xfd,2,0x40,17),(0xfe,2,0x40,18),(0xdf,0x0a,0x20,4),(0xbf,0x0a,0x20,8),(0xbf,2,0x10,32),(0xdf,2,0x20,64),(0xf7,2,0x40,128)]):
 i('LDA',0x86,pa);ext('STA',0xb7,0xe600);i('LDA',0x86,pb);ext('STA',0xb7,0xe602);ext('LDA',0xb6,0xe602);i('BITA',0x85,mask);br('BNE',0x26,'K'+str(k));i('ORB',0xca,bit);label('K'+str(k))
d('STB',0xd7,'KEYS');z('RTS',0x39)
label('MOVE')
# Preserve the previous screen anchor and facing until the end of this update.
d('LDA',0x96,'XP');d('LDB',0xd6,'FACE');emit('PSHS A,B',0x34,6)
# K/L select facing AND thrust; Q/A move vertically; space fires.
d('LDA',0x96,'KEYS');i('BITA',0x85,1);br('BEQ',0x27,'FACE1');d('CLR',0x0f,'FACE');label('FACE1');d('LDA',0x96,'KEYS');i('BITA',0x85,2);br('BEQ',0x27,'VERT');i('LDA',0x86,1);d('STA',0x97,'FACE')
label('VERT')
# Four physical scanlines per update, saturating at the original limits.
for k,(bit,bound,op,branch) in enumerate([(4,32,0x80,0x24),(8,250,0x8b,0x23)]):
 d('LDA',0x96,'KEYS');i('BITA',0x85,bit);br('BEQ',0x27,'V'+str(k));d('LDA',0x96,'YP');i('SUBA' if k==0 else 'ADDA',op,4);i('CMPA',0x81,bound);br('BHS' if k==0 else 'BLS',branch,'VSTORE'+str(k));i('LDA',0x86,bound);label('VSTORE'+str(k));d('STA',0x97,'YP');label('V'+str(k))
# Ease the hull toward the trailing side of the screen on a reversal.
d('TST',0x0d,'FACE');br('BNE',0x26,'ANCHR');i('LDB',0xc6,160);br('BRA',0x20,'ANCH');label('ANCHR');i('LDB',0xc6,80);label('ANCH');d('CMPB',0xd1,'XP');br('BEQ',0x27,'ACCEL');br('BLO',0x25,'ANCHDEC');d('INC',0x0c,'XP');d('INC',0x0c,'XP');br('BRA',0x20,'ACCEL');label('ANCHDEC');d('DEC',0x0a,'XP');d('DEC',0x0a,'XP')
# Signed velocity in quarter-pixels per update, capped at +/-28.
label('ACCEL');d('LDA',0x96,'FACE');idx('CMPA 1,S',0xa1,0x61);br('BNE',0x26,'CAMSTEP');d('LDA',0x96,'KEYS');i('BITA',0x85,16);br('BEQ',0x27,'DRAG');d('TST',0x0d,'FACE');br('BNE',0x26,'ACCR');d('LDA',0x96,'VEL');br('BEQ',0x27,'ACCLNORMAL');br('BMI',0x2b,'ACCLNORMAL');i('SUBA',0x80,2);label('ACCLNORMAL');i('SUBA',0x80,2);i('CMPA',0x81,0xe4);br('BPL',0x2a,'ACCSTORE');i('LDA',0x86,0xe4);br('BRA',0x20,'ACCSTORE');label('ACCR');d('LDA',0x96,'VEL');br('BPL',0x2a,'ACCRNORMAL');i('ADDA',0x8b,2);label('ACCRNORMAL');i('ADDA',0x8b,2);i('CMPA',0x81,28);br('BMI',0x2b,'ACCSTORE');i('LDA',0x86,28);label('ACCSTORE');d('STA',0x97,'VEL');br('BRA',0x20,'CAMSTEP')
# Coasting friction: one quarter-pixel per update, saturating at zero.
label('DRAG');d('LDA',0x96,'VEL');br('BEQ',0x27,'CAMSTEP');br('BMI',0x2b,'DRAGNEG');z('DECA',0x4a);br('BRA',0x20,'DRAGSTORE');label('DRAGNEG');z('INCA',0x4c);label('DRAGSTORE');d('STA',0x97,'VEL')
# Keep fractional position positive; arithmetic shift rounds signed steps down.
label('CAMSTEP');d('LDA',0x96,'VEL');d('ADDA',0x9b,'FRAC');emit('PSHS A',0x34,0x02);i('ANDA',0x84,3);d('STA',0x97,'FRAC');emit('PULS A',0x35,0x02);z('ASRA',0x47);z('ASRA',0x47);idx('ADDA ,S+',0xab,0xe0);d('SUBA',0x90,'XP');emit('PULS B',0x35,4);signextend_a();plus('CAM');wrap();st('CAM');z('RTS',0x39)
# Upload 57 nonblank resident terrain glyphs. Cache misses use the intended terrain cell.
label('TERRINIT');immw('LDX',0x8e,'TERRGLYPHS');emit('LDY #$BE00',0x10,0x8e,0xbe,0);i('LDA',0x86,0x21);d('STA',0x97,'TCODE')
label('TINIT0');d('LDA',0x96,'TCODE');idx('STA ,Y',0xa7,0xa4);call('TUPLOAD');d('INC',0x0c,'TCODE');d('LDA',0x96,'TCODE');i('CMPA',0x81,0x5a);br('BNE',0x26,'TINIT0');i('LDA',0x86,0x20);idx('STA ,Y',0xa7,0xa4);z('RTS',0x39)
# X points at 16 pre-inverted bytes, Y selects the screen cell.
# Unrolled writes minimise time the scratch glyph is visible.
label('TUPLOAD');emit('LEAY $2400,Y',0x31,0xa9,0x24,0)
for row in range(16):
 i('LDA',0x86,255-row);ext('STA',0xb7,0xe600);idx('LDA ,X+',0xa6,0x80);idx('STA ,Y',0xa7,0xa4)
emit('LEAY -$2400,Y',0x31,0xa9,0xdc,0);i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
# Terrain cache: 58 physical slots (including blank) for 88 virtual glyphs.
# Cache plan is recalculated on camera change; copy physical screen map every update.
label('TERRDRAW');ld('CAM');emit('CMPD <RCAM',0x10,0x93,0);fix.append((len(b)-1,'RCAM',1,False));br('BNE',0x26,'TNEWVIEW');d('TST',0x0d,'LASTCAM');br('BNE',0x26,'TCOPY');z('RTS',0x39);label('TNEWVIEW');st('RCAM');call('TERRPLAN')
label('TCOPY');immw('LDX',0x8e,'TSCREEN')
emit('LDY #$BFC0',0x10,0x8e,0xbf,0xc0);label('TCOPYLOOP');
for _ in range(32):idx('LDD ,X++',0xec,0x81);idx('STD ,Y++',0xed,0xa1)
d('CLR',0x0f,'LASTCAM');z('RTS',0x39)
label('TERRPLAN');d('CLR',0x0f,'TMISS');d('TST',0x0d,'SPACEWORLD');br('BEQ',0x27,'TPNORMAL');ext('JMP',0x7e,'SPACEGROUND');label('TPNORMAL');ld('CAM');i('ANDB',0xc4,7);d('STB',0xd7,'TSHIFT');ld('CAM')
for _ in range(3):z('LSRA',0x44);z('RORB',0x56)
d('STB',0xd7,'TBLOCK');immw('LDU',0xce,'TVMAP')
for r in range(2):
 immw('LDX',0x8e,'TGRID'+str(r));ldy('WORLDBLOCKS');z('CLRA',0x4f);d('LDB',0xd6,'TBLOCK');idx('LEAY D,Y',0x31,0xab);immw('LDU',0xce,'TERRMAP'+str(r));d('LDB',0xd6,'TSHIFT');idx('LEAU B,U',0x33,0xc5);label('TDLOOP'+str(r))
 for _ in range(4):idx('LDA ,Y+',0xa6,0xa0);idx('LDA A,U',0xa6,0xc6);idx('STA ,X+',0xa7,0x80)
 immw('CMPX',0x8c,'TGRID'+str(r+1));br('BNE',0x26,'TDLOOP'+str(r))
immw('LDX',0x8e,'TGRID0');immw('LDU',0xce,'TVMAP');label('TDPHYS')
for j in range(4):
 idx('LDA ,X+',0xa6,0x80);idx('LDA A,U',0xa6,0xc6);emit('STA 63,X',0xa7,0x88,63);br('BNE',0x26,'TDPHIT'+str(j));d('INC',0x0c,'TMISS');label('TDPHIT'+str(j))
immw('CMPX',0x8c,'TGRID2');br('BNE',0x26,'TDPHYS')
d('TST',0x0d,'TMISS');br('BNE',0x26,'TMISSPLAN');z('RTS',0x39);label('TMISSPLAN');label('TNCLR');call('TNCLEAR')
immw('LDX',0x8e,'TGRID0');ldy('TNEED');i('LDB',0xc6,1);label('TNMARK')
for _ in range(4):idx('LDA ,X+',0xa6,0x80);idx('STB A,Y',0xe7,0xa6)
immw('CMPX',0x8c,'TGRID2');br('BNE',0x26,'TNMARK')
# Protect glyphs still referenced by the old visible terrain until the new map is committed.
immw('LDX',0x8e,0xbfc0);ldy('TRMAP');immw('LDU',0xce,'TNEED');i('LDB',0xc6,1);label('TPIN');idx('LDA ,X+',0xa6,0x80);i('CMPA',0x81,0x21);br('BLO',0x25,'TPNEXT');i('CMPA',0x81,0x5a);br('BHS',0x24,'TPNEXT');idx('LDA A,Y',0xa6,0xa6);idx('STB A,U',0xe7,0xc6);label('TPNEXT');immw('CMPX',0x8c,0xc000);br('BNE',0x26,'TPIN')
immw('LDX',0x8e,'TGRID0');immw('LDU',0xce,'TVMAP');label('TRESOLVE');idx('LDA ,X',0xa6,0x84);idx('LDB A,U',0xe6,0xc6);br('BNE',0x26,'TFOUND');d('STA',0x97,'TVIRT');d('STX',0x9f,'RTDEST');emit('PSHS X',0x34,0x10);call('TALLOC');emit('TFR A,B',0x1f,0x89);emit('PULS X',0x35,0x10);label('TFOUND');emit('STB 64,X',0xe7,0x88,64);idx('LEAX 1,X',0x30,1);immw('CMPX',0x8c,'TGRID2');br('BNE',0x26,'TRESOLVE');z('RTS',0x39)
# Evict a resident not required anywhere in the upcoming view. Round robin.
label('TALLOC');label('TASLOT');d('LDA',0x96,'TEVICT');i('ADDA',0x8b,1);i('CMPA',0x81,0x5a);br('BLO',0x25,'TAWRAP');i('LDA',0x86,0x21);label('TAWRAP');d('STA',0x97,'TEVICT');immw('LDX',0x8e,'TRMAP');idx('LDA A,X',0xa6,0x86);immw('LDX',0x8e,'TNEED');idx('LDB A,X',0xe6,0x86);br('BNE',0x26,'TASLOT');d('STA',0x97,'TCODE');immw('LDX',0x8e,'TVMAP');z('CLRB',0x5f);idx('STB A,X',0xe7,0x86);d('LDA',0x96,'TVIRT');d('LDB',0xd6,'TEVICT');idx('STB A,X',0xe7,0x86);immw('LDX',0x8e,'TRMAP');idx('STA B,X',0xa7,0x85);immw('LDX',0x8e,'OVVALID');emit('PSHS A',0x34,2);z('CLRA',0x4f);idx('STA B,X',0xa7,0x85);emit('PULS A',0x35,2)
# Temporarily select the destination cell for PCG upload, then restore its old code until TCOPY.
# Never select the top-right HUD cell during runtime.
i('SUBA',0x80,0x21);i('LDB',0xc6,16);z('MUL',0x3d);immw('LDX',0x8e,'TERRGLYPHS');idx('LEAX D,X',0x30,0x8b);emit('PSHS X',0x34,0x10);ldy_dp('RTDEST');emit('LEAY TGRIDDELTA,Y',0x31,0xa9,0,0);fix.append((len(b)-2,'TGRIDDELTA',2,False));emit('PULS X',0x35,0x10);call('TSPANPREP');br('BNE',0x26,'TAPART');idx('LDA ,Y',0xa6,0xa4);emit('PSHS A',0x34,2);d('LDA',0x96,'TEVICT');idx('STA ,Y',0xa7,0xa4);call('TUPLOAD');br('BRA',0x20,'TAREST');label('TAPART');idx('LDA ,Y',0xa6,0xa4);emit('PSHS A',0x34,2);d('LDA',0x96,'TEVICT');idx('STA ,Y',0xa7,0xa4);call('TSPANWRITE');label('TAREST');emit('PULS A',0x35,2);idx('STA ,Y',0xa7,0xa4);d('LDA',0x96,'TEVICT');z('RTS',0x39)
# Both atlas glyphs have verified blank rows outside their nonblank ranges.
# Compute union before selecting the physical glyph; only short unions use the partial writer.
label('TSPANPREP');d('LDB',0xd6,'TCODE');br('BEQ',0x27,'TSPANNO');emit('PSHS U',0x34,0x40);immw('LDU',0xce,'TSPAN');i('SUBB',0xc0,0x21);z('ASLB',0x58);z('CLRA',0x4f);idx('LDD D,U',0xec,0xcb);st('TSTART');d('LDB',0xd6,'TVIRT');i('SUBB',0xc0,0x21);z('ASLB',0x58);z('CLRA',0x4f);idx('LDD D,U',0xec,0xcb);emit('PULS U',0x35,0x40);d('CMPA',0x91,'TSTART');br('BLS',0x23,'TSPANMIN');d('LDA',0x96,'TSTART');label('TSPANMIN');d('CMPB',0xd1,'TEND');br('BHS',0x24,'TSPANMAX');d('LDB',0xd6,'TEND');label('TSPANMAX');d('STA',0x97,'TSTART');d('STB',0xd7,'TEND');d('SUBB',0xd0,'TSTART');i('CMPB',0xc1,8);br('BHS',0x24,'TSPANNO');idx('LEAX A,X',0x30,0x86);d('LDB',0xd6,'TEND');z('COMB',0x53);z('DECB',0x5a);d('STB',0xd7,'TEND');emit('TFR A,B',0x1f,0x89);z('COMB',0x53);i('LDA',0x86,1);z('RTS',0x39);label('TSPANNO');z('CLRA',0x4f);z('RTS',0x39)
label('TSPANWRITE');emit('LEAY $2400,Y',0x31,0xa9,0x24,0);label('TSPANLOOP');ext('STB',0xf7,0xe600);idx('LDA ,X+',0xa6,0x80);idx('STA ,Y',0xa7,0xa4);z('DECB',0x5a);d('CMPB',0xd1,'TEND');br('BNE',0x26,'TSPANLOOP');emit('LEAY -$2400,Y',0x31,0xa9,0xdc,0);i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)

# Raw 16 contiguous scanlines, non-inverted. X destination cell, Y source.
label('RAWUPLOAD');z('CLRB',0x5f);label('RAWLOOP');emit('TFR B,A',0x1f,0x98);z('COMA',0x43);ext('STA',0xb7,0xe600);idx('LDA ,Y+',0xa6,0xa0);z('COMA',0x43);emit('STA $2400,X',0xa7,0x89,0x24,0);z('INCB',0x5c);i('CMPB',0xc1,16);br('BNE',0x26,'RAWLOOP');i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
# Reset cache state and scanner on every START (including reload without reset).
label('RADARINIT');d('CLR',0x0f,'LOANCOUNT');immw('LDX',0x8e,'OVCLASS');i('LDB',0xc6,0x21);z('CLRA',0x4f);label('LOANRESET');idx('STA B,X',0xa7,0x85);z('INCB',0x5c);i('CMPB',0xc1,0x5a);br('BLO',0x25,'LOANRESET');immw('LDX',0x8e,'TVMAP');z('CLRB',0x5f);label('RCINIT');emit('TFR B,A',0x1f,0x98);i('ANDA',0x84,127);i('CMPA',0x81,0x20);br('BLO',0x25,'RCZERO');i('CMPA',0x81,0x5a);br('BLO',0x25,'RCPUT');label('RCZERO');z('CLRA',0x4f);label('RCPUT');idx('STA ,X+',0xa7,0x80);emit('STA 127,X',0xa7,0x89,0,127);z('INCB',0x5c);br('BNE',0x26,'RCINIT');immw('LDD',0xcc,0xffff);st('RCAM');i('LDA',0x86,0x20);d('STA',0x97,'TEVICT');immw('LDX',0x8e,'RADBUF');z('CLRA',0x4f);label('ROINIT');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,'RADOLDEND');br('BNE',0x26,'ROINIT');immw('LDX',0x8e,0xbe08);d('STX',0x9f,'RRCELL');i('LDA',0x86,0x60);d('STA',0x97,'RRCODE');label('RINITGLYPH');d('LDX',0x9e,'RRCELL');d('LDA',0x96,'RRCODE');idx('STA ,X',0xa7,0x84);ldy('RADBUF');call('RADUPLOADPAIR');d('LDX',0x9e,'RRCELL');idx('LEAX 1,X',0x30,1);d('STX',0x9f,'RRCELL');d('INC',0x0c,'RRCODE');d('LDA',0x96,'RRCODE');i('CMPA',0x81,0x70);br('BNE',0x26,'RINITGLYPH');z('RTS',0x39)
# Every fourth update: camera-relative 1:16 scanner, fixed central viewport.
label('RADARTICK');d('TST',0x0d,'BOMBACT');br('BNE',0x26,'RADAR');d('LDA',0x96,'PHASE');i('BITA',0x85,3);br('BEQ',0x27,'RADAR');z('RTS',0x39)
label('RADAR');ld('CAM');wrap()
for _ in range(4):z('LSRA',0x44);z('RORB',0x56)
i('SUBB',0xc0,56);i('ANDB',0xc4,127);d('STB',0xd7,'RROFF')
d('TST',0x0d,'SPACEWORLD');br('BEQ',0x27,'RADNORMAL');call('SPACERADAR');ext('JMP',0x7e,'RADBRACKET');label('RADNORMAL')
# 8 phase tables, each containing only three occupied terrain rows per tile.
# Starting tile = offset // 8; wrap within the selected 48-byte phase.
i('ANDB',0xc4,7);i('LDA',0x86,48);z('MUL',0x3d);immw('LDX',0x8e,'RADPHASE');idx('LEAX D,X',0x30,0x8b);d('STX',0x9f,'RRBUF');emit('LEAX 48,X',0x30,0x88,48);d('STX',0x9f,'RRNEXT');d('LDX',0x9e,'RRBUF');d('LDB',0xd6,'RROFF');z('LSRB',0x54);z('LSRB',0x54);z('LSRB',0x54);i('LDA',0x86,3);z('MUL',0x3d);idx('LEAX D,X',0x30,0x8b);ldy('RADBUF')
label('RBASELOOP');immw('LDD',0xcc,0);idx('STD ,Y++',0xed,0xa1);z('CLRA',0x4f)
for _ in range(5):idx('STD ,Y++',0xed,0xa1)
for _ in range(3):idx('LDA ,X+',0xa6,0x80);idx('STA ,Y+',0xa7,0xa0)
z('CLRA',0x4f);idx('STA ,Y+',0xa7,0xa0);d('CMPX',0x9c,'RRNEXT');br('BNE',0x26,'RBASECONT');d('LDX',0x9e,'RRBUF');label('RBASECONT');emit('CMPY #RADOLD',0x10,0x8c,0,0);fix.append((len(b)-2,'RADOLD',2,False));br('BNE',0x26,'RBASELOOP')
label('RADBRACKET')
# A solid 2x2 player marker; left/top anchor at the previous marker position.
d('TST',0x0d,'DEATH');br('BNE',0x26,'RNPLAYER');d('LDA',0x96,'YP');call('RY');player(6);call('RPOINT');player(22);call('RPOINT');d('DEC',0x0a,'RRY');player(6);call('RPOINT');player(22);call('RPOINT');label('RNPLAYER')
# standing humans, a distinct two-row marker at ground level.
i('LDA',0x86,1);d('STA',0x97,'HIDX');label('RHLOOP');d('LDA',0x96,'HIDX');call('HAVAILABLE');br('BEQ',0x27,'RHNO');i('LDA',0x86,13);d('STA',0x97,'RRY');d('LDA',0x96,'HIDX');call('HGETX');call('RPOINT');d('INC',0x0c,'RRY');idx('LEAX 1,X',0x30,1);z('INCB',0x5c);idx('LDA ,X',0xa6,0x84);d('ORA',0x9a,'RRMASK');idx('STA ,X',0xa7,0x84);label('RHNO');d('INC',0x0c,'HIDX');d('LDA',0x96,'HIDX');i('CMPA',0x81,11);br('BLO',0x25,'RHLOOP')
# carried human, falling human, and abducting/active enemy, even offscreen.
d('TST',0x0d,'CARRY');br('BEQ',0x27,'RNCARRY');d('LDA',0x96,'YP');call('RY');d('INC',0x0c,'RRY');player(6);call('RPOINT');label('RNCARRY')
call('ALLRADAR')
# Direct delta update: static frame and physical cell IDs established at RADARINIT.
immw('LDX',0x8e,'RADBUF');d('STX',0x9f,'RRBUF');immw('LDX',0x8e,'RADOLD');d('STX',0x9f,'RROLD');immw('LDX',0x8e,0xbe08);d('STX',0x9f,'RRCELL');i('LDA',0x86,0x60);d('STA',0x97,'RRCODE');label('RTILE');immw('LDX',0x8e,'RADMASKS');d('LDB',0xd6,'RRCODE');i('SUBB',0xc0,0x60);idx('LDA B,X',0xa6,0x85);d('STA',0x97,'HUDSHIFT');d('STA',0x97,'HUDCOUNT');d('STA',0x97,'HUDROW');i('CMPB',0xc1,7);br('BEQ',0x27,'RTILELEFT');i('CMPB',0xc1,8);br('BNE',0x26,'RTILEMASKED');i('LDA',0x86,1);br('BRA',0x20,'RTILERET');label('RTILELEFT');i('LDA',0x86,128);label('RTILERET');d('STA',0x97,'HUDROW');i('LDA',0x86,255);d('STA',0x97,'HUDCOUNT');label('RTILEMASKED');d('LDX',0x9e,'RROLD');ldy_dp('RRBUF');emit('LDU <RRCELL',0xde,0);fix.append((len(b)-1,'RRCELL',1,False))
for row in range(0,16,2):
 idx('LDD ,Y++',0xec,0xa1);emit('CMPD ,X',0x10,0xa3,0x84);br('BEQ',0x27,'RDELTA'+str(row));idx('STD ,X',0xed,0x84);emit('PSHS B',0x34,4)
 for rr in (row,row+1):
  if rr%2:emit('PULS A',0x35,2)
  d('ORA',0x9a,'HUDCOUNT' if rr==0 else 'HUDROW' if rr==1 else 'HUDSHIFT');z('COMA',0x43);i('LDB',0xc6,255-((rr+3)&15));ext('STB',0xf7,0xe600);emit(f'STA ${0x2400+(32 if rr+3>=16 else 0):04X},U',0xa7,0xc9,0x24,32 if rr+3>=16 else 0)
 label('RDELTA'+str(row));idx('LEAX 2,X',0x30,2)
d('STX',0x9f,'RROLD');sty_dp('RRBUF');d('LDX',0x9e,'RRCELL');idx('LEAX 1,X',0x30,1);d('STX',0x9f,'RRCELL');d('INC',0x0c,'RRCODE');d('LDA',0x96,'RRCODE');i('CMPA',0x81,0x70);br('BEQ',0x27,'RTDONE');ext('JMP',0x7e,'RTILE');label('RTDONE');i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
# Split the logical radar tile across both character rows, offset by 3 scanlines.
label('RADUPLOADPAIR');emit('PSHS X',0x34,0x10);immw('LDX',0x8e,'RADMASKS');d('LDB',0xd6,'RRCODE');i('SUBB',0xc0,0x60);idx('LDA B,X',0xa6,0x85);d('STA',0x97,'HUDSHIFT');immw('LDX',0x8e,'HUDTEMP');z('CLRA',0x4f);idx('STA ,X+',0xa7,0x80);i('LDA',0x86,255);idx('STA ,X+',0xa7,0x80);d('LDA',0x96,'HUDSHIFT');idx('STA ,X+',0xa7,0x80);i('LDB',0xc6,13);label('RUPTOP');idx('LDA ,Y+',0xa6,0xa0);d('ORA',0x9a,'HUDSHIFT');idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'RUPTOP')
for _ in range(3):idx('LDA ,Y+',0xa6,0xa0);d('ORA',0x9a,'HUDSHIFT');idx('STA ,X+',0xa7,0x80)
d('LDA',0x96,'HUDSHIFT')
for _ in range(3):idx('STA ,X+',0xa7,0x80)
i('LDA',0x86,255);idx('STA ,X+',0xa7,0x80);z('CLRA',0x4f);i('LDB',0xc6,9);label('RUPZERO');idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'RUPZERO');d('LDA',0x96,'RRCODE');i('CMPA',0x81,0x67);br('BEQ',0x27,'RUPLEFT');i('CMPA',0x81,0x68);br('BNE',0x26,'RUPWRITE');i('LDA',0x86,1);br('BRA',0x20,'RUPRET');label('RUPLEFT');i('LDA',0x86,128);label('RUPRET');immw('LDX',0x8e,'HUDTEMP');idx('ORA 4,X',0xaa,4);idx('STA 4,X',0xa7,4);d('LDA',0x96,'RRCODE');i('CMPA',0x81,0x67);br('BNE',0x26,'RUPRIGHT2');i('LDA',0x86,128);br('BRA',0x20,'RUPRET2');label('RUPRIGHT2');i('LDA',0x86,1);label('RUPRET2');emit('STA 19,X',0xa7,0x88,19);i('LDA',0x86,255);idx('STA 3,X',0xa7,3);emit('STA 20,X',0xa7,0x88,20);label('RUPWRITE');emit('PULS X',0x35,0x10);ldy('HUDTEMP');call('RAWUPLOAD');emit('LEAX 32,X',0x30,0x88,32);d('LDA',0x96,'RRCODE');i('SUBA',0x80,0x52);idx('STA ,X',0xa7,0x84);call('RAWUPLOAD');z('RTS',0x39)
data('RADMASKS',[128]+[0]*14+[1]);data('HUDTEMP',[0]*32)
# Y mapping: physical scanlines -> scanner row 1..14.
label('RY');z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);z('DECA',0x4a);d('STA',0x97,'RRY');z('RTS',0x39)
# D world X, RRY row. Map to a bit in a column-major 128x16 raster.
label('RPOINT');wrap()
for _ in range(4):z('LSRA',0x44);z('RORB',0x56)
d('SUBB',0xd0,'RROFF');i('ANDB',0xc4,127);d('STB',0xd7,'RRX');i('ANDB',0xc4,7);immw('LDX',0x8e,'BXBIT');idx('LDA B,X',0xa6,0x85);d('STA',0x97,'RRMASK');d('LDB',0xd6,'RRX');i('ANDB',0xc4,0x78);z('ASLB',0x58);d('ADDB',0xdb,'RRY');immw('LDX',0x8e,'RADBUF');z('ABX',0x3a);idx('LDA ,X',0xa6,0x84);d('ORA',0x9a,'RRMASK');idx('STA ,X',0xa7,0x84);z('RTS',0x39)
# D = world minus camera. B is screen x modulo 256. EDGE identifies clipped cells.
label('VISIBLE');d('CLR',0x0f,'EDGE');wrap();br('BEQ',0x27,'VISRIGHT');i('CMPA',0x81,7);br('BNE',0x26,'VISNO');i('CMPB',0xc1,248);br('BLO',0x25,'VISNO');i('LDA',0x86,1);d('STA',0x97,'EDGE');br('BRA',0x20,'VISYES');label('VISRIGHT');i('CMPB',0xc1,248);br('BLO',0x25,'VISYES');i('LDA',0x86,2);d('STA',0x97,'EDGE');label('VISYES');i('LDA',0x86,1);z('RTS',0x39);label('VISNO');z('CLRA',0x4f);z('RTS',0x39)
# Never draw the wrapped half of an edge sprite on the opposite screen edge.
label('CLIPUPLOAD');d('LDA',0x96,'EDGE');br('BEQ',0x27,'CLIPGO');emit('TFR X,D',0x1f,0x10);i('ANDB',0xc4,31);d('LDA',0x96,'EDGE');i('CMPA',0x81,1);br('BNE',0x26,'CLIPR');i('CMPB',0xc1,31);br('BEQ',0x27,'CLIPEND');br('BRA',0x20,'CLIPGO');label('CLIPR');i('CMPB',0xc1,0);br('BEQ',0x27,'CLIPEND');label('CLIPGO');ext('JMP',0x7e,'OVTILE');label('CLIPEND');z('RTS',0x39)
# compose hull + exhaust in 4-byte wide, 32-row temporary raster
label('RENDER');d('LDA',0x96,'XP');d('TST',0x0d,'FACE');br('BEQ',0x27,'ORIGOK');i('SUBA',0x80,9);label('ORIGOK');d('STA',0x97,'XORIG');i('ANDA',0x84,7);d('STA',0x97,'SHIFT');d('LDA',0x96,'YP');i('ANDA',0x84,15);d('STA',0x97,'VSHIFT')
# screen address row*32+col
d('LDA',0x96,'YP');i('ANDA',0x84,0xf0);i('LDB',0xc6,2);z('MUL',0x3d);immw('ADDD',0xc3,0xbe00);emit('TFR D,X',0x1f,0x01);d('LDB',0xd6,'XORIG');z('LSRB',0x54);z('LSRB',0x54);z('LSRB',0x54);z('ABX',0x3a);d('STX',0x9f,'NEW')
# Old ship is erased before the ground redraw and humanoid overlays.
d('TST',0x0d,'OLDVALID');br('BEQ',0x27,'NOOLD');d('LDX',0x9e,'OLD');d('CMPX',0x9c,'NEW');br('BEQ',0x27,'NOOLD');i('LDA',0x86,0x20);call('FILL8');label('NOOLD');call('TERRDRAW')
# clear buffer 128 bytes
call('CLEARBUF128')
# Y points at first visible raster line in buffer
immw('LDY',0x8e,'BUFFER');b[-3:]=bytes([0x10,0x8e,0,0]);fix[-1]=(fix[-1][0]+1,*fix[-1][1:]);d('LDB',0xd6,'VSHIFT');z('ASLB',0x58);z('ASLB',0x58);emit('LEAY B,Y',0x31,0xa5)
# Precomposed ship/exhaust: 2 directions x 2 thrust states x 4 frames x 8 shifts.
immw('LDX',0x8e,'SHIPFRAMES');d('TST',0x0d,'FACE');br('BEQ',0x27,'SHIPFACEOK');emit('LEAX 1536,X',0x30,0x89,6,0);label('SHIPFACEOK');d('LDA',0x96,'KEYS');i('BITA',0x85,16);br('BEQ',0x27,'SHIPTHRUSTOK');emit('LEAX 768,X',0x30,0x89,3,0);label('SHIPTHRUSTOK');d('LDA',0x96,'PHASE');i('ANDA',0x84,3);z('ASLA',0x48);z('ASLA',0x48);z('ASLA',0x48);d('ADDA',0x9b,'SHIFT');i('LDB',0xc6,24);z('MUL',0x3d);idx('LEAX D,X',0x30,0x8b)
for _ in range(12):idx('LDD ,X++',0xec,0x81);idx('STD ,Y++',0xed,0xa1)
# Add carried human directly below the hull; Y already points to row six.
d('TST',0x0d,'CARRY');br('BEQ',0x27,'NOCARRYART');d('LDB',0xd6,'SHIFT');i('ADDB',0xcb,6);d('TST',0x0d,'FACE');br('BEQ',0x27,'CARRYART');i('ADDB',0xcb,9);label('CARRYART');call('HUMARTDRAW');label('NOCARRYART')
# Select each glyph through its actual destination screen cell (SI barrier method).
immw('LDX',0x8e,'BUFFER');d('STX',0x9f,'BUFFPTR');d('LDX',0x9e,'NEW');d('STX',0x9f,'CELL');i('LDA',0x86,1);d('STA',0x97,'COLCNT')
label('UPLOAD');d('LDX',0x9e,'CELL');emit('LDY <BUFFPTR',0x10,0x9e,0);fix.append((len(b)-1,'BUFFPTR',1,False));call('UPLOADONE');d('LDX',0x9e,'BUFFPTR');idx('LEAX 1,X',0x30,1);d('LDA',0x96,'COLCNT');i('CMPA',0x81,4);br('BNE',0x26,'UPNEXT');emit('LEAX 60,X',0x30,0x88,60);label('UPNEXT');d('STX',0x9f,'BUFFPTR')
d('LDX',0x9e,'CELL');idx('LEAX 1,X',0x30,1);d('LDA',0x96,'COLCNT');i('CMPA',0x81,4);br('BNE',0x26,'CELLNEXT');emit('LEAX 28,X',0x30,0x88,28);label('CELLNEXT');d('STX',0x9f,'CELL');immw('CMPX',0x8c,0xc000);br('BHS',0x24,'UPDONE');d('INC',0x0c,'COLCNT');d('LDA',0x96,'COLCNT');i('CMPA',0x81,9);br('BNE',0x26,'UPLOAD');label('UPDONE');i('LDA',0x86,255);ext('STA',0xb7,0xe600)
d('LDX',0x9e,'NEW');d('STX',0x9f,'OLD');i('LDA',0x86,1);d('STA',0x97,'OLDVALID');immw('CMPX',0x8c,0xbfa0);br('BLO',0x25,'SHIPABOVE');d('STA',0x97,'LASTCAM');label('SHIPABOVE');z('RTS',0x39)
# Merge existing terrain into 16-row, four-byte-stride buffer column.
# Never mutate atlas glyphs. Caller assigns a unique dynamic glyph afterward.
label('UPLOADONE');emit('PSHS X,Y',0x34,0x30);idx('LDA ,X',0xa6,0x84);i('CMPA',0x81,14);br('BLO',0x25,'NOMERGE');i('CMPA',0x81,0x20);br('BEQ',0x27,'NOMERGE');z('CLRB',0x5f)
# Read existing glyph through the screen cell, exactly as SI GETROW does.
emit('LEAX $2400,X',0x30,0x89,0x24,0);label('MERGE');emit('TFR B,A',0x1f,0x98);z('COMA',0x43);ext('STA',0xb7,0xe600);idx('LDA ,X',0xa6,0x84);z('COMA',0x43);idx('ORA ,Y',0xaa,0xa4);idx('STA ,Y',0xa7,0xa4);idx('LEAY 4,Y',0x31,0x24);z('INCB',0x5c);i('CMPB',0xc1,16);br('BNE',0x26,'MERGE');label('NOMERGE');emit('PULS X,Y',0x35,0x30);d('LDB',0xd6,'COLCNT');idx('STB ,X',0xe7,0x84)
# Dedicated ship/laser glyphs 1..12: maintain an exact shadow, update only changed rows.
# Initialised on every START; no other renderer writes these glyphs.
label('UPROW');z('DECB',0x5a);z('CLRA',0x4f);
for _ in range(4):z('ASLB',0x58)
immw('LDU',0xce,'SHIPSHADOW');idx('LEAU D,U',0x33,0xcb);emit('LEAX $2400,X',0x30,0x89,0x24,0)
for row in range(16):
 off=row*4
 if off<=15:idx(f'LDA {off},Y',0xa6,0x20+off)
 else:emit(f'LDA {off},Y',0xa6,0xa8,off)
 idx(f'CMPA {row},U',0xa1,0x40+row);br('BEQ',0x27,'UPC'+str(row));idx(f'STA {row},U',0xa7,0x40+row);z('COMA',0x43);i('LDB',0xc6,255-row);ext('STB',0xf7,0xe600);idx('STA ,X',0xa7,0x84);label('UPC'+str(row))
emit('LEAX -$2400,X',0x30,0x89,0xdc,0);z('RTS',0x39)
# Initialise both physical glyphs and shadow to blank, before the game loop.
label('SHIPINIT');immw('LDX',0x8e,'SHIPSHADOW');immw('LDD',0xcc,0);label('SHZ');idx('STD ,X++',0xed,0x81);immw('CMPX',0x8c,'SHIPSHADOWEND');br('BNE',0x26,'SHZ');immw('LDX',0x8e,0xbe00);i('LDA',0x86,1);d('STA',0x97,'COLCNT');label('SHINITLOOP');d('LDA',0x96,'COLCNT');idx('STA ,X',0xa7,0x84);ldy('SHIPSHADOW');call('RAWUPLOAD');d('INC',0x0c,'COLCNT');d('LDA',0x96,'COLCNT');i('CMPA',0x81,14);br('BNE',0x26,'SHINITLOOP');i('LDA',0x86,32);idx('STA ,X',0xa7,0x84);z('RTS',0x39)
# Unrolled word stores avoid the byte-at-a-time clear loops.
# Use U as a downward block writer; preserve Y/U and the original X/D outputs.
label('CLEARBUF128');emit('PSHS Y,U',0x34,0x60);immw('LDU',0xce,'EBUFEND');emit('PSHS U',0x34,0x40);call('CLEARSET');call('CLEARBUFHALF');br('BRA',0x20,'CLEARLAST');label('CLEARBUF64');emit('PSHS Y,U',0x34,0x60);immw('LDU',0xce,'EBUF64');emit('PSHS U',0x34,0x40);call('CLEARSET');label('CLEARLAST');call('CLEARBUFHALF');emit('PULS X',0x35,0x10);emit('PULS Y,U',0x35,0x60);z('RTS',0x39)
label('CLEARSET');immw('LDX',0x8e,0);emit('LDY #$0000',0x10,0x8e,0,0);immw('LDD',0xcc,0);z('RTS',0x39)
label('CLEARBUFHALF')
for _ in range(10):emit('PSHU D,X,Y',0x36,0x36)
emit('PSHU D,X',0x36,0x16);z('RTS',0x39)
label('TNCLEAR');emit('PSHS Y',0x34,0x20);immw('LDU',0xce,'TGRID0');call('CLEARSET');call('CLEARBUFHALF');call('CLEARBUFHALF');emit('PULS Y',0x35,0x20);z('RTS',0x39)
label('FILL8');call('FILL4');immw('CMPX',0x8c,0xbfe0);br('BHS',0x24,'F8DONE');emit('PSHS X',0x34,0x10);emit('LEAX 32,X',0x30,0x88,32);call('FILL4');emit('PULS X',0x35,0x10);label('F8DONE');z('RTS',0x39)
label('FILL4');immw('CMPX',0x8c,0xbfc0);br('BLO',0x25,'FILLBLANK');emit('LDY #TSCREEN-$BFC0',0x10,0x8e,0,0);fix.append((len(b)-2,'TSCREENDIFF',2,False));emit('TFR X,D',0x1f,0x10);emit('LEAY D,Y',0x31,0xab);idx('LDD ,Y',0xec,0xa4);idx('STD ,X',0xed,0x84);idx('LDD 2,Y',0xec,0x22);idx('STD 2,X',0xed,2);z('RTS',0x39)
label('FILLBLANK');i('LDA',0x86,0x20);idx('STA ,X',0xa7,0x84)
for off in [1,2,3]:idx(f'STA {off},X',0xa7,off)
z('RTS',0x39)
# Erase last beam footprint (if one was visible), and force terrain refresh if necessary.
label('LASERASE');d('LDX',0x9e,'LASOLD');br('BEQ',0x27,'LEDONE');i('LDA',0x86,0x20);call('FILL4');immw('CMPX',0x8c,0xbfc0);br('BLO',0x25,'LEBLANK5');idx('LDA 4,Y',0xa6,0x24);br('BRA',0x20,'LEPUT5');label('LEBLANK5');i('LDA',0x86,0x20);label('LEPUT5');idx('STA 4,X',0xa7,4);immw('CMPX',0x8c,0xbfc0);br('BLO',0x25,'LECLR');i('LDA',0x86,255);d('STA',0x97,'LASTCAM');label('LECLR');d('CLR',0x0f,'LASOLD');emit('CLR <LASOLD+1',0x0f,0);fix.append((len(b)-1,'LASOLDLO',1,False));label('LEDONE');z('RTS',0x39)
# Single 40-pixel beam; travel remains 32 pixels per update.
# Saturate the last step to the edge, then refire immediately if held.
label('LASER');d('TST',0x0d,'LASACTIVE');br('BEQ',0x27,'LASNEW');d('LDA',0x96,'LASCOL');d('TST',0x0d,'LASDIR');br('BEQ',0x27,'LASLEFT');i('CMPA',0x81,27);br('BHS',0x24,'LASREPEAT');i('ADDA',0x8b,4);i('CMPA',0x81,27);br('BLS',0x23,'LASBOUND');i('LDA',0x86,27);br('BRA',0x20,'LASBOUND');label('LASLEFT');z('TSTA',0x4d);br('BEQ',0x27,'LASREPEAT');i('SUBA',0x80,4);br('BHS',0x24,'LASBOUND');z('CLRA',0x4f);label('LASBOUND');d('STA',0x97,'LASCOL');br('BRA',0x20,'LASDRAW');label('LASREPEAT');d('CLR',0x0f,'LASACTIVE');br('BRA',0x20,'LASNEW');label('LASEND');d('CLR',0x0f,'LASACTIVE');z('RTS',0x39)
label('LASNEW');d('LDA',0x96,'KEYS');i('BITA',0x85,32);br('BEQ',0x27,'LASEND');d('LDA',0x96,'FACE');d('STA',0x97,'LASDIR');d('LDA',0x96,'XP');d('TST',0x0d,'LASDIR');br('BEQ',0x27,'LNEWL');i('ADDA',0x8b,14);label('LNEWL');z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);d('TST',0x0d,'LASDIR');br('BEQ',0x27,'LSUB');z('INCA',0x4c);br('BRA',0x20,'LSET');label('LSUB');i('SUBA',0x80,5);label('LSET');d('STA',0x97,'LASCOL');d('LDA',0x96,'YP');i('ADDA',0x8b,4);d('STA',0x97,'LASY');i('LDA',0x86,1);d('STA',0x97,'LASACTIVE')
label('LASDRAW');call('ALLHIT');call('HUMANHIT');d('TST',0x0d,'LASACTIVE');br('BNE',0x26,'LASGO');z('RTS',0x39);label('LASGO');d('LDA',0x96,'LASY');i('ANDA',0x84,0xf0);z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);i('LDB',0xc6,32);z('MUL',0x3d);immw('ADDD',0xc3,0xbe00);emit('TFR D,X',0x1f,0x01);d('LDB',0xd6,'LASCOL');z('ABX',0x3a);d('STX',0x9f,'LASOLD');d('STX',0x9f,'CELL')
# Use ship buffer for four beam cells, then separately upload the fifth.
call('CLEARBUF64');immw('LDX',0x8e,'BUFFER');d('LDB',0xd6,'LASY');i('ANDB',0xc4,15);z('ASLB',0x58);z('ASLB',0x58);z('ABX',0x3a);d('TST',0x0d,'LASDIR');br('BEQ',0x27,'LASARTL');immw('LDD',0xcc,0x8892);idx('STD ,X',0xed,0x84);immw('LDD',0xcc,0xaadb);idx('STD 2,X',0xed,2);br('BRA',0x20,'LASARTDONE');label('LASARTL');immw('LDD',0xcc,0xffdb);idx('STD ,X',0xed,0x84);immw('LDD',0xcc,0x5549);idx('STD 2,X',0xed,2);label('LASARTDONE');immw('LDX',0x8e,'BUFFER');d('STX',0x9f,'BUFFPTR');i('LDA',0x86,9);d('STA',0x97,'COLCNT')
label('LUPLOAD');d('LDX',0x9e,'CELL');idx('LDA ,X',0xa6,0x84);i('CMPA',0x81,9);br('BLO',0x25,'LSKIP');emit('LDY <BUFFPTR',0x10,0x9e,0);fix.append((len(b)-1,'BUFFPTR',1,False));call('UPLOADONE');label('LSKIP');d('LDX',0x9e,'CELL');idx('LEAX 1,X',0x30,1);d('STX',0x9f,'CELL');d('LDX',0x9e,'BUFFPTR');idx('LEAX 1,X',0x30,1);d('STX',0x9f,'BUFFPTR');d('INC',0x0c,'COLCNT');d('LDA',0x96,'COLCNT');i('CMPA',0x81,13);br('BNE',0x26,'LUPLOAD');d('LDX',0x9e,'CELL');idx('LDA ,X',0xa6,0x84);i('CMPA',0x81,9);br('BLO',0x25,'LFINISH');call('CLEARBUF64');immw('LDX',0x8e,'BUFFER');d('LDB',0xd6,'LASY');i('ANDB',0xc4,15);z('ASLB',0x58);z('ASLB',0x58);z('ABX',0x3a);i('LDA',0x86,0xff);d('TST',0x0d,'LASDIR');br('BNE',0x26,'LTAIL');i('LDA',0x86,0x11);label('LTAIL');idx('STA ,X',0xa7,0x84);ldy('BUFFER');d('LDX',0x9e,'CELL');call('UPLOADONE');label('LFINISH');i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
# Human 1 stands above the flat contour; human 2 is below the slope.
# Same horizontal pickup tolerance as V0.05, with independent vertical thresholds.
humans=[(112,242),(1200,248),(560,242),(1760,248),(320,242),(760,248),(960,242),(1400,248),(1570,242),(1940,248)]
# A ground pickup is armed for release only after climbing clear of the ground.
label('PICKUP');d('TST',0x0d,'CARRY');br('BEQ',0x27,'PNOCARRY');call('ALLCATCH');call('RETURNH');d('TST',0x0d,'CARRY');br('BNE',0x26,'PMULTIEND');call('EXDELIVER');label('PMULTIEND');z('RTS',0x39);label('PNOCARRY');call('ALLCATCH');d('TST',0x0d,'CARRY');br('BEQ',0x27,'PGROUND');z('RTS',0x39)
label('PGROUND');call('SAFECHK');d('TST',0x0d,'SAFEID');br('BEQ',0x27,'PGSAFE');z('RTS',0x39);label('PGSAFE');d('LDA',0x96,'YP');i('CMPA',0x81,236);br('BHS',0x24,'PGNEAR');z('RTS',0x39);label('PGNEAR')
i('LDA',0x86,1);d('STA',0x97,'HIDX');label('PLOOP');d('LDA',0x96,'HIDX');call('GROUNDY');emit('TFR B,A',0x1f,0x98);i('SUBA',0x80,6);d('CMPA',0x91,'YP');br('BHI',0x22,'PNEXT');d('LDA',0x96,'HIDX');call('HGETX');st('HPOS');distance('HPOS');br('BHI',0x22,'PNEXT');d('LDA',0x96,'HIDX');call('HAVAILABLE');br('BEQ',0x27,'PNEXT');d('CMPA',0x91,'SAFEID');br('BEQ',0x27,'PNEXT');d('STA',0x97,'CARRY');d('CLR',0x0f,'ARMED');d('CLR',0x0f,'RESCUECARRY');z('RTS',0x39);label('PNEXT');d('INC',0x0c,'HIDX');d('LDA',0x96,'HIDX');i('CMPA',0x81,11);br('BLO',0x25,'PLOOP');z('RTS',0x39)
label('HUMANS');i('LDA',0x86,1);d('STA',0x97,'HIDX');label('HUMLOOP');d('LDA',0x96,'HIDX');d('STA',0x97,'HID');call('HGETX');st('HX');screenpos('HX');br('BEQ',0x27,'HUMNEXT');d('STB',0xd7,'HSX');d('LDA',0x96,'HIDX');call('HAVAILABLE');br('BEQ',0x27,'HUMNEXT');d('LDA',0x96,'HIDX');call('GROUNDY');emit('TFR B,A',0x1f,0x98);i('SUBA',0x80,240);z('ASLA',0x48);z('ASLA',0x48);d('STA',0x97,'HYOFF');i('LDA',0x86,13);d('STA',0x97,'HCODE');call('HUMONE');label('HUMNEXT');d('INC',0x0c,'HIDX');d('LDA',0x96,'HIDX');i('CMPA',0x81,11);br('BLO',0x25,'HUMLOOP');z('RTS',0x39)
label('HUMONE');call('CLEARBUF64')
# Human starts in the last character row, at its own vertical offset.
immw('LDY',0x8e,'BUFFER');b[-3:]=bytes([0x10,0x8e,0,0]);fix[-1]=(fix[-1][0]+1,*fix[-1][1:]);d('LDB',0xd6,'HYOFF');emit('LEAY B,Y',0x31,0xa5);d('LDB',0xd6,'HSX');i('ANDB',0xc4,7);call('HUMARTDRAW');immw('LDX',0x8e,0xbfe0);d('LDB',0xd6,'HSX');z('LSRB',0x54);z('LSRB',0x54);z('LSRB',0x54);z('ABX',0x3a);d('STX',0x9f,'CELL');immw('LDY',0x8e,'BUFFER');b[-3:]=bytes([0x10,0x8e,0,0]);fix[-1]=(fix[-1][0]+1,*fix[-1][1:]);d('LDA',0x96,'HCODE');d('STA',0x97,'COLCNT');uploadclip();d('LDX',0x9e,'CELL');idx('LEAX 1,X',0x30,1);immw('CMPX',0x8c,0xc000);br('BNE',0x26,'HWRAP');immw('LDX',0x8e,0xbfe0);label('HWRAP');immw('LDY',0x8e,'BUFFER');b[-3:]=bytes([0x10,0x8e,0,0]);fix[-1]=(fix[-1][0]+1,*fix[-1][1:]);idx('LEAY 1,Y',0x31,0x21);d('INC',0x0c,'COLCNT');uploadclip();label('HUMDONE');z('RTS',0x39)
# Y = buffer row, B = bit offset 0..22. Draw eight 3-pixel rows from supplied pixel grid.
label('HUMARTDRAW');immw('LDX',0x8e,'HUMART');emit('TFR B,A',0x1f,0x98);i('ANDB',0xc4,7);z('LSRA',0x44);z('LSRA',0x44);z('LSRA',0x44);idx('LEAY A,Y',0x31,0xa6);i('LDA',0x86,16);z('MUL',0x3d);idx('LEAX D,X',0x30,0x8b)
for r in range(8):
 idx('LDD ,X++',0xec,0x81)
 if r*4<=15:idx(f'STD {r*4},Y',0xed,0x20+r*4)
 else:emit(f'STD {r*4},Y',0xed,0xa8,r*4)
emit('LEAY 32,Y',0x31,0xa8,32)
z('RTS',0x39)
human_art=[0xc0,0x40,0x60,0xe0,0xe0,0xc0,0xc0,0xc0]
data('HUMART',b''.join(((v<<8)>>shift).to_bytes(2,'big') for shift in range(8) for v in human_art))
# Human availability: A=id -> A=id if standing, 0 otherwise. Flags follow A.
label('HAVAILABLE');d('STA',0x97,'HTMP');i('CMPA',0x81,1);br('BLO',0x25,'HAVNO');i('CMPA',0x81,10);br('BHI',0x22,'HAVNO');d('CMPA',0x91,'CARRY');br('BEQ',0x27,'HAVNO');immw('LDX',0x8e,'EXTRACARRY');idx('LDB A,X',0xe6,0x86);br('BNE',0x26,'HAVNO');z('DECA',0x4a);immw('LDX',0x8e,'H1LOST');idx('LEAX A,X',0x30,0x86);idx('LDB ,X',0xe6,0x84);br('BNE',0x26,'HAVNO');d('LDA',0x96,'HTMP');
immw('LDX',0x8e,'HMAP');idx('LDB A,X',0xe6,0x86);br('BNE',0x26,'HAVNO');i('CMPA',0x81,0);z('RTS',0x39);label('HAVNO');z('CLRA',0x4f);z('RTS',0x39)
label('TARGETFREE');i('CMPA',0x81,1);br('BLO',0x25,'TFNO');i('CMPA',0x81,10);br('BHI',0x22,'TFNO');immw('LDX',0x8e,'TMAP');idx('LDB A,X',0xe6,0x86);br('BNE',0x26,'TFNO');ext('JMP',0x7e,'HAVAILABLE');label('TFNO');z('CLRA',0x4f);z('RTS',0x39)
label('BUILDHMAP');immw('LDX',0x8e,'HMAP');immw('LDD',0xcc,0)
for _ in range(11):idx('STD ,X++',0xed,0x81)
immw('LDX',0x8e,'ECONTEXT0');i('LDB',0xc6,1);ldy('HMAP');immw('LDU',0xce,'TMAP');label('HMAPLOOP')
# Three contexts per iteration, preserving every write.
for _ in range(3):
 idx('LDA 5,X',0xa6,5);idx('STB A,Y',0xe7,0xa6);idx('LDA 11,X',0xa6,11);idx('STB A,Y',0xe7,0xa6);idx('LDA 4,X',0xa6,4);idx('STB A,U',0xe7,0xc6);emit('LEAX 16,X',0x30,0x88,16)
immw('CMPX',0x8c,'ECONTEXTEND');br('BNE',0x26,'HMAPLOOP');z('RTS',0x39)
# Contiguous human arrays. Preserve B and the pointer result; A is scratch.
label('HXPTR');z('DECA',0x4a);z('ASLA',0x48);immw('LDX',0x8e,'H1X');idx('LEAX A,X',0x30,0x86);z('RTS',0x39)
label('HLOSTPTR');z('DECA',0x4a);immw('LDX',0x8e,'H1LOST');idx('LEAX A,X',0x30,0x86);z('RTS',0x39)
label('HGETX');z('DECA',0x4a);z('ASLA',0x48);immw('LDX',0x8e,'H1X');idx('LEAX A,X',0x30,0x86);idx('LDD ,X',0xec,0x84);z('RTS',0x39)
label('HLOSE');call('HLOSTPTR');idx('LDA ,X',0xa6,0x84);br('BNE',0x26,'HLOEND');i('LDA',0x86,1);idx('STA ,X',0xa7,0x84);d('DEC',0x0a,'HUMLEFT');label('HLOEND');z('RTS',0x39)
# Arcade-inspired stages (Williams defb6.src LANDS0/LANDG/LANDF):
# cruise horizontally, align over a target, descend, lift, escape at ceiling.
# One alien, pixel-rate tuning for Pegasus; falling humans handled separately; mutant on successful abduction.
label('ESTEP');d('TST',0x0d,'EWAIT');br('BEQ',0x27,'EFLY');z('RTS',0x39)
label('EFLY');d('LDA',0x96,'EMUT');br('BEQ',0x27,'ELANDER');i('CMPA',0x81,2);br('BNE',0x26,'EMUTANT');ext('JMP',0x7e,'BOMBERSTEP');label('EMUTANT');i('CMPA',0x81,3);br('BNE',0x26,'ENOTPOD');ext('JMP',0x7e,'PODSTEP');label('ENOTPOD');ext('JMP',0x7e,'MSTEP');label('ELANDER');d('TST',0x0d,'EABDUCT');br('BEQ',0x27,'ESELECT');ext('JMP',0x7e,'ELIFT')
label('ESELECT');d('LDA',0x96,'ETARGET');br('BEQ',0x27,'ENEWT');call('HAVAILABLE');br('BNE',0x26,'ETSET')
label('ENEWT');d('CLR',0x0f,'ETARGET');d('LDA',0x96,'PHASE');br('BEQ',0x27,'ETSEARCH');d('ADDA',0x9b,'EINDEX');i('ANDA',0x84,7);br('BEQ',0x27,'ETSEARCH');ext('JMP',0x7e,'ENOTARGETMOVE');label('ETSEARCH');d('LDA',0x96,'EINDEX');z('INCA',0x4c);label('ETMOD');i('CMPA',0x81,11);br('BLO',0x25,'ETSTART');i('SUBA',0x80,10);br('BRA',0x20,'ETMOD');label('ETSTART');d('STA',0x97,'TARGTMP');i('LDA',0x86,10);d('STA',0x97,'HTRY');label('ETRY');d('LDA',0x96,'TARGTMP');call('TARGETFREE');br('BNE',0x26,'ETSET');d('LDA',0x96,'TARGTMP');z('INCA',0x4c);i('CMPA',0x81,11);br('BLO',0x25,'ETARGWRAP');i('LDA',0x86,1);label('ETARGWRAP');d('STA',0x97,'TARGTMP');d('DEC',0x0a,'HTRY');br('BNE',0x26,'ETRY');# Cruise in a fixed varied direction at 1 or 2 px/update; approach only within 24px.
label('ENOTARGETMOVE');ext('JMP',0x7e,'EPATROL')
label('ETSET');d('STA',0x97,'ETARGET');immw('LDX',0x8e,'TMAP');i('LDB',0xc6,1);idx('STB A,X',0xe7,0x86);call('GROUNDY');emit('TFR B,A',0x1f,0x98);i('SUBA',0x80,7);d('STA',0x97,'ETY');d('LDA',0x96,'ETARGET');call('HGETX');add(-3);wrap();st('ETX');minus('EX');wrap();st('MDX');add(24);wrap();cmp(49);br('BLO',0x25,'ENEARTARGET');ext('JMP',0x7e,'EPATROL')
# High-altitude arrivals cruise until they approach the patrol band.
label('ENEARTARGET');d('LDA',0x96,'EY');i('CMPA',0x81,170);br('BHS',0x24,'EALIGN');ext('JMP',0x7e,'EPATROL')
label('EALIGN');ld('MDX');cmp(0);br('BEQ',0x27,'EDESC');d('LDA',0x96,'PHASE');i('BITA',0x85,1);br('BNE',0x26,'EEND');ld('MDX');i('BITA',0x85,4);br('BNE',0x26,'EXLEFTSTEP');step('EX',1);br('BRA',0x20,'EEND');label('EXLEFTSTEP');step('EX',-1);br('BRA',0x20,'EEND')
label('EDESC');d('LDA',0x96,'EY');d('CMPA',0x91,'ETY');br('BEQ',0x27,'EGRAB');d('LDA',0x96,'PHASE');i('BITA',0x85,1);br('BNE',0x26,'EEND');d('LDA',0x96,'ETY')
label('EVSTEP');d('CMPA',0x91,'EY');br('BEQ',0x27,'EEND');br('BLO',0x25,'EVUP');d('INC',0x0c,'EY');z('RTS',0x39);label('EVUP');d('DEC',0x0a,'EY');label('EEND');z('RTS',0x39)
# Only patrol changes cruising direction; target alignment above overrides it locally.
label('EPATROL');d('LDB',0xd6,'EINDEX');z('ASLB',0x58);immw('LDX',0x8e,'PATROLVEL');idx('LDD B,X',0xec,0x85);plus('EX');wrap();st('EX')
# Terrain-following height: lookup by world x / 8, 50 pixels above mean contour.
ld('EX');z('LSRA',0x44);emit('RORB',0x56);z('LSRA',0x44);emit('RORB',0x56);z('LSRA',0x44);emit('RORB',0x56);immw('LDX',0x8e,'PATROLHEIGHT');idx('LDA D,X',0xa6,0x8b);ext('JMP',0x7e,'EVSTEP')
data('PATROLVEL',b''.join((v&65535).to_bytes(2,'big') for v in (1,-2,2,-1,1,-1,2,1,-2,1,-1,2,-2,1,-1,0,0,0,1,-2,2,-1,1)))
label('EGRAB');d('LDA',0x96,'ETARGET');d('STA',0x97,'EABDUCT');immw('LDX',0x8e,'HMAP');i('LDB',0xc6,1);idx('STB A,X',0xe7,0x86);z('RTS',0x39)
label('ELIFT');d('LDA',0x96,'PHASE');i('BITA',0x85,1);br('BNE',0x26,'ELEND');d('DEC',0x0a,'EY');d('LDA',0x96,'EY');i('CMPA',0x81,40);br('BHI',0x22,'ELEND');d('LDA',0x96,'EABDUCT');call('HLOSE');label('EESC');d('CLR',0x0f,'EABDUCT');d('CLR',0x0f,'ETARGET');i('LDA',0x86,1);d('STA',0x97,'EMUT');label('ELEND');z('RTS',0x39)
label('BOMBERSTEP');d('LDA',0x96,'WAVE');i('BITA',0x85,1);br('BEQ',0x27,'BOMBRIGHT');step('EX',-2);br('BRA',0x20,'BOMBDROP');label('BOMBRIGHT');step('EX',2);label('BOMBDROP');call('BOMBVERT');ext('JMP',0x7e,'MINEDROP')
# Mutant: horizontal pursuit via shortest wrapped displacement, vertical pursuit nearby.
# Three horizontal and two vertical pixels/update (tunable); far away holds altitude.
label('MSTEP');player(3);minus('EX');wrap();st('MDX')
cmp(0);br('BEQ',0x27,'MXDONE');i('BITA',0x85,4);br('BNE',0x26,'MXNEG');cmp(3);br('BLS',0x23,'MXAPPLY');immw('LDD',0xcc,3);br('BRA',0x20,'MXAPPLY');label('MXNEG');cmp(2045);br('BHS',0x24,'MXAPPLY');immw('LDD',0xcc,2045);label('MXAPPLY');plus('EX');wrap();st('EX')
label('MXDONE');call('ALIENEXTRA');call('RANDOM8');i('ANDA',0x84,7);br('BNE',0x26,'MYCHASE');call('RANDOM8');i('ANDA',0x84,15);i('SUBA',0x80,8);d('ADDA',0x9b,'EY');i('CMPA',0x81,32);br('BLO',0x25,'MYCHASE');i('CMPA',0x81,244);br('BHS',0x24,'MYCHASE');d('STA',0x97,'EY');label('MYCHASE');ld('MDX');add(64);wrap();cmp(129);br('BHS',0x24,'MYEND')
for k in range(2):
 d('LDA',0x96,'YP');d('CMPA',0x91,'EY');br('BEQ',0x27,'MYEND');br('BLO',0x25,'MYU'+str(k));d('INC',0x0c,'EY');br('BRA',0x20,'MYN'+str(k));label('MYU'+str(k));d('DEC',0x0a,'EY');label('MYN'+str(k))
label('MYEND');z('RTS',0x39)
# Next cell, wrapping within the same screen row. X only output; D clobbered.
label('ENEXT');idx('LEAX 1,X',0x30,1);emit('TFR X,D',0x1f,0x10);i('ANDB',0xc4,31);br('BNE',0x26,'ENEND');emit('LEAX -32,X',0x30,0x88,0xe0);label('ENEND');z('RTS',0x39)
# Erase old 2 x 2 footprint before the background and ship are redrawn.
label('EERASE');d('LDX',0x9e,'EOLD');br('BEQ',0x27,'EEREND');i('LDA',0x86,0x20);idx('STA ,X',0xa7,0x84);call('ENEXT');i('LDA',0x86,0x20);idx('STA ,X',0xa7,0x84);d('LDX',0x9e,'EOLD');immw('CMPX',0x8c,0xbfe0);br('BHS',0x24,'EERCLR');emit('LEAX 32,X',0x30,0x88,32);idx('STA ,X',0xa7,0x84);call('ENEXT');i('LDA',0x86,0x20);idx('STA ,X',0xa7,0x84);label('EERCLR');immw('LDX',0x8e,0);d('STX',0x9f,'EOLD');label('EEREND');z('RTS',0x39)
label('EDRAW');d('TST',0x0d,'EWAIT');br('BEQ',0x27,'EDVIS');z('RTS',0x39);label('EDVIS');screenpos('EX');d('STA',0x97,'VISIBLEEN');br('BNE',0x26,'EDONSCREEN');z('RTS',0x39);label('EDONSCREEN');d('STB',0xd7,'ESX');d('TST',0x0d,'EABDUCT');br('BNE',0x26,'EDCLEARFULL');d('LDA',0x96,'EY');i('ANDA',0x84,15);i('CMPA',0x81,10);br('BHS',0x24,'EDCLEARFULL');call('CLEARBUF64');br('BRA',0x20,'EDCLEARED');label('EDCLEARFULL');call('CLEARBUF128');label('EDCLEARED')
# Build a 2 x 2 raster in the existing 4-byte-stride buffer.
emit('LDY #BUFFER',0x10,0x8e,0,0);fix.append((len(b)-2,'BUFFER',2,False));d('LDB',0xd6,'EY');i('ANDB',0xc4,15);z('ASLB',0x58);z('ASLB',0x58);idx('LEAY B,Y',0x31,0xa5);d('LDB',0xd6,'ESX');i('ANDB',0xc4,7);immw('LDX',0x8e,'ARTPTRS');d('LDA',0x96,'EMUT');z('ASLA',0x48);idx('LDX A,X',0xae,0x86);label('EARTSEL');call('EARTDRAW');d('TST',0x0d,'EABDUCT');br('BEQ',0x27,'EARTDONE');d('LDB',0xd6,'ESX');i('ANDB',0xc4,7);i('ADDB',0xcb,3);call('HUMARTDRAW');label('EARTDONE');d('LDA',0x96,'EY');i('ANDA',0x84,0xf0);i('LDB',0xc6,2);z('MUL',0x3d);immw('ADDD',0xc3,0xbe00);emit('TFR D,X',0x1f,0x01);d('LDB',0xd6,'ESX');z('LSRB',0x54);z('LSRB',0x54);z('LSRB',0x54);z('ABX',0x3a);d('STX',0x9f,'EOLD');d('STX',0x9f,'EROW');i('LDA',0x86,17);d('STA',0x97,'COLCNT')
# Upload four unique glyphs; merge with any background (ship overlays later).
for r in range(2):
 if r:
  d('LDX',0x9e,'EOLD');immw('CMPX',0x8c,0xbfe0);br('BHS',0x24,'EDEND');emit('LEAX 32,X',0x30,0x88,32);d('STX',0x9f,'EROW')
  d('TST',0x0d,'EABDUCT');br('BNE',0x26,'EDLOWER');d('LDA',0x96,'EY');i('ANDA',0x84,15);i('CMPA',0x81,10);br('BHS',0x24,'EDLOWER');i('LDA',0x86,21);d('STA',0x97,'COLCNT');br('BRA',0x20,'EDEND');label('EDLOWER')
 for col in range(2):
  d('LDX',0x9e,'EROW')
  if col:call('ENEXT')
  emit('LDY #BUFFER'+(f'+{r*64+col}' if r*64+col else ''),0x10,0x8e,0,0);fix.append((len(b)-2,'EBUF'+str(r*64+col),2,False));uploadclip();d('INC',0x0c,'COLCNT')
label('EDEND');i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
# Hit test: beam is 32 pixels wide, lander 8x8. Modular x handles wrap.
# A successful hit stops the bolt; the current lander image clears next frame.
label('EHIT');d('TST',0x0d,'EWAIT');br('BNE',0x26,'EHEND');d('LDA',0x96,'LASY');d('SUBA',0x90,'EY');i('CMPA',0x81,7);br('BHS',0x24,'EHEND');label('EHITYOK');d('LDA',0x96,'LASCOL');i('LDB',0xc6,8);z('MUL',0x3d);plus('CAM');st('HPOS');ld('EX');minus('HPOS');add(8);wrap();cmp(48);br('BHS',0x24,'EHEND');call('ENEMYKILL');d('CLR',0x0f,'LASACTIVE');label('EHEND');z('RTS',0x39);label('ENEMYKILL');immw('LDX',0x8e,'ENEMYPOINTS');d('LDB',0xd6,'EMUT');idx('LDA B,X',0xa6,0x85);call('ADDSCORE');call('BXSTART');call('FSTART');d('LDA',0x96,'EMUT');i('CMPA',0x81,3);br('BNE',0x26,'EKNOTPOD');call('PODSPLIT');label('EKNOTPOD');d('CLR',0x0f,'EABDUCT');i('LDA',0x86,255);d('STA',0x97,'EWAIT');d('CLR',0x0f,'ETARGET');z('RTS',0x39)
# Exact user grid: 9x7 pixels. Shift the 16-bit row; max shift 7 fits 2 cells.
label('EARTDRAW');i('LDA',0x86,14);z('MUL',0x3d);idx('LEAX D,X',0x30,0x8b)
for r in range(7):
 idx('LDD ,X++',0xec,0x81)
 if r*4<=15:idx(f'STD {r*4},Y',0xed,0x20+r*4)
 else:emit(f'STD {r*4},Y',0xed,0xa8,r*4)
emit('LEAY 28,Y',0x31,0xa8,28)
z('RTS',0x39)
# Explosion: expand original 2x2 bitmap blocks, not random particles.
# Age 1..15 spaces the blocks 2..27 pixels apart, with individual pixels unchanged.
# World X wraps, Y clips, unique overlay codes are restored before next frame.
def ldy(v):
 immw('LDY',0x8e,v);b[-3:]=bytes([0x10,0x8e,0,0]);fix[-1]=(fix[-1][0]+1,*fix[-1][1:])
# Falling/rescue state: one airborne human at a time (fall <=120 updates, respawn 64; new abduction takes longer).
label('FSTART');d('LDA',0x96,'EABDUCT');br('BEQ',0x27,'FSEND');d('STA',0x97,'FALLID');ld('EX');add(3);wrap();st('FX');d('LDA',0x96,'EY');i('ADDA',0x8b,7);d('STA',0x97,'FY');d('STA',0x97,'DROPY');label('FSEND');z('RTS',0x39)
# A = id; B returns ground y (same two original depths).
label('GROUNDY');i('LDB',0xc6,242);i('BITA',0x85,1);br('BNE',0x26,'GYEND');i('LDB',0xc6,248);label('GYEND');z('RTS',0x39)
# B=world x, A=id: record new ground location.
label('HPLACE');call('HXPTR');ld('HPOS');idx('STD ,X',0xed,0x84);z('RTS',0x39)
label('FSTEP');d('LDA',0x96,'FALLID');br('BEQ',0x27,'FSTEND');call('GROUNDY');d('LDA',0x96,'FY');i('ADDA',0x8b,2);br('BCS',0x25,'FLAND');emit('PSHS B',0x34,4);idx('CMPA ,S+',0xa1,0xe0);br('BHS',0x24,'FLAND');d('STA',0x97,'FY');z('RTS',0x39)
# Low drops survive, high drops are fatal; threshold provisional.
label('FLAND');d('LDA',0x96,'DROPY');i('CMPA',0x81,220);br('BLO',0x25,'FDEAD');ld('FX');st('HPOS');d('LDA',0x96,'FALLID');call('HPLACE');d('INC',0x0c,'RESCUES');i('LDA',0x86,25);call('ADDSCORE');call('BONUSFALL');br('BRA',0x20,'FLCLR');label('FDEAD');d('LDA',0x96,'FALLID');call('GROUNDY');d('STB',0xd7,'HBY');ld('FX');st('HBX');call('HUMBURSTON');d('LDA',0x96,'FALLID');call('HLOSE');label('FLCLR');d('CLR',0x0f,'FALLID');label('FSTEND');z('RTS',0x39)
# Catch when the person's top is within 8 scanlines of the ship underside and 8 px horizontally.
label('FCATCH');d('LDA',0x96,'YP');i('ADDA',0x8b,6);d('SUBA',0x90,'FY');i('ADDA',0x8b,8);i('CMPA',0x81,16);br('BHI',0x22,'FCEND');distance('FX');br('BHI',0x22,'FCEND');d('LDA',0x96,'FALLID');d('TST',0x0d,'CARRY');br('BEQ',0x27,'FPRIMARY');immw('LDX',0x8e,'EXTRACARRY');i('LDB',0xc6,1);idx('STB A,X',0xe7,0x86);d('INC',0x0c,'EXCOUNT');br('BRA',0x20,'FCAWARD');label('FPRIMARY');d('STA',0x97,'CARRY');i('LDA',0x86,1);d('STA',0x97,'ARMED');d('STA',0x97,'RESCUECARRY');label('FCAWARD');d('CLR',0x0f,'FALLID');i('LDA',0x86,50);call('ADDSCORE');call('BONUSFALL');label('FCEND');z('RTS',0x39)
# Automatic safe delivery on descent. Must first climb clear if picked up from ground.
label('RETURNH');d('LDA',0x96,'CARRY');call('GROUNDY');emit('TFR B,A',0x1f,0x98);i('SUBA',0x80,6);d('CMPA',0x91,'YP');br('BHI',0x22,'RCLIMB');d('TST',0x0d,'ARMED');br('BEQ',0x27,'REND');d('LDA',0x96,'KEYS');i('BITA',0x85,8);br('BEQ',0x27,'REND');player(6);st('HPOS');d('LDA',0x96,'CARRY');d('STA',0x97,'SAFEID');call('HPLACE');d('CLR',0x0f,'CARRY');d('CLR',0x0f,'ARMED');d('INC',0x0c,'RESCUES');d('TST',0x0d,'RESCUECARRY');br('BEQ',0x27,'REND');d('CLR',0x0f,'RESCUECARRY');i('LDA',0x86,50);call('ADDSCORE');call('BONUSLAND');z('RTS',0x39)
label('RCLIMB');i('SUBA',0x80,12);d('CMPA',0x91,'YP');br('BLO',0x25,'REND');i('LDA',0x86,1);d('STA',0x97,'ARMED');label('REND');z('RTS',0x39)
# Prevent immediate repickup until player leaves the delivered person.
label('SAFECHK');d('LDA',0x96,'SAFEID');br('BEQ',0x27,'SAEND');d('LDA',0x96,'YP');i('CMPA',0x81,224);br('BLO',0x25,'SACLR');d('LDA',0x96,'SAFEID');call('HGETX');st('HPOS');distance('HPOS');br('BLS',0x23,'SAEND');label('SACLR');d('CLR',0x0f,'SAFEID');label('SAEND');z('RTS',0x39)
# Clear the previous two-by-two footprint before ground/other sprites are reconstructed.
label('FERASE');d('LDX',0x9e,'FOLD');br('BEQ',0x27,'FEEND');i('LDA',0x86,32);idx('STA ,X',0xa7,0x84);call('ENEXT');i('LDA',0x86,32);idx('STA ,X',0xa7,0x84);d('LDX',0x9e,'FOLD');immw('CMPX',0x8c,0xbfe0);br('BHS',0x24,'FECLR');emit('LEAX 32,X',0x30,0x88,32);i('LDA',0x86,32);idx('STA ,X',0xa7,0x84);call('ENEXT');i('LDA',0x86,32);idx('STA ,X',0xa7,0x84);label('FECLR');immw('LDX',0x8e,0);d('STX',0x9f,'FOLD');label('FEEND');z('RTS',0x39)
label('FDRAW');d('TST',0x0d,'FALLID');br('BNE',0x26,'FDGO');z('RTS',0x39);label('FDGO');screenpos('FX');br('BNE',0x26,'FDONSCREEN');z('RTS',0x39);label('FDONSCREEN');d('STB',0xd7,'HSX');d('LDA',0x96,'FY');i('ANDA',0x84,15);i('CMPA',0x81,9);br('BHS',0x24,'FDCLEARFULL');call('CLEARBUF64');br('BRA',0x20,'FDCLEARED');label('FDCLEARFULL');call('CLEARBUF128');label('FDCLEARED');ldy('BUFFER');d('LDB',0xd6,'FY');i('ANDB',0xc4,15);z('ASLB',0x58);z('ASLB',0x58);idx('LEAY B,Y',0x31,0xa5);d('LDB',0xd6,'HSX');i('ANDB',0xc4,7);call('HUMARTDRAW');d('LDA',0x96,'FY');i('ANDA',0x84,0xf0);i('LDB',0xc6,2);z('MUL',0x3d);immw('ADDD',0xc3,0xbe00);emit('TFR D,X',0x1f,0x01);d('LDB',0xd6,'HSX');z('LSRB',0x54);z('LSRB',0x54);z('LSRB',0x54);z('ABX',0x3a);d('STX',0x9f,'FOLD');d('STX',0x9f,'EROW');d('LDA',0x96,'FALLID');z('ASLA',0x48);i('ADDA',0x8b,11);d('STA',0x97,'COLCNT')
for r in range(2):
 if r:
  d('LDX',0x9e,'FOLD');immw('CMPX',0x8c,0xbfe0);br('BHS',0x24,'FDEND');emit('LEAX 32,X',0x30,0x88,32);d('STX',0x9f,'EROW');i('LDA',0x86,30);d('STA',0x97,'COLCNT')
  d('LDA',0x96,'FY');i('ANDA',0x84,15);i('CMPA',0x81,9);br('BHS',0x24,'FDLOWER');i('LDA',0x86,32);d('STA',0x97,'COLCNT');br('BRA',0x20,'FDEND');label('FDLOWER')
 for col in range(2):
  d('LDX',0x9e,'EROW')
  if col:call('ENEXT')
  ldy('EBUF'+str(r*64+col));uploadclip();d('INC',0x0c,'COLCNT')
label('FDEND');i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
label('BXSTART');ld('EX');add(4);wrap();st('BXWORLD');d('LDA',0x96,'EY');i('ADDA',0x8b,2);d('STA',0x97,'BYCENTER');i('LDA',0x86,1);d('STA',0x97,'BAGE');z('RTS',0x39)
label('BXADV');d('TST',0x0d,'BAGE');br('BEQ',0x27,'BXADVEND');d('INC',0x0c,'BAGE');d('LDA',0x96,'BAGE');i('CMPA',0x81,16);br('BLO',0x25,'BXADVEND');d('CLR',0x0f,'BAGE');label('BXADVEND');z('RTS',0x39)
label('BXERASE');d('TST',0x0d,'BXCOUNT');br('BEQ',0x27,'BXEREND');emit('PSHS B',0x34,4);d('LDB',0xd6,'BXCOUNT');ldy('BXRECORD');label('BXERLOOP');idx('LDX ,Y',0xae,0xa4);idx('LDA 2,Y',0xa6,0x22);idx('STA ,X',0xa7,0x84);idx('LEAY 3,Y',0x31,0x23);z('DECB',0x5a);br('BNE',0x26,'BXERLOOP');d('CLR',0x0f,'BXCOUNT');emit('PULS B',0x35,4);label('BXEREND');d('TST',0x0d,'LOANCOUNT');br('BEQ',0x27,'BXERDONE');call('LOANRELEASE');label('BXERDONE');z('RTS',0x39)
label('BXDRAW');d('LDA',0x96,'BAGE');br('BNE',0x26,'BXACTIVE');z('RTS',0x39);label('BXACTIVE');i('CMPA',0x81,1);br('BNE',0x26,'BXSPREAD');z('RTS',0x39);label('BXSPREAD');emit('PSHS A',0x34,2);ld('BXWORLD');minus('CAM');st('HITPOS');emit('PULS A',0x35,2);z('DECA',0x4a);i('LDB',0xc6,58);z('MUL',0x3d);immw('LDX',0x8e,'BXFRAMES');emit('LEAX D,X',0x30,0x8b);d('STX',0x9f,'BXPTR');i('LDA',0x86,29);d('STA',0x97,'BXLEFT');label('BXLOOP');d('LDX',0x9e,'BXPTR');idx('LDB ,X+',0xe6,0x80);z('SEX',0x1d);plus('HITPOS');wrap();d('STB',0xd7,'BXX');emit('TFR A,B',0x1f,0x89);idx('LDA ,X+',0xa6,0x80);d('STX',0x9f,'BXPTR');i('CMPB',0xc1,0);br('BNE',0x26,'BXNEXT');i('BITA',0x85,128);br('BNE',0x26,'BXYNEG');d('ADDA',0x9b,'BYCENTER');br('BHS',0x24,'BXYOK');br('BRA',0x20,'BXNEXT');label('BXYNEG');d('ADDA',0x9b,'BYCENTER');br('BHS',0x24,'BXNEXT');label('BXYOK');i('CMPA',0x81,32);br('BLO',0x25,'BXNEXT');d('STA',0x97,'BYY');call('BXPIXOK');label('BXNEXT');d('DEC',0x0a,'BXLEFT');br('BNE',0x26,'BXLOOP');i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
# Find destination cell and copy its original glyph into a private slot once.
label('BXPIX');d('LDA',0x96,'BYY');i('CMPA',0x81,32);br('BHS',0x24,'BXPIXOK');z('RTS',0x39);label('BXPIXOK');d('LDA',0x96,'BXX');i('ANDA',0x84,7);immw('LDX',0x8e,'BXINVBIT');idx('LDA A,X',0xa6,0x86);d('STA',0x97,'BXMASK');d('LDB',0xd6,'BYY');i('ANDB',0xc4,0xf0);z('CLRA',0x4f);z('ASLB',0x58);z('ROLA',0x49);i('ADDA',0x8b,0xbe);emit('TFR D,X',0x1f,0x01);d('LDB',0xd6,'BXX');z('LSRB',0x54);z('LSRB',0x54);z('LSRB',0x54);z('ABX',0x3a);call('OVALLOC');br('BNE',0x26,'BXSET');z('RTS',0x39);label('BXSET');d('LDX',0x9e,'BXCELL');d('LDA',0x96,'BYY');i('ANDA',0x84,15);z('COMA',0x43);ext('STA',0xb7,0xe600);emit('LDA $2400,X',0xa6,0x89,0x24,0);d('ANDA',0x94,'BXMASK');emit('STA $2400,X',0xa7,0x89,0x24,0);z('RTS',0x39)
label('BXCOPY');idx('LDA ,X',0xa6,0x84);i('CMPA',0x81,0x20);br('BEQ',0x27,'BXBLANK');ext('JMP',0x7e,'BXNONBLANK');label('BXBLANK');d('LDA',0x96,'BXCODE');idx('STA ,X',0xa7,0x84);i('LDA',0x86,0xff);emit('LEAX $2400,X',0x30,0x89,0x24,0);
for r in range(16):
 i('LDB',0xc6,255-r);ext('STB',0xf7,0xe600);idx('STA ,X',0xa7,0x84)
emit('LEAX -$2400,X',0x30,0x89,0xdc,0);z('RTS',0x39);label('BXNONBLANK');ldy('BXRAW');emit('LEAX $2400,X',0x30,0x89,0x24,0)
for r in range(16):
 i('LDB',0xc6,255-r);ext('STB',0xf7,0xe600);idx('LDA ,X',0xa6,0x84);idx('STA ,Y+',0xa7,0xa0)
emit('LEAX -$2400,X',0x30,0x89,0xdc,0);d('LDA',0x96,'BXCODE');idx('STA ,X',0xa7,0x84);ldy('BXRAW');emit('LEAX $2400,X',0x30,0x89,0x24,0)
for r in range(16):
 i('LDB',0xc6,255-r);ext('STB',0xf7,0xe600);idx('LDA ,Y+',0xa6,0xa0);idx('STA ,X',0xa7,0x84)
emit('LEAX -$2400,X',0x30,0x89,0xdc,0);z('RTS',0x39)
data('BXBIT',[128>>i for i in range(8)]);data('BXINVBIT',[255^(128>>i) for i in range(8)]);data('BXCODES',list(range(30,32))+list(range(118,127))+[0]*57);data('BXRAW',[0]*16);data('BXRECORD',[0]*204)

# Four independent enemy, burst and falling-human contexts. All use the same scratch fields.
fields=['EX','EX+1','EY','EWAIT','ETARGET','EABDUCT','EMUT','BAGE','BXWORLD','BXWORLD+1','BYCENTER','FALLID','FX','FX+1','FY','DROPY']
for field in fields:
 if '+' in field: labels[field]=labels[field.split('+')[0]]+1
initial=[]
for k,(wx,yy) in enumerate([(40,48),(1140,72),(500,96),(1700,120),(260,60),(700,80),(900,100),(1340,64),(1480,78),(1880,90),(180,105),(420,125),(820,64),(1080,110),(1620,94)]):
 initial += [wx>>8,wx&255,yy,(k//5)*96,0,0,0,0,0,0,0,0,0,0,0,0]
for wx,yy,wait in [(210,88,0),(800,128,96),(1500,160,160)]:initial += [wx>>8,wx&255,yy,wait,0,0,2,0,0,0,0,0,0,0,0,0]
for k in range(5):initial += [0,(k*73+40)&255,80+k*17,255,0,0,0,0,0,0,0,0,0,0,0,0]
for k in range(2):initial += [3+k*3,40,90+k*60,255,0,0,2,0,0,0,0,0,0,0,0,0]
for k in range(4):initial += [1+k*2,130,70+k*32,255,0,0,3,0,0,0,0,0,0,0,0,0]
for k in range(12):initial += [0,0,100,255,0,0,4,0,0,0,0,0,0,0,0,0]
initial += [0,0,100,255,0,0,5,0,0,0,0,0,0,0,0,0]
data('EINITIAL',initial)
for k in range(42):data('ECONTEXT'+str(k),[0]*16)
label('ECONTEXTEND')
label('ENEMYINIT');immw('LDX',0x8e,'EINITIAL');ldy('ECONTEXT0');label('MILOOP');idx('LDD ,X++',0xec,0x81);idx('STD ,Y++',0xed,0xa1);emit('CMPY #ECONTEXTEND',0x10,0x8c,0,0);fix.append((len(b)-2,'ECONTEXTEND',2,False));br('BNE',0x26,'MILOOP');immw('LDX',0x8e,'BOMBVY');immw('LDD',0xcc,0);
for _ in range(10):idx('STD ,X++',0xed,0x81)
call('WAVESETUP');d('TST',0x0d,'SPACEWORLD');br('BEQ',0x27,'EINITEND');ext('JMP',0x7e,'SPACEMUTATE');label('EINITEND');z('RTS',0x39);label('MULTIINIT');call('ENEMYINIT');label('HUMANINIT');call('EXRESET');d('CLR',0x0f,'HBT');
for k,(wx,hy) in enumerate(humans,1):immw('LDD',0xcc,wx);st('H'+str(k)+'X');d('CLR',0x0f,'H'+str(k)+'LOST')
z('RTS',0x39)
# Indexed pointer table and specialized context transfers. No movement scheduling changes.
label('ECTXPTR');d('LDB',0xd6,'EINDEX');z('ASLB',0x58);immw('LDX',0x8e,'ECTABLE');idx('LDX B,X',0xae,0x85);z('RTS',0x39)
label('ECTABLE')
for k in range(42):
 fix.append((len(b),'ECONTEXT'+str(k),2,False));emit('FDB ECONTEXT'+str(k),0,0)
# Select only fields needed by each pass; X is the context pointer for loads.
def transfer(name, offsets, save=False):
 label(name)
 if save:
  call('ECTXPTR');label(name+'FROMX')
 k=0
 while k<len(offsets):
  off=offsets[k];field=fields[off]
  if k+1<len(offsets) and offsets[k+1]==off+1 and labels[fields[off+1]]==labels[field]+1:
   if save:ld(field);idx(f'STD {off},X',0xed,off)
   else:idx(f'LDD {off},X',0xec,off);st(field)
   k+=2
  else:
   if save:d('LDA',0x96,field);idx(f'STA {off},X',0xa7,off)
   else:idx(f'LDA {off},X',0xa6,off);d('STA',0x97,field)
   k+=1
 z('RTS',0x39)
# Full transfers still available for callers, but normal passes use subsets.
transfer('ELOAD',list(range(16)));transfer('ESAVE',list(range(16)),True)
for name,offs,saved in [
 ('ALLFSTEP',range(11,16),[11,14]),('ALLCATCH',range(11,16),[11]),
 ('ALLSTEP',range(8),range(8)),('ALLHIT',[0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15],[3,4,5,7,8,9,10,11,12,13,14,15]),
 ('ALLDRAW',[0,1,2,3,5,6,11,12,13,14],[]),('ALLBURST',[7,8,9,10],[]),('ALLRADAR',[0,1,2,3,5,6,11,12,13,14],[])]:
 transfer(name+'LOADCTX',list(offs))
 if saved:transfer(name+'SAVECTX',list(saved),True)
for name,funcs,save,gate in [('ALLFSTEP',['FSTEP'],True,None),('ALLCATCH',['FCATCH'],True,'CARRY'),('ALLSTEP',['BXADV','ESTEP'],True,None),('ALLHIT',['EHITYOK'],True,None),('ALLDRAW',['FDRAW','EDRAW'],False,None),('ALLBURST',['BXDRAW'],False,None),('ALLRADAR',['RADOBJECT'],False,None)]:
 label(name)
 if name=='ALLHIT':
  d('TST',0x0d,'LASACTIVE');br('BNE',0x26,'ALLHITGO');z('RTS',0x39);label('ALLHITGO')
 if True:
  if save:d('CLR',0x0f,'EINDEX')
  immw('LDX',0x8e,'ECONTEXT0');label(name+'ITER')
  if name in ('ALLFSTEP','ALLCATCH','ALLBURST'):
   idx('LDA '+('7' if name=='ALLBURST' else '11')+',X',0xa6,7 if name=='ALLBURST' else 11);br('BEQ',0x27,name+'NEXT')
  elif name=='ALLSTEP':
   idx('LDA 3,X',0xa6,3);br('BEQ',0x27,name+'DO');i('CMPA',0x81,255);br('BEQ',0x27,name+'DORMANT');z('DECA',0x4a);idx('STA 3,X',0xa7,3);br('BRA',0x20,name+'NEXT');label(name+'DORMANT');idx('LDA 7,X',0xa6,7);br('BEQ',0x27,name+'NEXT');label(name+'DO')
  elif name in ('ALLHIT','ALLDRAW','ALLRADAR'):
   idx('LDA 3,X',0xa6,3);br('BEQ',0x27,name+'DO')
   if name=='ALLHIT':br('BRA',0x20,name+'NEXT')
   else:idx('LDA 11,X',0xa6,11);br('BEQ',0x27,name+'NEXT')
   label(name+'DO')
  label(name+'LOOP')
  if name=='ALLHIT':
   d('TST',0x0d,'LASACTIVE');br('BEQ',0x27,name+'NEXT');d('LDA',0x96,'LASY');idx('SUBA 2,X',0xa0,2);i('CMPA',0x81,7);br('BHS',0x24,name+'NEXT')
  if name=='ALLBURST':
   idx('LDD 8,X',0xec,8);minus('CAM');add(64);wrap();cmp(384);br('BHS',0x24,name+'NEXT')
  if name=='ALLDRAW':
   idx('LDA 11,X',0xa6,11);br('BNE',0x26,name+'LOAD');idx('LDD ,X',0xec,0x84);minus('CAM');add(8);wrap();cmp(264);br('BHS',0x24,name+'NEXT');label(name+'LOAD')
  emit('PSHS X',0x34,0x10);call(name+'PROCESS');emit('PULS X',0x35,0x10);label(name+'NEXT');emit('LEAX 16,X',0x30,0x88,16)
  if save:d('INC',0x0c,'EINDEX')
  immw('CMPX',0x8c,'ECONTEXTEND');br('BNE',0x26,name+'ITER')
  if not save:i('LDA',0x86,42);d('STA',0x97,'EINDEX')
 else:
  for enemy_id in range(42):
   i('LDA',0x86,enemy_id);d('STA',0x97,'EINDEX');immw('LDX',0x8e,'ECONTEXT'+str(enemy_id));call(name+'LOOP')
  i('LDA',0x86,42);d('STA',0x97,'EINDEX')
 z('RTS',0x39);label(name+'PROCESS')
 call(name+'LOADCTX')
 for fn in (funcs if save else funcs[:-1]):call(fn)
 if save:
  idx('LDX 2,S',0xae,0x62);ext('JMP',0x7e,name+'SAVECTXFROMX')
 else:ext('JMP',0x7e,funcs[-1])
 label(name+'SKIP');z('RTS',0x39)
label('CATCHONE');d('TST',0x0d,'FALLID');br('BEQ',0x27,'CATCHEND');call('FCATCH');label('CATCHEND');z('RTS',0x39)
label('HITONE');d('TST',0x0d,'LASACTIVE');br('BEQ',0x27,'HITEND');call('EHIT');label('HITEND');z('RTS',0x39)
label('RADOBJECT');d('TST',0x0d,'FALLID');br('BEQ',0x27,'RNFALL');d('LDA',0x96,'FY');call('RY');ld('FX');call('RPOINT');label('RNFALL')
d('TST',0x0d,'EWAIT');br('BNE',0x26,'RNENEMY');d('LDA',0x96,'EY');call('RY');ld('EX');add(4);wrap();call('RPOINT');d('TST',0x0d,'EABDUCT');br('BEQ',0x27,'RNEAB');d('INC',0x0c,'RRY');ld('EX');add(4);wrap();call('RPOINT');label('RNEAB');d('LDA',0x96,'EMUT');i('CMPA',0x81,1);br('BNE',0x26,'RNENEMY');ld('EX');add(20);wrap();call('RPOINT');label('RNENEMY')
z('RTS',0x39)
# Overlay allocator: dynamic slots 13..31 and 112..127, shared by all visible objects.
# Each slot records original screen code so erase restores the base exactly once.
label('OVALLOC');d('CLR',0x0f,'OVRAW');label('OVALLOC0');d('STX',0x9f,'BXCELL');idx('LDA ,X',0xa6,0x84);immw('LDU',0xce,'OVCLASS');idx('LDB A,U',0xe6,0xc6);br('BNE',0x26,'OVEXIST');label('OVNEW');d('LDB',0xd6,'BXCOUNT');i('CMPB',0xc1,11);br('BLO',0x25,'OVSPACE');i('CMPB',0xc1,68);br('BHS',0x24,'OVFAIL');emit('PSHS D,X',0x34,0x16);call('LOAN');emit('PULS D,X',0x35,0x16);br('BNE',0x26,'OVSPACE');label('OVFAIL');d('INC',0x0c,'OVMISS');z('CLRA',0x4f);z('RTS',0x39)
label('OVEXIST');d('CLR',0x0f,'OVRAW');immw('LDU',0xce,'OVVALID');z('CLRB',0x5f);idx('STB A,U',0xe7,0xc6);br('BRA',0x20,'OVYES')
label('OVSPACE');i('LDA',0x86,3);z('MUL',0x3d);ldy('BXRECORD');emit('LEAY D,Y',0x31,0xab);idx('STX ,Y',0xaf,0xa4);idx('LDA ,X',0xa6,0x84);idx('STA 2,Y',0xa7,0x22);d('LDB',0xd6,'BXCOUNT');ldy('BXCODES');idx('LDA B,Y',0xa6,0xa5);d('STA',0x97,'BXCODE');d('INC',0x0c,'BXCOUNT');d('TST',0x0d,'OVRAW');br('BNE',0x26,'OVYES');immw('LDU',0xce,'OVVALID');z('CLRB',0x5f);idx('STB A,U',0xe7,0xc6);call('BXCOPY');label('OVYES');i('LDA',0x86,1);z('RTS',0x39)
# Borrow unused terrain slots only after the permanent pool is exhausted.
# TSCREEN is the current underlying physical terrain map, including terrain
# covered by the ship/laser. None of its glyphs may be lent. TNEED is scratch
# after terrain commit; TERRPLAN always clears it before reuse on a cache miss.
label('LOAN');d('TST',0x0d,'LOANCOUNT');br('BNE',0x26,'LOANFIND');label('LOANCLR');call('TNCLEAR');immw('LDX',0x8e,'TSCREEN');immw('LDU',0xce,'TNEED');i('LDB',0xc6,1);label('LOANPIN')
for _ in range(4):idx('LDA ,X+',0xa6,0x80);idx('STB A,U',0xe7,0xc6)
immw('CMPX',0x8c,'TSCREENEND');br('BNE',0x26,'LOANPIN');i('LDA',0x86,0x21);d('STA',0x97,'LOANCURSOR')
label('LOANFIND');d('LDA',0x96,'LOANCURSOR');i('CMPA',0x81,0x5a);br('BHS',0x24,'LOANEMPTY');immw('LDX',0x8e,'TNEED');label('LOANSCAN');idx('LDB A,X',0xe6,0x86);br('BEQ',0x27,'LOANFOUND');z('INCA',0x4c);i('CMPA',0x81,0x5a);br('BLO',0x25,'LOANSCAN');label('LOANFAIL');d('STA',0x97,'LOANCURSOR');label('LOANEMPTY');z('CLRA',0x4f);z('RTS',0x39)
label('LOANFOUND');emit('TFR A,B',0x1f,0x89);z('INCA',0x4c);d('STA',0x97,'LOANCURSOR');immw('LDX',0x8e,'BXCODES');d('LDA',0x96,'BXCOUNT');idx('STB A,X',0xe7,0x86);immw('LDX',0x8e,'TRMAP');idx('LDA B,X',0xa6,0x85);br('BEQ',0x27,'LOANCLASS');emit('PSHS B',0x34,4);z('CLRB',0x5f);immw('LDX',0x8e,'TVMAP');idx('STB A,X',0xe7,0x86);emit('PULS B',0x35,4);immw('LDX',0x8e,'TRMAP');z('CLRA',0x4f);idx('STA B,X',0xa7,0x85);immw('LDX',0x8e,'OVVALID');idx('STA B,X',0xa7,0x85)
label('LOANCLASS');immw('LDX',0x8e,'OVCLASS');i('LDA',0x86,1);idx('STA B,X',0xa7,0x85);d('INC',0x0c,'LOANCOUNT');i('LDA',0x86,1);z('RTS',0x39)
# All overlay cells have been restored before returning the borrowed codes.
label('LOANRELEASE');immw('LDX',0x8e,'BXCODES');emit('LEAX 11,X',0x30,0x88,11);immw('LDU',0xce,'OVCLASS');z('CLRB',0x5f);label('LOANRELLOOP');idx('LDA ,X+',0xa6,0x80);idx('STB A,U',0xe7,0xc6);d('DEC',0x0a,'LOANCOUNT');br('BNE',0x26,'LOANRELLOOP');z('RTS',0x39)
# X=screen cell, Y=strided raster. Empty tiles consume no slots. Nonzero scanlines merge into the shared tile.
label('OVTILE');immw('CMPX',0x8c,0xbe40);br('BHS',0x24,'OVTILEOK');z('RTS',0x39);label('OVTILEOK');sty_dp('OVY')
# Test groups of four scanlines together. The accumulator is dead on either exit.
for row in range(0,16,4):
 for k in range(4):
  off=(row+k)*4; op=0xa6 if k==0 else 0xaa; name='LDA' if k==0 else 'ORA'
  if off<=15:idx(f'{name} {off},Y',op,0x20+off)
  else:emit(f'{name} {off},Y',op,0xa8,off)
 br('BNE',0x26,'OVHAVE')
z('RTS',0x39)
label('OVHAVE');i('LDA',0x86,1);d('STA',0x97,'OVRAW');call('OVALLOC0');br('BEQ',0x27,'OVRETURN');d('TST',0x0d,'OVRAW');br('BEQ',0x27,'OVWRITE');ext('JMP',0x7e,'OVFULL');label('OVRETURN');z('RTS',0x39);label('OVWRITE');d('LDX',0x9e,'BXCELL');ldy_dp('OVY');emit('LEAX $2400,X',0x30,0x89,0x24,0)
for row in range(16):
 off=row*4
 if off<=15:idx(f'LDA {off},Y',0xa6,0x20+off)
 else:emit(f'LDA {off},Y',0xa6,0xa8,off)
 br('BEQ',0x27,'OVSKIPROW'+str(row));z('COMA',0x43);i('LDB',0xc6,255-row);ext('STB',0xf7,0xe600);idx('ANDA ,X',0xa4,0x84);idx('STA ,X',0xa7,0x84);label('OVSKIPROW'+str(row))
emit('LEAX -$2400,X',0x30,0x89,0xdc,0);z('RTS',0x39)

# New overlay: compose against the RAM-backed background before assigning its code.
# Remember the exact bitmap per code; skip unchanged scanlines, even after reuse.
label('OVFULL');d('LDX',0x9e,'BXCELL');idx('LDA ,X',0xa6,0x84);ldy_dp('OVY');i('CMPA',0x81,0x20);br('BNE',0x26,'OVBASE');ext('JMP',0x7e,'OVREADY');label('OVBASE');i('CMPA',0x81,0x5f);br('BNE',0x26,'OVBASEOTHER');immw('LDX',0x8e,'HUDLINE');ext('JMP',0x7e,'OVMERGEPLAIN');label('OVBASEOTHER');i('CMPA',0x81,14);br('BHS',0x24,'OVTERRAIN');z('DECA',0x4a);i('LDB',0xc6,16);z('MUL',0x3d);immw('LDX',0x8e,'SHIPSHADOW');idx('LEAX D,X',0x30,0x8b);ext('JMP',0x7e,'OVMERGEPLAIN')
label('OVTERRAIN');immw('LDX',0x8e,'TRMAP');idx('LDA A,X',0xa6,0x86);i('SUBA',0x80,0x21);i('LDB',0xc6,16);z('MUL',0x3d);immw('LDX',0x8e,'TERRGLYPHS');idx('LEAX D,X',0x30,0x8b)
for row in range(16):
 off=row*4
 idx('LDA ,X+',0xa6,0x80);z('COMA',0x43)
 if off<=15:idx(f'ORA {off},Y',0xaa,0x20+off);idx(f'STA {off},Y',0xa7,0x20+off)
 else:emit(f'ORA {off},Y',0xaa,0xa8,off);emit(f'STA {off},Y',0xa7,0xa8,off)
ext('JMP',0x7e,'OVREADY');label('OVMERGEPLAIN')
for row in range(16):
 off=row*4;idx('LDA ,X+',0xa6,0x80)
 if off<=15:idx(f'ORA {off},Y',0xaa,0x20+off);idx(f'STA {off},Y',0xa7,0x20+off)
 else:emit(f'ORA {off},Y',0xaa,0xa8,off);emit(f'STA {off},Y',0xa7,0xa8,off)
label('OVREADY');d('LDB',0xd6,'BXCODE');i('LDA',0x86,16);z('MUL',0x3d);immw('LDU',0xce,'OVSHADOWBASE');idx('LEAU D,U',0x33,0xcb);d('LDB',0xd6,'BXCODE');immw('LDX',0x8e,'OVVALID');idx('LDA B,X',0xa6,0x85);br('BEQ',0x27,'OVUNCACHED');ext('JMP',0x7e,'OVCACHEWRITE')
label('OVUNCACHED');i('LDA',0x86,1);idx('STA B,X',0xa7,0x85);d('LDX',0x9e,'BXCELL');d('LDA',0x96,'BXCODE');idx('STA ,X',0xa7,0x84);emit('LEAX $2400,X',0x30,0x89,0x24,0)
for row in range(16):
 off=row*4
 if off<=15:idx(f'LDA {off},Y',0xa6,0x20+off)
 else:emit(f'LDA {off},Y',0xa6,0xa8,off)
 idx(f'STA {row},U',0xa7,0x40+row);z('COMA',0x43);i('LDB',0xc6,255-row);ext('STB',0xf7,0xe600);idx('STA ,X',0xa7,0x84)
ext('JMP',0x7e,'OVCOMMIT')
# Prepare the changed row/value pairs before showing the new glyph code.
# HUDTEMP is scratch, never live during sprite rendering.
label('OVCACHEWRITE');immw('LDX',0x8e,'HUDTEMP')
for row in range(16):
 off=row*4
 if off<=15:idx(f'LDA {off},Y',0xa6,0x20+off)
 else:emit(f'LDA {off},Y',0xa6,0xa8,off)
 idx(f'CMPA {row},U',0xa1,0x40+row);br('BEQ',0x27,'OVCS'+str(row));idx(f'STA {row},U',0xa7,0x40+row);z('COMA',0x43);i('LDB',0xc6,255-row);idx('STB ,X+',0xe7,0x80);idx('STA ,X+',0xa7,0x80);label('OVCS'+str(row))
immw('CMPX',0x8c,'HUDTEMP');br('BEQ',0x27,'OVNODIRTY');emit('PSHS X,Y',0x34,0x30);ldy('HUDTEMP');d('LDX',0x9e,'BXCELL');d('LDA',0x96,'BXCODE');idx('STA ,X',0xa7,0x84);emit('LEAX $2400,X',0x30,0x89,0x24,0);label('OVDIRTYLOOP');idx('LDD ,Y++',0xec,0xa1);ext('STA',0xb7,0xe600);idx('STB ,X',0xe7,0x84);emit('CMPY ,S',0x10,0xac,0xe4);br('BNE',0x26,'OVDIRTYLOOP');emit('PULS D,Y',0x35,0x26);br('BRA',0x20,'OVCOMMIT');label('OVNODIRTY');d('LDX',0x9e,'BXCELL');d('LDA',0x96,'BXCODE');idx('STA ,X',0xa7,0x84);z('RTS',0x39)
label('OVCOMMIT');emit('LEAX -$2400,X',0x30,0x89,0xdc,0);z('RTS',0x39)
label('OVINIT');immw('LDX',0x8e,'OVVALID');immw('LDD',0xcc,0);label('OVZ');idx('STD ,X++',0xed,0x81);immw('CMPX',0x8c,'OVSHADOW');br('BNE',0x26,'OVZ');z('RTS',0x39)
data('OVCLASS',[int(30<=code<32 or 118<=code<127) for code in range(128)]);data('OVVALID',[0]*128);data('OVSHADOW',[0]*((127-30)*16))

# V0.16 player state: death counter, lives, finite repeat waves, four aimed shots.
label('GAMEINIT');i('LDA',0x86,3);d('STA',0x97,'LIVES');i('LDA',0x86,1);d('STA',0x97,'WAVE');
for n in ['DEATH','WAVETIME','FIREIDX','SHOTCOOL','RESTARTARM','BOMBLATCH','BOMBACT','SPACEWORLD','SCOREDIRTY','RESCUECARRY','HYPERLATCH','GAMEOVER','BAITCLOCK','BONUSTTL']:d('CLR',0x0f,n)
i('LDA',0x86,10);d('STA',0x97,'HUMLEFT');i('LDA',0x86,0xa5);d('STA',0x97,'BOMBRNG');call('SHOTCLEAR');immw('LDX',0x8e,'SCOREDIGITS');immw('LDD',0xcc,0);idx('STD ,X++',0xed,0x81);idx('STD ,X++',0xed,0x81);idx('STD ,X++',0xed,0x81);i('LDA',0x86,3);d('STA',0x97,'BOMBS');call('LIFEHUD');call('WAVEHUD');i('LDA',0x86,32);d('STA',0x97,'SHOTCOOL');z('RTS',0x39)
# HUD: five packed score/lives tiles and a single bomb-inventory tile.
# Draw on GAMEINIT, loss of life and smart bomb activation; scoring deferred.
label('LIFEHUD');d('CLR',0x0f,'SCOREDIRTY');immw('LDX',0x8e,'HUDBUF');immw('LDD',0xcc,0);label('HUDCLEAR');idx('STD ,X++',0xed,0x81);immw('CMPX',0x8c,'HUDBUFEND');br('BNE',0x26,'HUDCLEAR')
d('LDA',0x96,'LIVES');i('CMPA',0x81,3);br('BLS',0x23,'HUDLIFEOK');i('LDA',0x86,3);label('HUDLIFEOK');i('LDB',0xc6,20);z('MUL',0x3d);immw('LDX',0x8e,'HUDLIFEART');idx('LEAX D,X',0x30,0x8b);ldy('HUDBUF');i('LDB',0xc6,5);label('HUDLIFELOOP')
for row in range(1,5):idx('LDA ,X+',0xa6,0x80);idx(f'STA {row},Y',0xa7,0x20+row)
emit('LEAY 16,Y',0x31,0xa8,16);z('DECB',0x5a);br('BNE',0x26,'HUDLIFELOOP')
# Render six packed 5x7 decimal numerals, one blank pixel between digits.
d('CLR',0x0f,'HUDDIGIT');label('HUDNUM');d('LDB',0xd6,'HUDDIGIT');immw('LDX',0x8e,'SCOREDIGITS');idx('LDA B,X',0xa6,0x85);i('LDB',0xc6,7);z('MUL',0x3d);immw('LDX',0x8e,'HUDFONT');idx('LEAX D,X',0x30,0x8b)
d('LDA',0x96,'HUDDIGIT');i('LDB',0xc6,6);z('MUL',0x3d);i('ADDB',0xcb,1);emit('TFR B,A',0x1f,0x98);i('ANDA',0x84,7);d('STA',0x97,'HUDSHIFT');i('ANDB',0xc4,0xf8);z('ASLB',0x58);i('ADDB',0xcb,8);ldy('HUDBUF');idx('LEAY B,Y',0x31,0xa5);i('LDA',0x86,7);d('STA',0x97,'HUDROW')
label('HUDNUMROW');idx('LDA ,X+',0xa6,0x80);z('CLRB',0x5f);d('TST',0x0d,'HUDSHIFT');br('BEQ',0x27,'HUDNUMMERGE');d('LDB',0xd6,'HUDSHIFT');d('STB',0xd7,'HUDCOUNT');z('CLRB',0x5f);label('HUDNUMSHIFT');z('LSRA',0x44);z('RORB',0x56);d('DEC',0x0a,'HUDCOUNT');br('BNE',0x26,'HUDNUMSHIFT');label('HUDNUMMERGE');idx('ORA ,Y',0xaa,0xa4);idx('STA ,Y',0xa7,0xa4);emit('ORB 16,Y',0xea,0xa8,16);emit('STB 16,Y',0xe7,0xa8,16);idx('LEAY 1,Y',0x31,0x21);d('DEC',0x0a,'HUDROW');br('BNE',0x26,'HUDNUMROW');d('INC',0x0c,'HUDDIGIT');d('LDA',0x96,'HUDDIGIT');i('CMPA',0x81,6);br('BLO',0x25,'HUDNUM')
# Upload each top/lower score cell independently; lower glyphs are unique and include divider.
immw('LDX',0x8e,0xbe00);d('STX',0x9f,'CELL');ldy('HUDBUF');sty_dp('BXPTR');d('CLR',0x0f,'HUDDIGIT');label('HUDPAIRLOOP');ldy_dp('BXPTR');immw('LDX',0x8e,'HUDTEMP');z('CLRA',0x4f)
for _ in range(3):idx('STA ,X+',0xa7,0x80)
i('LDB',0xc6,13);label('HUDTOPCOPY');idx('LDA ,Y+',0xa6,0xa0);idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'HUDTOPCOPY');idx('LDD ,Y++',0xec,0xa1);idx('STD ,X++',0xed,0x81);idx('LEAY 1,Y',0x31,0x21);sty_dp('BXPTR');z('CLRA',0x4f)
for _ in range(4):idx('STA ,X+',0xa7,0x80)
i('LDA',0x86,255);idx('STA ,X+',0xa7,0x80);z('CLRA',0x4f)
for _ in range(9):idx('STA ,X+',0xa7,0x80)
d('LDX',0x9e,'CELL');d('LDA',0x96,'HUDDIGIT');br('BEQ',0x27,'HUDPAIRCODE');i('ADDA',0x8b,0x59);label('HUDPAIRCODE');idx('STA ,X',0xa7,0x84);ldy('HUDTEMP');call('RAWUPLOAD');emit('LEAX 32,X',0x30,0x88,32);d('LDA',0x96,'HUDDIGIT');i('ADDA',0x8b,0x70);idx('STA ,X',0xa7,0x84);call('RAWUPLOAD');emit('LEAX -31,X',0x30,0x88,225);d('STX',0x9f,'CELL');d('INC',0x0c,'HUDDIGIT');d('LDA',0x96,'HUDDIGIT');i('CMPA',0x81,5);br('BNE',0x26,'HUDPAIRLOOP')
d('LDA',0x96,'BOMBS');i('CMPA',0x81,3);br('BLS',0x23,'HUDBOMBOK');i('LDA',0x86,3);label('HUDBOMBOK');i('LDB',0xc6,16);z('MUL',0x3d);ldy('HUDBOMBART');idx('LEAY D,Y',0x31,0xab);immw('LDX',0x8e,0xbe06);i('LDA',0x86,0x5e);idx('STA ,X',0xa7,0x84);call('RAWUPLOAD');z('RTS',0x39)
label('PLAYERSTEP');d('TST',0x0d,'DEATH');br('BEQ',0x27,'PSTEPLIVE');d('LDA',0x96,'DEATH');i('CMPA',0x81,31);br('BHS',0x24,'PSTEPEND');d('INC',0x0c,'DEATH');d('LDA',0x96,'DEATH');i('CMPA',0x81,31);br('BNE',0x26,'PSTEPEND');d('TST',0x0d,'LIVES');br('BEQ',0x27,'PSTEPEND');d('CLR',0x0f,'DEATH');i('LDA',0x86,100);d('STA',0x97,'YP');i('LDA',0x86,80);d('STA',0x97,'XP');i('LDA',0x86,1);d('STA',0x97,'FACE');i('LDA',0x86,64);d('STA',0x97,'SHOTCOOL');call('SHOTCLEAR');z('RTS',0x39)
label('PSTEPLIVE');call('MOVE');label('PSTEPEND');z('RTS',0x39)
label('PLAYERPICKUP');d('TST',0x0d,'DEATH');br('BNE',0x26,'PICKEND');call('PICKUP');label('PICKEND');z('RTS',0x39)
label('PLAYERDRAW');d('TST',0x0d,'DEATH');br('BNE',0x26,'PDNO');call('RENDER');ext('JMP',0x7e,'LASER');label('PDNO');call('CLEARDEADSHIP');ext('JMP',0x7e,'TERRDRAW')
label('RESTARTCHECK');d('TST',0x0d,'LIVES');br('BNE',0x26,'RSEND');d('LDA',0x96,'DEATH');i('CMPA',0x81,31);br('BLO',0x25,'RSEND');d('LDA',0x96,'KEYS');i('BITA',0x85,32);br('BNE',0x26,'RSPRESS');i('LDA',0x86,1);d('STA',0x97,'RESTARTARM');z('RTS',0x39);label('RSPRESS');d('TST',0x0d,'RESTARTARM');br('BEQ',0x27,'RSEND');ext('JMP',0x7e,'START');label('RSEND');z('RTS',0x39)
# Damage: collision with alien hull bounding boxes, not terrain/exhaust.
label('DAMAGE');d('TST',0x0d,'DEATH');br('BNE',0x26,'DMEND');d('TST',0x0d,'SHOTCOOL');br('BEQ',0x27,'DMGO');d('DEC',0x0a,'SHOTCOOL');z('RTS',0x39);label('DMGO');immw('LDX',0x8e,'ECONTEXT0');i('LDB',0xc6,42);label('DMLOOP');idx('LDA 3,X',0xa6,3);br('BNE',0x26,'DMSKIP');idx('LDA 2,X',0xa6,2);d('SUBA',0x90,'YP');i('ADDA',0x8b,6);i('CMPA',0x81,12);br('BHS',0x24,'DMSKIP');emit('PSHS B,X',0x34,0x14);idx('LDD ,X',0xec,0x84);minus('CAM');wrap();z('NEGA',0x40) if False else None;st('MDX');z('CLRA',0x4f);d('LDB',0xd6,'XP');minus('MDX');add(15);wrap();cmp(24);br('BHS',0x24,'DMNEXT');emit('PULS B,X',0x35,0x14);emit('TFR B,A',0x1f,0x98);z('COMA',0x43);i('ADDA',0x8b,43);d('STA',0x97,'EINDEX');call('ALLHITLOADCTX');d('CLR',0x0f,'BOMBACT');call('ENEMYKILL');call('ALLHITSAVECTX');call('BUILDHMAP');ext('JMP',0x7e,'PLAYERHIT');label('DMNEXT');emit('PULS B,X',0x35,0x14);label('DMSKIP');emit('LEAX 16,X',0x30,0x88,16);z('DECB',0x5a);br('BNE',0x26,'DMLOOP');label('DMEND');z('RTS',0x39)
label('PLAYERHIT');d('TST',0x0d,'DEATH');br('BNE',0x26,'PHEND');d('TST',0x0d,'SHOTCOOL');br('BNE',0x26,'PHEND');d('DEC',0x0a,'LIVES');call('LIFEHUD');player(7);st('PBX');d('LDA',0x96,'YP');i('ADDA',0x8b,3);d('STA',0x97,'PBY');i('LDA',0x86,1);d('STA',0x97,'DEATH');
for n in ['VEL','FRAC','LASACTIVE','LAS2ACTIVE','LAS2OLD','LAS2OLDLO','LASCOOL']:d('CLR',0x0f,n)
d('LDA',0x96,'CARRY');br('BEQ',0x27,'PHNOC');call('HLOSE');d('CLR',0x0f,'CARRY');label('PHNOC');call('EXDEATH');z('RTS',0x39);label('CLEARDEADSHIP');d('TST',0x0d,'OLDVALID');br('BEQ',0x27,'PHEND');d('LDX',0x9e,'OLD');i('LDA',0x86,0x20);call('FILL8');d('CLR',0x0f,'OLDVALID');i('LDA',0x86,255);d('STA',0x97,'LASTCAM');label('PHEND');z('RTS',0x39)
# Two offset copies of the shared burst, giving the ship a broader debris field.
label('PLAYERBURST');d('LDA',0x96,'DEATH');i('CMPA',0x81,2);br('BLO',0x25,'PBEND');i('CMPA',0x81,31);br('BHS',0x24,'PBEND');z('LSRA',0x44);z('INCA',0x4c);i('CMPA',0x81,16);br('BHS',0x24,'PBEND');d('STA',0x97,'BAGE');ld('PBX');add(-7);wrap();st('BXWORLD');d('LDA',0x96,'PBY');d('STA',0x97,'BYCENTER');call('BXDRAW');ld('PBX');add(7);wrap();st('BXWORLD');d('LDA',0x96,'PBY');d('STA',0x97,'BYCENTER');call('BXDRAW');label('PBEND');z('RTS',0x39)
# 4 projectile slots: X word, Y, signed DX/DY, TTL; updated independent of shooter.
data('SHOTS',[0]*24);data('SHOTMINES',[0]*18)
label('SHOTCLEAR');immw('LDX',0x8e,'SHOTS');i('LDB',0xc6,42);z('CLRA',0x4f);label('SCL');idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'SCL');z('RTS',0x39)
label('SHOTPTR');d('LDB',0xd6,'SHOTIDX');i('LDA',0x86,6);z('MUL',0x3d);immw('LDX',0x8e,'SHOTS');z('ABX',0x3a);z('RTS',0x39)
label('SHOTSTEP');d('CLR',0x0f,'SHOTIDX');immw('LDX',0x8e,'SHOTS');label('SSLOOP');idx('LDA 5,X',0xa6,5);br('BEQ',0x27,'SSNEXT');z('DECA',0x4a);idx('STA 5,X',0xa7,5);br('BEQ',0x27,'SSNEXT');idx('LDA 3,X',0xa6,3);signextend_a();idx('ADDD ,X',0xe3,0x84);wrap();idx('STD ,X',0xed,0x84);idx('LDA 2,X',0xa6,2);idx('ADDA 4,X',0xab,4);i('CMPA',0x81,32);br('BLO',0x25,'SSEXPIRE');i('CMPA',0x81,254);br('BHS',0x24,'SSEXPIRE');idx('STA 2,X',0xa7,2);d('SUBA',0x90,'YP');i('CMPA',0x81,6);br('BHS',0x24,'SSNEXT');idx('LDD ,X',0xec,0x84);minus('CAM');wrap();st('MDX');z('CLRA',0x4f);d('LDB',0xd6,'XP');minus('MDX');add(14);wrap();cmp(15);br('BHS',0x24,'SSNEXT');emit('PSHS X',0x34,0x10);call('PLAYERHIT');emit('PULS X',0x35,0x10);label('SSEXPIRE');z('CLRA',0x4f);idx('STA 5,X',0xa7,5);label('SSNEXT');idx('LEAX 6,X',0x30,6);d('INC',0x0c,'SHOTIDX');d('LDA',0x96,'SHOTIDX');i('CMPA',0x81,7);br('BLO',0x25,'SSLOOP');call('SHOTFIRE');z('RTS',0x39)
# Fire from rotating eligible enemies, at most once per 8 updates.
label('SHOTFIRE');d('TST',0x0d,'DEATH');br('BEQ',0x27,'SFLIVE');z('RTS',0x39);label('SFLIVE');d('LDA',0x96,'PHASE');i('ANDA',0x84,7);br('BEQ',0x27,'SFPHASE');z('RTS',0x39);label('SFPHASE');d('LDA',0x96,'FIREIDX');d('STA',0x97,'EINDEX');d('INC',0x0c,'FIREIDX');d('LDA',0x96,'FIREIDX');i('CMPA',0x81,42);br('BLO',0x25,'SFINDEX');d('CLR',0x0f,'FIREIDX');label('SFINDEX');call('ECTXPTR');idx('LDA 3,X',0xa6,3);br('BEQ',0x27,'SFACTIVE');z('RTS',0x39);label('SFACTIVE');idx('LDA 6,X',0xa6,6);i('CMPA',0x81,2);br('BEQ',0x27,'SFNOBULLET');i('CMPA',0x81,3);br('BNE',0x26,'SFGOOD');label('SFNOBULLET');z('RTS',0x39);label('SFGOOD');idx('LDD ,X',0xec,0x84);add(4);wrap();st('SHOTX');minus('CAM');wrap();cmp(256);br('BLO',0x25,'SFVISIBLE');z('RTS',0x39);label('SFVISIBLE');z('CLRA',0x4f);d('LDB',0xd6,'XP');plus('CAM');add(7);minus('SHOTX');wrap();i('BITA',0x85,4);br('BEQ',0x27,'SFR');i('LDA',0x86,0xfd);br('BRA',0x20,'SFDX');label('SFR');i('LDA',0x86,3);label('SFDX');d('STA',0x97,'SHOTDX');idx('LDA 2,X',0xa6,2);i('ADDA',0x8b,3);d('STA',0x97,'SHOTY');d('CMPA',0x91,'YP');br('BLO',0x25,'SFDOWN');i('LDA',0x86,0xfe);br('BRA',0x20,'SFDY');label('SFDOWN');i('LDA',0x86,2);label('SFDY');d('STA',0x97,'SHOTDY');label('SFSLOTSTART');d('CLR',0x0f,'SHOTIDX');immw('LDX',0x8e,'SHOTS');label('SFSLOT');idx('LDA 5,X',0xa6,5);br('BEQ',0x27,'SFMAKE');idx('LEAX 6,X',0x30,6);d('INC',0x0c,'SHOTIDX');d('LDA',0x96,'SHOTIDX');i('CMPA',0x81,4);br('BLO',0x25,'SFSLOT');z('RTS',0x39);label('SFMAKE');ld('SHOTX');idx('STD ,X',0xed,0x84)
for n,off in [('SHOTY',2),('SHOTDX',3),('SHOTDY',4)]:d('LDA',0x96,n);idx(f'STA {off},X',0xa7,off)
i('LDA',0x86,48);idx('STA 5,X',0xa7,5);label('SFEND');z('RTS',0x39)
# Each visible bomber may place one stationary mine every 32 updates, phase staggered.
# Three dedicated mine slots do not reduce the existing four aimed bullet slots.
label('MINEDROP');d('TST',0x0d,'DEATH');br('BNE',0x26,'MDEND');d('LDA',0x96,'PHASE');d('ADDA',0x9b,'EINDEX');i('ANDA',0x84,31);br('BNE',0x26,'MDEND');ld('EX');add(3);wrap();st('SHOTX');minus('CAM');wrap();cmp(256);br('BHS',0x24,'MDEND');i('LDA',0x86,4);d('STA',0x97,'SHOTIDX');immw('LDX',0x8e,'SHOTMINES');label('MDLOOP');idx('LDA 5,X',0xa6,5);br('BEQ',0x27,'MDMAKE');idx('LEAX 6,X',0x30,6);d('INC',0x0c,'SHOTIDX');d('LDA',0x96,'SHOTIDX');i('CMPA',0x81,7);br('BLO',0x25,'MDLOOP');z('RTS',0x39);label('MDMAKE');ld('SHOTX');idx('STD ,X',0xed,0x84);d('LDA',0x96,'EY');i('ADDA',0x8b,8);idx('STA 2,X',0xa7,2);z('CLRA',0x4f);idx('STA 3,X',0xa7,3);idx('STA 4,X',0xa7,4);i('LDA',0x86,96);idx('STA 5,X',0xa7,5);label('MDEND');z('RTS',0x39)
label('SHOTDRAW');d('CLR',0x0f,'SHOTIDX');immw('LDX',0x8e,'SHOTS');label('SDLOOP');idx('LDA 5,X',0xa6,5);br('BEQ',0x27,'SDNEXT');idx('LDD ,X',0xec,0x84);minus('CAM');wrap();cmp(256);br('BHS',0x24,'SDNEXT');d('STB',0xd7,'BXX');idx('LDA 2,X',0xa6,2);d('STA',0x97,'BYY');idx('LDA 3,X',0xa6,3);br('BNE',0x26,'SDBULLET');emit('PSHS X',0x34,0x10);call('MINEDRAW');br('BRA',0x20,'SDPOP');label('SDBULLET');emit('PSHS X',0x34,0x10);call('BXPIX');label('SDPOP');emit('PULS X',0x35,0x10);label('SDNEXT');idx('LEAX 6,X',0x30,6);d('INC',0x0c,'SHOTIDX');d('LDA',0x96,'SHOTIDX');i('CMPA',0x81,7);br('BLO',0x25,'SDLOOP');z('RTS',0x39)
# Mine X/cross animation, centered on the projectile. At screen edges clip side pixels.
label('MINEDRAW');call('BXPIX');d('LDA',0x96,'BXX');i('CMPA',0x81,1);br('BLO',0x25,'MINEEND');i('CMPA',0x81,255);br('BHS',0x24,'MINEEND');d('LDA',0x96,'PHASE');i('BITA',0x85,4);br('BNE',0x26,'MINECROSS');d('DEC',0x0a,'BXX');d('DEC',0x0a,'BYY');call('BXPIX');d('INC',0x0c,'BXX');d('INC',0x0c,'BXX');call('BXPIX');d('INC',0x0c,'BYY');d('INC',0x0c,'BYY');call('BXPIX');d('DEC',0x0a,'BXX');d('DEC',0x0a,'BXX');ext('JMP',0x7e,'BXPIX');label('MINECROSS');d('DEC',0x0a,'BXX');call('BXPIX');d('INC',0x0c,'BXX');d('INC',0x0c,'BXX');call('BXPIX');d('DEC',0x0a,'BXX');d('DEC',0x0a,'BYY');call('BXPIX');d('INC',0x0c,'BYY');d('INC',0x0c,'BYY');ext('JMP',0x7e,'BXPIX');label('MINEEND');z('RTS',0x39)
# After all active enemies dead and effects/falls complete, start next finite wave. Preserve humans and lives.
# Smart bomb: latch M on press, destroy visible active craft and hazards only.
# Flash via inverse blank character; save exact screen in 512 stack bytes.
label('SMARTBOMB');d('CLR',0x0f,'BOMBACT');d('LDA',0x96,'KEYS');i('BITA',0x85,64);br('BNE',0x26,'SBPRESS');d('CLR',0x0f,'BOMBLATCH');z('RTS',0x39)
label('SBPRESS');d('TST',0x0d,'BOMBLATCH');br('BNE',0x26,'SBRETURN');d('INC',0x0c,'BOMBLATCH');d('TST',0x0d,'DEATH');br('BNE',0x26,'SBRETURN');d('TST',0x0d,'LIVES');br('BEQ',0x27,'SBRETURN');d('TST',0x0d,'BOMBS');br('BEQ',0x27,'SBRETURN');br('BRA',0x20,'SBFIRE');label('SBRETURN');z('RTS',0x39)
label('SBFIRE');d('DEC',0x0a,'BOMBS');d('INC',0x0c,'BOMBACT');call('WHITEFLASH');d('CLR',0x0f,'EINDEX')
label('SBENEMY');call('ECTXPTR');idx('LDA 3,X',0xa6,3);br('BNE',0x26,'SBNEXT');idx('LDD ,X',0xec,0x84);minus('CAM');call('VISIBLE');br('BEQ',0x27,'SBNEXT');d('LDA',0x96,'EDGE');i('CMPA',0x81,1);br('BNE',0x26,'SBKILL');i('CMPB',0xc1,251);br('BHS',0x24,'SBKILL');idx('LDA 6,X',0xa6,6);i('CMPA',0x81,2);br('BEQ',0x27,'SBNEXT');label('SBKILL');call('ALLHITLOADCTX');call('ENEMYKILL');call('ALLHITSAVECTX');label('SBNEXT');d('INC',0x0c,'EINDEX');d('LDA',0x96,'EINDEX');i('CMPA',0x81,42);br('BLO',0x25,'SBENEMY')
# Existing mines/bullets are cleared if their center is on the primary screen.
immw('LDX',0x8e,'SHOTS');i('LDB',0xc6,7);label('SBSHOT');emit('PSHS B',0x34,4);idx('LDA 5,X',0xa6,5);br('BEQ',0x27,'SBSNEXT');idx('LDD ,X',0xec,0x84);minus('CAM');wrap();cmp(256);br('BHS',0x24,'SBSNEXT');z('CLRA',0x4f);idx('STA 5,X',0xa7,5);label('SBSNEXT');emit('PULS B',0x35,4);idx('LEAX 6,X',0x30,6);z('DECB',0x5a);br('BNE',0x26,'SBSHOT');call('BUILDHMAP');ext('JMP',0x7e,'LIFEHUD')
label('WHITEFLASH');immw('LDX',0x8e,0xbe00);label('WFSAVE');idx('LDD ,X',0xec,0x84);emit('PSHS A,B',0x34,6);immw('LDD',0xcc,0xa0a0);idx('STD ,X++',0xed,0x81);immw('CMPX',0x8c,0xc000);br('BNE',0x26,'WFSAVE');emit('LDY #$1000',0x10,0x8e,0x10,0);label('WFWAIT');idx('LEAY -1,Y',0x31,0x3f);br('BNE',0x26,'WFWAIT');label('WFRESTORE');idx('LEAX -2,X',0x30,0x1e);emit('PULS A,B',0x35,6);idx('STD ,X',0xed,0x84);immw('CMPX',0x8c,0xbe00);br('BNE',0x26,'WFRESTORE');z('RTS',0x39)
# V0.20: score, rescue bonus and planet destruction (space mode).
label('ADDSCORE');emit('PSHS A,B,X',0x34,0x16);emit('PSHS A',0x34,2);d('LDA',0x96,'SCORE10K');d('STA',0x97,'OLDSCORE');emit('PULS A',0x35,2);immw('LDX',0x8e,'SCORETENS');label('ASADD');idx('ADDA ,X',0xab,0x84);z('CLRB',0x5f);label('ASDIV');i('CMPA',0x81,10);br('BLO',0x25,'ASSTORE');i('SUBA',0x80,10);z('INCB',0x5c);br('BRA',0x20,'ASDIV');label('ASSTORE');idx('STA ,X',0xa7,0x84);i('CMPB',0xc1,0);br('BEQ',0x27,'ASEND');immw('CMPX',0x8c,'SCOREDIGITS');br('BEQ',0x27,'ASEND');idx('LEAX -1,X',0x30,0x1f);emit('TFR B,A',0x1f,0x98);br('BRA',0x20,'ASADD');label('ASEND');d('LDA',0x96,'SCORE10K');d('CMPA',0x91,'OLDSCORE');br('BEQ',0x27,'ASNOEXTRA');d('LDA',0x96,'LIVES');br('BEQ',0x27,'ASNOEXTRA');i('CMPA',0x81,99);br('BHS',0x24,'ASBOMB');d('INC',0x0c,'LIVES');label('ASBOMB');d('LDA',0x96,'BOMBS');i('CMPA',0x81,99);br('BHS',0x24,'ASNOEXTRA');d('INC',0x0c,'BOMBS');label('ASNOEXTRA');i('LDA',0x86,1);d('STA',0x97,'SCOREDIRTY');emit('PULS A,B,X,PC',0x35,0x96)
label('SCOREHUD');d('TST',0x0d,'SCOREDIRTY');br('BEQ',0x27,'SCHEND');d('CLR',0x0f,'SCOREDIRTY');ext('JMP',0x7e,'LIFEHUD');label('SCHEND');z('RTS',0x39)
label('PLANETCHECK');d('TST',0x0d,'SPACEWORLD');br('BNE',0x26,'PCEND');
# DEBUG ONLY: X = row 6, upper nibble bit 6, as decoded from monitor KEYMAP_1.
# READKEYS leaves PIA PB=2, and no gameplay routine changes that setting.
i('LDA',0x86,0xbf);ext('STA',0xb7,0xe600);ext('LDA',0xb6,0xe602);i('BITA',0x85,0x40);br('BNE',0x26,'PCNORMAL');
i('LDB',0xc6,10);label('XKILL');emit('TFR B,A',0x1f,0x98);call('HLOSE');z('DECB',0x5a);br('BNE',0x26,'XKILL');call('EXRESET');d('CLR',0x0f,'CARRY');d('CLR',0x0f,'RESCUECARRY');
# EXRESET returns A=0; remove all in-flight human references from contexts.
immw('LDX',0x8e,'ECONTEXT0');i('LDB',0xc6,42);label('XCTX');idx('STA 5,X',0xa7,5);idx('STA 11,X',0xa7,11);emit('LEAX 16,X',0x30,0x88,16);z('DECB',0x5a);br('BNE',0x26,'XCTX');
label('PCNORMAL');d('TST',0x0d,'HUMLEFT');br('BNE',0x26,'PCEND');d('INC',0x0c,'SPACEWORLD');call('WHITEFLASH');call('PFLASHNEXT');call('PFLASHNEXT');call('PFLASHNEXT');immw('LDD',0xcc,0xffff);st('RCAM');d('INC',0x0c,'BOMBACT');call('SPACEMUTATE');label('PCEND');z('RTS',0x39)
# Tail jump: same stack depth as a direct WHITEFLASH call.
label('PFLASHNEXT');emit('LDY #$2000',0x10,0x8e,0x20,0);label('PFLASHGAP');idx('LEAY -1,Y',0x31,0x3f);br('BNE',0x26,'PFLASHGAP');ext('JMP',0x7e,'WHITEFLASH')
label('SPACEMUTATE');immw('LDX',0x8e,'ECONTEXT0');i('LDB',0xc6,42);label('SMLOOP');idx('LDA 3,X',0xa6,3);i('CMPA',0x81,255);br('BEQ',0x27,'SMNEXT');idx('LDA 6,X',0xa6,6);br('BNE',0x26,'SMNEXT');i('LDA',0x86,1);idx('STA 6,X',0xa7,6);z('CLRA',0x4f);idx('STA 4,X',0xa7,4);idx('STA 5,X',0xa7,5);label('SMNEXT');emit('LEAX 16,X',0x30,0x88,16);z('DECB',0x5a);br('BNE',0x26,'SMLOOP');z('RTS',0x39)
label('SPACEGROUND');immw('LDX',0x8e,'TSCREEN');immw('LDD',0xcc,0x2020);label('SGLOOP');idx('STD ,X++',0xed,0x81);immw('CMPX',0x8c,'TSCREENEND');br('BNE',0x26,'SGLOOP');z('RTS',0x39)
label('SPACERADAR');immw('LDX',0x8e,'RADBUF');label('SRLOOP');immw('LDD',0xcc,0);idx('STD ,X++',0xed,0x81);z('CLRA',0x4f)
for _ in range(6):idx('STD ,X++',0xed,0x81)
z('CLRB',0x5f);idx('STD ,X++',0xed,0x81);immw('CMPX',0x8c,'RADOLD');br('BNE',0x26,'SRLOOP');z('RTS',0x39)
labels['SCORETENS']=labels['SCOREDIGITS']+4;labels['SCORE10K']=labels['SCOREDIGITS']+1
# Bomber vertical motion: signed sixteenth-pixel velocity, random acceleration,
# damping, and altitude avoidance. Constants adapted for Pegasus update rate.
# Each of the three bomber contexts has independent velocity and fractional Y.
data('BOMBVY',[0]*20)
label('BOMBVERT');d('LDB',0xd6,'EINDEX');i('SUBB',0xc0,15);z('ASLB',0x58);immw('LDX',0x8e,'BOMBVY');z('ABX',0x3a)
# 8-bit maximal-period LFSR, seed nonzero; random acceleration -4..3.
d('LDA',0x96,'BOMBRNG');z('LSRA',0x44);br('BCC',0x24,'BVRNG');i('EORA',0x88,0xb8);label('BVRNG');d('STA',0x97,'BOMBRNG');i('ANDA',0x84,7);i('SUBA',0x80,4);idx('ADDA ,X',0xab,0x84);idx('STA ,X',0xa7,0x84)
# Damp by one eighth, rounding toward zero.
br('BPL',0x2a,'BVDAMP');i('ADDA',0x8b,7);label('BVDAMP');z('ASRA',0x47);z('ASRA',0x47);z('ASRA',0x47);# old velocity remains stored in ,X
# Negate A via two's complement, add to old velocity.
z('COMA',0x43);z('INCA',0x4c);idx('ADDA ,X',0xab,0x84);idx('STA ,X',0xa7,0x84)
# Offscreen drift toward cruise Y=96 (deadband 16); onscreen evade within 16,
# seek within 32. Unsigned comparisons avoid signed 8-bit Y-distance wrap.
ld('EX');minus('CAM');wrap();cmp(256);br('BHS',0x24,'BVOFF');d('LDA',0x96,'YP');d('STA',0x97,'BOMBTARGET');d('LDA',0x96,'EY');d('CMPA',0x91,'BOMBTARGET');br('BLO',0x25,'BVABOVE');d('SUBA',0x90,'BOMBTARGET');i('CMPA',0x81,17);br('BLO',0x25,'BVPLUS');i('CMPA',0x81,32);br('BHS',0x24,'BVMINUS');br('BRA',0x20,'BVAPPLY')
label('BVABOVE');d('LDA',0x96,'BOMBTARGET');d('SUBA',0x90,'EY');i('CMPA',0x81,17);br('BLO',0x25,'BVMINUS');i('CMPA',0x81,32);br('BHS',0x24,'BVPLUS');br('BRA',0x20,'BVAPPLY')
label('BVOFF');d('LDA',0x96,'EY');i('CMPA',0x81,80);br('BLO',0x25,'BVPLUS');i('CMPA',0x81,113);br('BHS',0x24,'BVMINUS');br('BRA',0x20,'BVAPPLY')
label('BVPLUS');i('LDA',0x86,2);br('BRA',0x20,'BVSTEER');label('BVMINUS');i('LDA',0x86,254);label('BVSTEER');idx('ADDA ,X',0xab,0x84);idx('STA ,X',0xa7,0x84)
label('BVAPPLY');idx('LDA ,X',0xa6,0x84);idx('ADDA 1,X',0xab,1);emit('PSHS A',0x34,2);i('ANDA',0x84,15);idx('STA 1,X',0xa7,1);emit('PULS A',0x35,2)
for _ in range(4):z('ASRA',0x47)
d('ADDA',0x9b,'EY');i('CMPA',0x81,32);br('BHS',0x24,'BVTOP');i('LDA',0x86,244);br('BRA',0x20,'BVSTORE');label('BVTOP');i('CMPA',0x81,245);br('BLO',0x25,'BVSTORE');i('LDA',0x86,32);label('BVSTORE');d('STA',0x97,'EY');z('RTS',0x39)
# End of required enemies: silently remove baiter and enemy shots/mines, even while final explosions age.
label('WAVEQUIET');d('LDA',0x96,'BAITCLOCK');i('CMPA',0x81,255);br('BEQ',0x27,'WQEND');immw('LDX',0x8e,'ECONTEXT0');i('LDB',0xc6,41);label('WQLOOP');idx('LDA 3,X',0xa6,3);i('CMPA',0x81,255);br('BNE',0x26,'WQEND');emit('LEAX 16,X',0x30,0x88,16);z('DECB',0x5a);br('BNE',0x26,'WQLOOP');i('LDA',0x86,255);idx('STA 3,X',0xa7,3);d('STA',0x97,'BAITCLOCK');z('CLRA',0x4f);idx('STA 7,X',0xa7,7);call('SHOTCLEAR');label('WQEND');z('RTS',0x39)
label('WAVECHECK');d('TST',0x0d,'LIVES');br('BEQ',0x27,'WCEND');d('TST',0x0d,'DEATH');br('BNE',0x26,'WCEND');d('TST',0x0d,'CARRY');br('BNE',0x26,'WCEND');immw('LDX',0x8e,'ECONTEXT0');i('LDB',0xc6,41);label('WCLOOP');idx('LDA 3,X',0xa6,3);i('CMPA',0x81,255);br('BNE',0x26,'WCEND');idx('LDA 7,X',0xa6,7);br('BNE',0x26,'WCEND');idx('LDA 11,X',0xa6,11);br('BNE',0x26,'WCEND');emit('LEAX 16,X',0x30,0x88,16);z('DECB',0x5a);br('BNE',0x26,'WCLOOP');d('INC',0x0c,'WAVETIME');d('LDA',0x96,'HUMLEFT');i('LDB',0xc6,3);z('MUL',0x3d);i('ADDB',0xcb,101);d('CMPB',0xd1,'WAVETIME');br('BHI',0x22,'WCEND');d('CLR',0x0f,'WAVETIME');call('WAVEAWARD');d('INC',0x0c,'WAVE');br('BNE',0x26,'WCNOW');d('INC',0x0c,'WAVE');label('WCNOW');call('PLANETRESTORE');call('ENEMYINIT');call('SHOTCLEAR');label('WCEND');z('RTS',0x39)

# V019 new gameplay. Random source is independent of keyboard timing.
label('RANDOM8');d('LDA',0x96,'BOMBRNG');z('LSRA',0x44);br('BCC',0x24,'R8END');i('EORA',0x88,0xb8);label('R8END');d('STA',0x97,'BOMBRNG');z('RTS',0x39)
label('PODSTEP');d('LDA',0x96,'EINDEX');i('BITA',0x85,1);br('BNE',0x26,'PODLEFT');step('EX',1);br('BRA',0x20,'PODVERT');label('PODLEFT');step('EX',-1);label('PODVERT');d('LDA',0x96,'PHASE');d('ADDA',0x9b,'EINDEX');i('BITA',0x85,1);br('BNE',0x26,'PODEND');i('BITA',0x85,64);br('BEQ',0x27,'PODUP');d('LDA',0x96,'EY');i('CMPA',0x81,200);br('BHS',0x24,'PODEND');d('INC',0x0c,'EY');br('BRA',0x20,'PODEND');label('PODUP');d('LDA',0x96,'EY');i('CMPA',0x81,48);br('BLS',0x23,'PODEND');d('DEC',0x0a,'EY');label('PODEND');z('RTS',0x39)
label('ALIENEXTRA');d('LDA',0x96,'EMUT');i('CMPA',0x81,4);br('BLO',0x25,'AXEND');ld('MDX');cmp(0);br('BEQ',0x27,'AXEND');i('BITA',0x85,4);br('BNE',0x26,'AXNEG');cmp(5);br('BLO',0x25,'AXEND');step('EX',2);z('RTS',0x39);label('AXNEG');cmp(2043);br('BHS',0x24,'AXEND');step('EX',-2);label('AXEND');z('RTS',0x39)
# Fixed three private swarmer slots per pod; they launch in a spread.
label('PODSPLIT');d('TST',0x0d,'BOMBACT');br('BEQ',0x27,'PSLASER');i('LDA',0x86,45);call('ADDSCORE');z('RTS',0x39);label('PSLASER');d('LDA',0x96,'EINDEX');i('SUBA',0x80,25);i('CMPA',0x81,4);br('BHS',0x24,'PSEND');i('LDB',0xc6,48);z('MUL',0x3d);immw('LDX',0x8e,'ECONTEXT29');idx('LEAX D,X',0x30,0x8b)
for k in range(3):
 ld('EX');add((k-1)*12);wrap();idx('STD ,X',0xed,0x84);d('LDA',0x96,'EY');i('ADDA',0x8b,8*k-8&255);i('CMPA',0x81,32);br('BHS',0x24,'PSY'+str(k));i('LDA',0x86,32);label('PSY'+str(k));i('CMPA',0x81,244);br('BLO',0x25,'PSYOK'+str(k));i('LDA',0x86,244);label('PSYOK'+str(k));idx('STA 2,X',0xa7,2);i('LDA',0x86,1+3*k);idx('STA 3,X',0xa7,3);emit('LEAX 16,X',0x30,0x88,16)
label('PSEND');z('RTS',0x39)
# First wave 15 landers. Later 20 landers, 3/4/5 bombers, 1/3/4 pods.
label('WAVESETUP');d('CLR',0x0f,'BAITCLOCK');d('LDA',0x96,'WAVE');i('CMPA',0x81,1);br('BNE',0x26,'WSLATER');immw('LDX',0x8e,'ECONTEXT15');i('LDA',0x86,255)
for k in range(3):idx('STA 3,X',0xa7,3);emit('LEAX 16,X',0x30,0x88,16)
z('RTS',0x39);label('WSLATER');immw('LDX',0x8e,'ECONTEXT18');i('LDA',0x86,160)
for k in range(5):idx('STA 3,X',0xa7,3);emit('LEAX 16,X',0x30,0x88,16)
immw('LDX',0x8e,'ECONTEXT25');i('LDA',0x86,90);idx('STA 3,X',0xa7,3);d('LDA',0x96,'WAVE');i('CMPA',0x81,3);br('BLO',0x25,'WSEND');immw('LDX',0x8e,'ECONTEXT23');i('LDA',0x86,130);idx('STA 3,X',0xa7,3);immw('LDX',0x8e,'ECONTEXT26');idx('STA 3,X',0xa7,3);emit('STA 19,X',0xa7,0x88,19);d('LDA',0x96,'WAVE');i('CMPA',0x81,4);br('BLO',0x25,'WSEND');immw('LDX',0x8e,'ECONTEXT24');i('LDA',0x86,180);idx('STA 3,X',0xa7,3);immw('LDX',0x8e,'ECONTEXT28');idx('STA 3,X',0xa7,3);label('WSEND');z('RTS',0x39)
# Baiter appears after 1536 updates; respawns if wave drags on.
label('BAITERTICK');d('LDA',0x96,'BAITCLOCK');i('CMPA',0x81,255);br('BEQ',0x27,'BTEND');d('TST',0x0d,'DEATH');br('BNE',0x26,'BTEND');d('TST',0x0d,'WAVETIME');br('BNE',0x26,'BTEND');d('TST',0x0d,'PHASE');br('BNE',0x26,'BTEND');d('INC',0x0c,'BAITCLOCK');d('LDA',0x96,'BAITCLOCK');i('CMPA',0x81,6);br('BLO',0x25,'BTEND');immw('LDX',0x8e,'ECONTEXT41');idx('LDA 3,X',0xa6,3);i('CMPA',0x81,255);br('BNE',0x26,'BTEND');idx('LDA 7,X',0xa6,7);br('BNE',0x26,'BTEND');player(160);idx('STD ,X',0xed,0x84);i('LDA',0x86,100);idx('STA 2,X',0xa7,2);i('LDA',0x86,1);idx('STA 3,X',0xa7,3);d('CLR',0x0f,'BAITCLOCK');label('BTEND');z('RTS',0x39)
label('WAVEAWARD');d('LDA',0x96,'WAVE');i('CMPA',0x81,5);br('BLS',0x23,'WAOK');i('LDA',0x86,5);label('WAOK');i('LDB',0xc6,10);z('MUL',0x3d);d('STB',0xd7,'WAVEBONUS');d('LDA',0x96,'HUMLEFT');d('STA',0x97,'BONUSCOUNT');br('BEQ',0x27,'WAEND');label('WALOOP');d('LDA',0x96,'WAVEBONUS');call('ADDSCORE');d('DEC',0x0a,'BONUSCOUNT');br('BNE',0x26,'WALOOP');label('WAEND');z('RTS',0x39)
label('PLANETRESTORE');d('LDA',0x96,'WAVE');label('PRMOD');i('CMPA',0x81,5);br('BLO',0x25,'PRCHECK');i('SUBA',0x80,5);br('BRA',0x20,'PRMOD');label('PRCHECK');z('TSTA',0x4d);br('BNE',0x26,'PREND');call('HUMANINIT');i('LDA',0x86,10);d('STA',0x97,'HUMLEFT');d('CLR',0x0f,'SPACEWORLD');d('CLR',0x0f,'CARRY');d('CLR',0x0f,'ARMED');d('CLR',0x0f,'RESCUECARRY');d('CLR',0x0f,'SAFEID');immw('LDD',0xcc,0xffff);st('RCAM');label('PREND');z('RTS',0x39)
# Human collision with live laser; 40px beam, 3px wide human. No points.
labels['HITPOS+1']=labels['HITPOSLO'];labels['BONUSX+1']=labels['BONUSXLO']
label('HUMANHIT');d('TST',0x0d,'LASACTIVE');br('BNE',0x26,'HHSTART');z('RTS',0x39);label('HHSTART');d('LDA',0x96,'LASCOL');i('LDB',0xc6,8);z('MUL',0x3d);plus('CAM');wrap();st('HITPOS');d('LDA',0x96,'LASY');i('CMPA',0x81,242);br('BLO',0x25,'HHSTARTAIR');i('LDA',0x86,1);d('STA',0x97,'HITID');label('HHLOOP');d('LDA',0x96,'HITID');call('HAVAILABLE');br('BEQ',0x27,'HHNEXT');call('GROUNDY');emit('TFR B,A',0x1f,0x98);d('STA',0x97,'ETY');d('LDA',0x96,'HITID');call('HGETX');call('HHBOX');br('BEQ',0x27,'HHNEXT');d('LDA',0x96,'HITID');call('HLOSE');d('CLR',0x0f,'LASACTIVE');z('RTS',0x39);label('HHNEXT');d('INC',0x0c,'HITID');d('LDA',0x96,'HITID');i('CMPA',0x81,11);br('BLO',0x25,'HHLOOP');label('HHSTARTAIR');immw('LDX',0x8e,'ECONTEXT0');label('HHAIR');idx('LDA 11,X',0xa6,11);br('BNE',0x26,'HHAIRDO');idx('LDA 5,X',0xa6,5);br('BEQ',0x27,'HHASKIP');label('HHAIRDO');emit('PSHS X',0x34,0x10);idx('LDA 11,X',0xa6,11);br('BEQ',0x27,'HHAB');d('STA',0x97,'HITID');idx('LDA 14,X',0xa6,14);d('STA',0x97,'ETY');idx('LDD 12,X',0xec,12);call('HHBOX');br('BEQ',0x27,'HHAB');emit('PULS X',0x35,0x10);z('CLRA',0x4f);idx('STA 11,X',0xa7,11);br('BRA',0x20,'HHAIRKILL');label('HHAB');emit('PULS X',0x35,0x10);emit('PSHS X',0x34,0x10);idx('LDA 5,X',0xa6,5);br('BEQ',0x27,'HHANEXT');d('STA',0x97,'HITID');idx('LDA 2,X',0xa6,2);i('ADDA',0x8b,7);d('STA',0x97,'ETY');idx('LDD ,X',0xec,0x84);add(3);wrap();call('HHBOX');br('BEQ',0x27,'HHANEXT');emit('PULS X',0x35,0x10);z('CLRA',0x4f);idx('STA 5,X',0xa7,5);idx('STA 4,X',0xa7,4);label('HHAIRKILL');d('LDA',0x96,'HITID');call('HLOSE');d('CLR',0x0f,'LASACTIVE');call('BUILDHMAP');z('RTS',0x39);label('HHANEXT');emit('PULS X',0x35,0x10);label('HHASKIP');emit('LEAX 16,X',0x30,0x88,16);immw('CMPX',0x8c,'ECONTEXTEND');br('BNE',0x26,'HHAIR');z('RTS',0x39)
label('HHBOX');emit('PSHS D',0x34,6);minus('HITPOS');add(2);wrap();cmp(42);br('BHS',0x24,'HHMISS');d('LDA',0x96,'LASY');d('SUBA',0x90,'ETY');i('CMPA',0x81,8);br('BHS',0x24,'HHMISS');emit('PULS D',0x35,6);st('HBX');d('LDA',0x96,'ETY');d('STA',0x97,'HBY');call('HUMBURSTON');i('LDA',0x86,1);z('RTS',0x39);label('HHMISS');emit('PULS D',0x35,6);z('CLRA',0x4f);z('RTS',0x39)
# Tiny score bonus, latest event, positioned just above or below human; world anchored.
label('BONUSFALL');d('STA',0x97,'BONUSKIND');ld('FX');st('BONUSX');d('LDA',0x96,'FY');br('BRA',0x20,'BONUSPOS');label('BONUSLAND');d('STA',0x97,'BONUSKIND');ld('HPOS');st('BONUSX');d('LDA',0x96,'YP');i('ADDA',0x8b,6);label('BONUSPOS');i('CMPA',0x81,64);br('BHS',0x24,'BONUSABOVE');i('ADDA',0x8b,16);br('BRA',0x20,'BONUSSET');label('BONUSABOVE');i('SUBA',0x80,16);label('BONUSSET');d('STA',0x97,'BONUSY');i('LDA',0x86,35);d('STA',0x97,'BONUSTTL');z('RTS',0x39)
# Draw each lit pixel; one short-lived bonus (11x5). Use existing overlay allocator.
label('BONUSDRAW');d('TST',0x0d,'BONUSTTL');br('BNE',0x26,'BDGO');z('RTS',0x39);label('BDGO');d('DEC',0x0a,'BONUSTTL');br('BNE',0x26,'BDLIFE');z('RTS',0x39);label('BDLIFE');ld('BONUSX');minus('CAM');wrap();cmp(245);br('BLO',0x25,'BDVISIBLE');z('RTS',0x39);label('BDVISIBLE');d('STB',0xd7,'ESX');d('LDA',0x96,'BONUSKIND');i('CMPA',0x81,25);br('BEQ',0x27,'BD250');immw('LDX',0x8e,'BONUS500');br('BRA',0x20,'BDSET');label('BD250');immw('LDX',0x8e,'BONUS250');label('BDSET');d('STX',0x9f,'BXPTR');i('LDA',0x86,5);d('STA',0x97,'BONUSCOUNT');d('LDA',0x96,'BONUSY');d('STA',0x97,'BYY');label('BDROW');d('LDX',0x9e,'BXPTR');idx('LDD ,X++',0xec,0x81);d('STX',0x9f,'BXPTR');st('HITPOS');d('LDA',0x96,'ESX');d('STA',0x97,'BXX');i('LDA',0x86,11);d('STA',0x97,'BXLEFT');label('BDPIX');ld('HITPOS');z('ASLB',0x58);emit('ROLA',0x49);st('HITPOS');br('BHS',0x24,'BDNO');call('BXPIX');label('BDNO');d('INC',0x0c,'BXX');d('DEC',0x0a,'BXLEFT');br('BNE',0x26,'BDPIX');d('INC',0x0c,'BYY');d('DEC',0x0a,'BONUSCOUNT');br('BNE',0x26,'BDROW');i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)
# bonus pixel patterns, no font code allocation outside normal overlay pool
bonus_font={'2':['111','001','111','100','111'],'5':['111','100','111','001','111'],'0':['111','101','101','101','111']}
for n in ('250','500'):data('BONUS'+n,b''.join((int('0'.join(bonus_font[digit][y] for digit in n),2)<<5).to_bytes(2,'big') for y in range(5)))
# Wave display uses reserved glyph $7f, one fewer dynamic object slot. Last corner remains blank.
tinyfont={'0':['111','101','101','101','111'],'1':['010','110','010','010','111'],'2':['111','001','111','100','111'],'3':['111','001','111','001','111'],'4':['101','101','111','001','001'],'5':['111','100','111','001','111'],'6':['111','100','111','101','111'],'7':['111','001','010','010','010'],'8':['111','101','111','101','111'],'9':['111','101','111','001','111'],'B':['110','101','110','101','110'],'O':['111','101','101','101','111'],'N':['101','111','111','111','101'],'U':['101','101','101','101','111'],'S':['111','100','111','001','111']}
label('WAVEHUD');d('LDA',0x96,'WAVE');i('CMPA',0x81,100);br('BLO',0x25,'WHINDEX');i('LDA',0x86,99);label('WHINDEX');emit('PSHS U',0x34,0x40);z('CLRB',0x5f);label('WHDIV');i('CMPA',0x81,10);br('BLO',0x25,'WHDIGITS');i('SUBA',0x80,10);z('INCB',0x5c);br('BRA',0x20,'WHDIV');label('WHDIGITS');emit('PSHS A',0x34,2);emit('TFR B,A',0x1f,0x98);i('LDB',0xc6,5);z('MUL',0x3d);immw('LDU',0xce,'WAVENUMBERS');idx('LEAU D,U',0x33,0xcb);emit('PULS A',0x35,2);i('LDB',0xc6,5);z('MUL',0x3d);immw('LDX',0x8e,'WAVENUMBERS');idx('LEAX D,X',0x30,0x8b);ldy('WAVEBUF');idx('LEAY 10,Y',0x31,0x2a)
for k in range(5):
 idx('LDA ,U+',0xa6,0xc0);z('ASLA',0x48);z('ASLA',0x48);z('ASLA',0x48);z('ASLA',0x48);idx('ORA ,X+',0xaa,0x80);z('CLRB',0x5f);z('LSRA',0x44);z('RORB',0x56);z('LSRA',0x44);z('RORB',0x56);emit('STB 16,Y',0xe7,0xa8,16);idx('STA ,Y+',0xa7,0xa0)
emit('PULS U',0x35,0x40);immw('LDX',0x8e,0xbe18);i('LDA',0x86,0x7f);idx('STA ,X',0xa7,0x84);ldy('WAVEBUF');call('RAWUPLOAD');idx('LEAX 1,X',0x30,1);i('LDA',0x86,0x75);idx('STA ,X',0xa7,0x84);call('RAWUPLOAD');call('HUDFRAME');z('RTS',0x39)
# Divider only in non-score, non-radar cells. The other 21 cells own their glyph.
label('HUDFRAME');immw('LDX',0x8e,0xbe25);i('LDA',0x86,0x5f);idx('STA ,X',0xa7,0x84);ldy('HUDLINE');call('RAWUPLOAD');i('LDA',0x86,0x5f);label('HFLINE');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,0xbe28);br('BNE',0x26,'HFLINE');immw('LDX',0x8e,0xbe38);label('HFLINE2');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,0xbe40);br('BNE',0x26,'HFLINE2');z('RTS',0x39)
data('HUDLINE',[0]*6+[255]+[0]*9)
data('WAVEBUF',[0]*4+[0x11,0x11,0x15,0x15,0x0a]+[0]*23)
data('WAVENUMBERS',[int(tinyfont[str(k)][y],2) for k in range(10) for y in range(5)])
# Native pixel patterns sampled from supplied Defender sprite sheet.
arcfont={'0': ['11111', '10011', '10011', '10011', '10011', '10011', '11111', '00000'], '1': ['00111', '01111', '11011', '00011', '00011', '00011', '00011', '00000'], '2': ['11111', '10011', '00011', '00110', '01000', '10000', '11111', '00000'], '3': ['11111', '00011', '00011', '01111', '00011', '00011', '11111', '00000'], '4': ['00111', '01011', '10011', '11111', '00011', '00011', '00011', '00000'], '5': ['11111', '11000', '11000', '11111', '00001', '00001', '11111', '00000'], '6': ['11111', '11000', '11000', '11111', '11001', '11001', '11111', '00000'], '7': ['11111', '00011', '00011', '00110', '01100', '11000', '11000', '00000'], '8': ['11111', '11001', '11001', '01110', '11001', '11001', '11111', '00000'], '9': ['11111', '11001', '11001', '11111', '00001', '00001', '11111', '00000'], 'A': ['11111', '10011', '10011', '11111', '10011', '10011', '10011', '00000'], 'B': ['11111', '10011', '10011', '11111', '10011', '10011', '11111', '00000'], 'C': ['11111', '11000', '11000', '11000', '11000', '11000', '11111', '00000'], 'D': ['11110', '10011', '10011', '10011', '10011', '10011', '11110', '00000'], 'E': ['11111', '11000', '11000', '11110', '11000', '11000', '11111', '00000'], 'F': ['11111', '11000', '11000', '11110', '11000', '11000', '11000', '00000'], 'G': ['11111', '11000', '11000', '11011', '11001', '11001', '11111', '00000'], 'H': ['11001', '11001', '11001', '11111', '11001', '11001', '11001', '00000'], 'I': ['11000', '11000', '11000', '11000', '11000', '11000', '11000', '00000'], 'J': ['00011', '00011', '00011', '00011', '00011', '10011', '11111', '00000'], 'K': ['10001', '10010', '10100', '11100', '10100', '10010', '10001', '00000'], 'L': ['11000', '11000', '11000', '11000', '11000', '11000', '11111', '00000'], 'M': ['1111111', '1101011', '1101011', '1101011', '1100011', '1100011', '1100011', '0000000'], 'N': ['11111', '11001', '11001', '11001', '11001', '11001', '11001', '00000'], 'O': ['11111', '11001', '11001', '11001', '11001', '11001', '11111', '00000'], 'P': ['11111', '11001', '11001', '11111', '11000', '11000', '11000', '00000'], 'Q': ['11111', '11001', '11001', '11001', '11001', '11011', '11111', '00010'], 'R': ['11111', '11001', '11001', '11111', '11010', '11001', '11001', '00000'], 'S': ['11111', '11000', '11000', '11111', '00011', '00011', '11111', '00000'], 'T': ['111111', '001100', '001100', '001100', '001100', '001100', '001100', '000000'], 'U': ['11001', '11001', '11001', '11001', '11001', '11001', '11111', '00000'], 'V': ['10001', '10001', '10001', '10001', '10001', '01010', '00100', '00000'], 'W': ['110101', '110101', '110101', '110101', '110101', '110101', '001010', '000000'], 'X': ['10001', '10001', '01010', '00100', '01010', '10001', '10001', '00000'], 'Y': ['10001', '10001', '01010', '00100', '00100', '00100', '00100', '00000'], 'Z': ['11111', '00010', '00100', '01000', '10000', '10000', '11111', '00000']}
arcchars='0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';arccodes={ch:0x21+k for k,ch in enumerate(arcchars)};arccodes[' ']=0x20
arcudg=[]
for ch in arcchars:
 r=arcfont[ch];w=len(r[0]);off=(8-w)//2
 arcudg.extend([0]*4+[int(row,2)<<(8-w-off) for row in r]+[0]*4)
# Native gameplay humanoid: 3x8, centered in a single 8x16 UDG.
arc_human=[0]*4+[v>>2 for v in human_art]+[0]*4
arcudg.extend(arc_human);arc_human_code=0x21+len(arcchars)
def ws_text(t):return [arccodes[ch] for ch in t]+[255]
label('WSCLEAR');immw('LDX',0x8e,0xbe00);i('LDA',0x86,32);label('WSCLRLOOP');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,0xc000);br('BNE',0x26,'WSCLRLOOP');z('RTS',0x39)
# Draw fixed title once, no gameplay rendering while summary active.
label('WSLOADFONT');immw('LDX',0x8e,0xbfff);ldy('ARCUDGS');sty_dp('BXPTR');i('LDA',0x86,0x21);d('STA',0x97,'COLCNT');label('WSUPLOAD');ldy_dp('BXPTR');immw('LDX',0x8e,'BUFFER');z('CLRA',0x4f);idx('STA ,X+',0xa7,0x80);idx('STA ,X+',0xa7,0x80);idx('STA ,X+',0xa7,0x80);idx('STA ,X+',0xa7,0x80);i('LDB',0xc6,8);label('WSUNPACK');idx('LDA ,Y+',0xa6,0xa0);idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'WSUNPACK');z('CLRA',0x4f);idx('STA ,X+',0xa7,0x80);idx('STA ,X+',0xa7,0x80);idx('STA ,X+',0xa7,0x80);idx('STA ,X+',0xa7,0x80);sty_dp('BXPTR');immw('LDX',0x8e,0xbfff);d('LDA',0x96,'COLCNT');idx('STA ,X',0xa7,0x84);ldy('BUFFER');call('RAWUPLOAD');d('INC',0x0c,'COLCNT');d('LDA',0x96,'COLCNT');i('CMPA',0x81,arc_human_code);br('BNE',0x26,'WSUPLOAD');idx('STA ,X',0xa7,0x84);ldy('ARCUHUM');call('RAWUPLOAD');i('LDA',0x86,32);idx('STA ,X',0xa7,0x84);z('RTS',0x39)
label('WAVESUMMARY');d('LDA',0x96,'WAVETIME');i('CMPA',0x81,1);br('BEQ',0x27,'WSFIRST');ext('JMP',0x7e,'WSCOUNT');label('WSFIRST');call('WSCLEAR');call('WSLOADFONT')
# Center the title based on decimal wave number width. Decimal conversion uses subtraction.
d('LDA',0x96,'WAVE');z('CLRB',0x5f);label('WS100');i('CMPA',0x81,100);br('BLO',0x25,'WS100END');i('SUBA',0x80,100);z('INCB',0x5c);br('BRA',0x20,'WS100');label('WS100END');d('STB',0xd7,'HUDCOUNT');z('CLRB',0x5f);label('WS10');i('CMPA',0x81,10);br('BLO',0x25,'WS10END');i('SUBA',0x80,10);z('INCB',0x5c);br('BRA',0x20,'WS10');label('WS10END');d('STB',0xd7,'HUDDIGIT');d('STA',0x97,'HUDROW');immw('LDX',0x8e,0xbe8a);d('TST',0x0d,'HUDCOUNT');br('BEQ',0x27,'WSNOT100');idx('LEAX -1,X',0x30,0x1f);label('WSNOT100');ldy('WSHEAD');call('WSROW');d('LDA',0x96,'HUDCOUNT');br('BEQ',0x27,'WSNOHUNDRED');call('WSDIGIT');label('WSNOHUNDRED');d('LDA',0x96,'HUDCOUNT');d('ORA',0x9a,'HUDDIGIT');br('BEQ',0x27,'WSNOTENS');d('LDA',0x96,'HUDDIGIT');call('WSDIGIT');label('WSNOTENS');d('LDA',0x96,'HUDROW');call('WSDIGIT')
immw('LDX',0x8e,0xbeac);ldy('WSCOMPLETE');call('WSROW');immw('LDX',0x8e,0xbf0b);ldy('WSBONUS');call('WSROW');d('LDA',0x96,'WAVE');i('CMPA',0x81,5);br('BLS',0x23,'WSRATE');i('LDA',0x86,5);label('WSRATE');call('WSDIGIT');z('CLRA',0x4f);call('WSDIGIT');z('CLRA',0x4f);call('WSDIGIT');immw('LDX',0x8e,0xbf2c);ldy('WSHUMANS');call('WSROW');z('CLRA',0x4f);call('WSDIGIT');z('CLRA',0x4f);call('WSDIGIT');d('CLR',0x0f,'BONUSCOUNT');z('RTS',0x39)
# Reveal one human every 12 ticks; explicit decimal count, only changed screen cells.
label('WSCOUNT');d('LDA',0x96,'BONUSCOUNT');d('CMPA',0x91,'HUMLEFT');br('BHS',0x24,'WSCEND');z('INCA',0x4c);i('LDB',0xc6,3);z('MUL',0x3d);d('CMPB',0xd1,'WAVETIME');br('BNE',0x26,'WSCEND');d('LDB',0xd6,'BONUSCOUNT');z('ASLB',0x58);immw('LDX',0x8e,0xbf47);z('ABX',0x3a);i('LDA',0x86,arc_human_code);idx('STA ,X',0xa7,0x84);d('INC',0x0c,'BONUSCOUNT');immw('LDX',0x8e,0xbf33);d('LDA',0x96,'BONUSCOUNT');i('CMPA',0x81,10);br('BLO',0x25,'WSCONE');i('LDA',0x86,1);call('WSDIGIT');z('CLRA',0x4f);br('BRA',0x20,'WSCUNIT');label('WSCONE');idx('LEAX 1,X',0x30,1);label('WSCUNIT');call('WSDIGIT');label('WSCEND');z('RTS',0x39)
label('WSDIGIT');i('ADDA',0x8b,0x21);label('WSGLYPH');idx('STA ,X+',0xa7,0x80);z('RTS',0x39)
label('WSROW');idx('LDA ,Y+',0xa6,0xa0);i('CMPA',0x81,255);br('BEQ',0x27,'WSROWEND');call('WSGLYPH');br('BRA',0x20,'WSROW');label('WSROWEND');z('RTS',0x39)
# Dedicated hold loop; 1800 delay iterations per tick, rather than a fast empty frame.
label('WSPAUSE');call('WAVECHECK');d('TST',0x0d,'WAVETIME');br('BNE',0x26,'WSENTER');call('WSRESTORE');ext('JMP',0x7e,'MAINRENDER');label('WSENTER');call('WAVESUMMARY');emit('LDY #$1388',0x10,0x8e,0x13,0x88);label('WSWAIT');idx('LEAY -1,Y',0x31,0x3f);br('BNE',0x26,'WSWAIT');ext('JMP',0x7e,'MAIN')
# Clear the page before restoring PCG bank, invalidate every cache of old glyph data.
label('WSRESTORE');call('WSCLEAR');call('TERRINIT');call('RADARINIT');call('SHIPINIT');call('OVINIT');immw('LDX',0x8e,'TRMAP');z('CLRA',0x4f);label('WSTRMAP');idx('STA ,X+',0xa7,0x80);z('INCA',0x4c);i('CMPA',0x81,0x21);br('BLO',0x25,'WSTRMAP');label('WSTRIDENT');idx('STA ,X+',0xa7,0x80);z('INCA',0x4c);i('CMPA',0x81,0x5a);br('BLO',0x25,'WSTRIDENT');z('CLRA',0x4f);label('WSTRTAIL');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,'TNEED');br('BNE',0x26,'WSTRTAIL');
for n in ['OLDVALID','LASOLD','LASOLDLO','LASACTIVE','BXCOUNT','BONUSTTL','HBT','KEYS','BOMBACT']:d('CLR',0x0f,n)
i('LDA',0x86,255);d('STA',0x97,'LASTCAM');call('LIFEHUD');call('WAVEHUD');call('RADAR');z('RTS',0x39)
data('ARCUDGS',[arcudg[k*16+4+r] for k in range(36) for r in range(8)]);data('ARCUHUM',arc_human);data('WSHEAD',ws_text('ATTACK WAVE '));data('WSCOMPLETE',ws_text('COMPLETED'));data('WSBONUS',ws_text('BONUS X '));data('WSHUMANS',ws_text('HUMANS '))
# H: one random jump per press, 1/8 chance of losing ship, otherwise camera changes.
label('HYPERSPACE');d('LDA',0x96,'KEYS');i('BITA',0x85,128);br('BNE',0x26,'HYPRESS');d('CLR',0x0f,'HYPERLATCH');z('RTS',0x39);label('HYPRESS');d('TST',0x0d,'HYPERLATCH');br('BNE',0x26,'HYEND');d('INC',0x0c,'HYPERLATCH');d('TST',0x0d,'DEATH');br('BNE',0x26,'HYEND');call('RANDOM8');i('ANDA',0x84,7);br('BNE',0x26,'HYSAFE');d('CLR',0x0f,'SHOTCOOL');ext('JMP',0x7e,'PLAYERHIT');label('HYSAFE');emit('PSHS A',0x34,2);call('RANDOM8');emit('TFR A,B',0x1f,0x89);emit('PULS A',0x35,2);st('CAM');call('RANDOM8');i('ANDA',0x84,127);i('ADDA',0x8b,48);d('STA',0x97,'YP');d('CLR',0x0f,'VEL');d('CLR',0x0f,'FRAC');d('CLR',0x0f,'LASACTIVE');i('LDA',0x86,32);d('STA',0x97,'SHOTCOOL');call('WHITEFLASH');label('HYEND');z('RTS',0x39)
# Freeze after final explosion. Overwrite now-unused terrain glyphs for clear GAME OVER.
label('OVERGATE');d('TST',0x0d,'LIVES');br('BNE',0x26,'OGEND');d('LDA',0x96,'DEATH');i('CMPA',0x81,31);br('BLO',0x25,'OGEND');d('TST',0x0d,'GAMEOVER');br('BNE',0x26,'OGWAIT');d('INC',0x0c,'GAMEOVER');call('BXERASE');call('SCOREHUD');immw('LDX',0x8e,0xbe40);i('LDA',0x86,32);label('OGCLEAR');idx('STA ,X+',0xa7,0x80);immw('CMPX',0x8c,0xc000);br('BNE',0x26,'OGCLEAR');call('WSLOADFONT');call('HIGHSCORE')
label('OGWAIT');call('RESTARTCHECK');call('DELAY');emit('PULS X',0x35,0x10);ext('JMP',0x7e,'MAIN');label('OGEND');z('RTS',0x39)
data('OVERMSG',ws_text('GAME OVER'))

lander_rows=['001111100','011010110','011010110','001111100','001010100','010010010','100010001']
lander_art=[int(r,2)<<7 for r in lander_rows]
data('EART',b''.join((v>>shift).to_bytes(2,'big') for shift in range(8) for v in lander_art))
mutant_rows=['001111100','011000110','011000110','001111100','001010100','010010010','100010001']
mutant_art=[int(r,2)<<7 for r in mutant_rows]
data('MART',b''.join((v>>shift).to_bytes(2,'big') for shift in range(8) for v in mutant_art))
bomber_rows=['011111','100001','101101','101101','100001','111110','000000'];bomber_art=[int(r,2)<<10 for r in bomber_rows];data('BOMBERART',b''.join((v>>shift).to_bytes(2,'big') for shift in range(8) for v in bomber_art))
alien_rows=[['001110000','011111000','110101100','111111100','110101100','011111000','001110000'],['000000000','001010000','011111000','001110000','010001000','000000000','000000000'],['000111000','001111100','111111111','010111010','000000000','000000000','000000000']]
extra_art=[[int(r,2)<<7 for r in rows] for rows in alien_rows]
for n,art in zip(('PODART','SWARMART','BAITERART'),extra_art):data(n,b''.join((v>>shift).to_bytes(2,'big') for shift in range(8) for v in art))
label('ARTPTRS')
for n in ('EART','MART','BOMBERART','PODART','SWARMART','BAITERART'):fix.append((len(b),n,2,False));emit('FDB '+n,0,0)
data('ENEMYPOINTS',[15,15,25,100,15,20])
burst_frames=[]
for spacing in [2,3,4,5,7,9,11,13,15,17,19,21,23,25,27]:
 pts=[((x//2-2)*spacing+x%2,(y//2-1)*spacing+y%2) for y,row in enumerate(lander_rows) for x,p in enumerate(row) if p=='1']
 assert len(pts)==29
 assert max(len({((x+a)%256//8,(y+b)//16) for x,y in pts}) for a in range(8) for b in range(16))<=21
 burst_frames.append(pts)
data('BXFRAMES',[v&255 for pts in burst_frames for p in pts for v in p])
# V020 extra human rescue bookkeeping, shared overlay rendering.
data('EXTRACARRY',[0]*11)
label('EXRESET');immw('LDX',0x8e,'EXTRACARRY');z('CLRA',0x4f)
for k in range(11):idx(f'STA {k},X',0xa7,k)
d('CLR',0x0f,'EXCOUNT');z('RTS',0x39)
label('EXDELIVER');d('TST',0x0d,'EXCOUNT');br('BNE',0x26,'EXDGO');z('RTS',0x39);label('EXDGO');i('LDA',0x86,1);d('STA',0x97,'EXID');i('LDA',0x86,10);d('STA',0x97,'HBOFF');label('EXDLOOP');immw('LDX',0x8e,'EXTRACARRY');d('LDA',0x96,'EXID');idx('LDB A,X',0xe6,0x86);br('BEQ',0x27,'EXDNEXT');z('CLRB',0x5f);idx('STB A,X',0xe7,0x86);player();z('CLRA',0x4f) if False else None;d('ADDB',0xdb,'HBOFF');br('BCC',0x24,'EXDXOK');z('INCA',0x4c);label('EXDXOK');wrap();st('HPOS');d('LDA',0x96,'EXID');call('HPLACE');d('INC',0x0c,'RESCUES');i('LDA',0x86,50);call('ADDSCORE');call('BONUSLAND');d('LDA',0x96,'HBOFF');i('ADDA',0x8b,4);d('STA',0x97,'HBOFF');label('EXDNEXT');d('INC',0x0c,'EXID');d('LDA',0x96,'EXID');i('CMPA',0x81,11);br('BLO',0x25,'EXDLOOP');d('CLR',0x0f,'EXCOUNT');z('RTS',0x39)
label('EXDEATH');d('TST',0x0d,'EXCOUNT');br('BNE',0x26,'EXKGO');z('RTS',0x39);label('EXKGO');i('LDA',0x86,1);d('STA',0x97,'EXID');label('EXKLOOP');immw('LDX',0x8e,'EXTRACARRY');d('LDA',0x96,'EXID');idx('LDB A,X',0xe6,0x86);br('BEQ',0x27,'EXKNEXT');call('HLOSE');label('EXKNEXT');d('INC',0x0c,'EXID');d('LDA',0x96,'EXID');i('CMPA',0x81,11);br('BLO',0x25,'EXKLOOP');ext('JMP',0x7e,'EXRESET')
label('EXDRAW');d('TST',0x0d,'EXCOUNT');br('BNE',0x26,'EXDRAWGO');z('RTS',0x39);label('EXDRAWGO');i('LDA',0x86,1);d('STA',0x97,'EXID');i('LDA',0x86,10);d('STA',0x97,'HBOFF');label('EXDRAWLOOP');immw('LDX',0x8e,'EXTRACARRY');d('LDA',0x96,'EXID');idx('LDB A,X',0xe6,0x86);br('BEQ',0x27,'EXDRAWNEXT');d('STA',0x97,'FALLID');player();d('ADDB',0xdb,'HBOFF');br('BCC',0x24,'EXDRAWX');z('INCA',0x4c);label('EXDRAWX');wrap();st('FX');d('LDA',0x96,'YP');i('ADDA',0x8b,6);br('BCS',0x25,'EXDRAWNEXT');d('STA',0x97,'FY');call('FDRAW');d('LDA',0x96,'HBOFF');i('ADDA',0x8b,4);d('STA',0x97,'HBOFF');label('EXDRAWNEXT');d('INC',0x0c,'EXID');d('LDA',0x96,'EXID');i('CMPA',0x81,11);br('BLO',0x25,'EXDRAWLOOP');z('RTS',0x39)
# Human particle burst: four expanding diagonal pixels, short lifetime, no score.
label('HUMBURSTON');i('LDA',0x86,8);d('STA',0x97,'HBT');z('RTS',0x39)
label('HUMBURST');d('TST',0x0d,'HBT');br('BNE',0x26,'HBGO');z('RTS',0x39);label('HBGO');d('DEC',0x0a,'HBT');br('BNE',0x26,'HBLIVE');z('RTS',0x39);label('HBLIVE');i('LDA',0x86,8);d('SUBA',0x90,'HBT');z('LSRA',0x44);z('INCA',0x4c);d('STA',0x97,'HBOFF')
for k,(dx,dy) in enumerate([(-1,-1),(1,-1),(-1,1),(1,1)]):
 ld('HBX');minus('CAM');wrap();d('SUBB' if dx<0 else 'ADDB',0xd0 if dx<0 else 0xdb,'HBOFF');br('BCS',0x25,'HBNO'+str(k));i('CMPA',0x81,0);br('BNE',0x26,'HBNO'+str(k));d('STB',0xd7,'BXX');d('LDA',0x96,'HBY');d('SUBA' if dy<0 else 'ADDA',0x90 if dy<0 else 0x9b,'HBOFF');br('BCS',0x25,'HBNO'+str(k));i('CMPA',0x81,32);br('BLO',0x25,'HBNO'+str(k));d('STA',0x97,'BYY');call('BXPIX');label('HBNO'+str(k))
i('LDA',0x86,255);ext('STA',0xb7,0xe600);z('RTS',0x39)

label('DELAY');emit('LDY #$0040',0x10,0x8e,0,0x40);label('WAIT');idx('LEAY -1,Y',0x31,0x3f);br('BNE',0x26,'WAIT');z('RTS',0x39)
# user supplied pixel silhouette, cropped to 15x6, points left.
hull=[{11,12},{10,11,12,13},{9,10,11,12,13,14},({3}|set(range(5,14))),set(range(15)),set(range(7,13))]
# check original bounds: y2 x14..17 -> x10..13, y3 x13..18 -> x9..14, y4 x7..17 -> x3..13.
# Exhaust is a temporary 5-row-high pattern, extends up to 9 pixels to right of left hull.
idle=[['001000000','011000000','010100000','011000000','001000000'],['001000000','010000000','011100000','010000000','001000000'],['001000000','010100000','011000000','010100000','001000000'],['001000000','011000000','010000000','011000000','001000000']]
thrust=[['001010000','011101000','011011011','011100100','001010000'],['001100000','011010100','010101010','011011000','001100000'],['001000000','011101010','011010101','010110000','001000000'],['001010000','010101000','011101011','011100100','001000000']]
def pack(rows,rev=False):
 return bytes(v for row in rows for v in sum(1<<(23-(23-x if rev else x)) for x in row).to_bytes(3,'big'))
data('HULL_L',pack(hull));data('HULL_R',pack(hull,True))
for rev,suff in [(False,'L'),(True,'R')]:
 for name,frames in [('IDLE',idle),('THRUST',thrust)]:
  out=b''.join(pack([set()]+[{15+x for x,p in enumerate(r) if p=='1'} for r in frame],rev) for frame in frames)
  assert len(out)==72;data(name+'_'+suff,out)
# Precomposed 24-byte ship raster per horizontal alignment.
shipframes=bytearray()
for face in range(2):
 for frames in (idle,thrust):
  for frame in frames:
   rows=[hull[0]]+[hull[y+1]|{15+x for x,p in enumerate(r) if p=='1'} for y,r in enumerate(frame)]
   for shift in range(8):
    for row in rows:
     val=sum(1<<(31-(23-x if face else x)-shift) for x in row);shipframes+=val.to_bytes(4,'big')
assert len(shipframes)==3072
data('SHIPFRAMES',shipframes)
# Terrain atlas: all pixel alignments of a periodic 128-pixel landscape.
heights=[]; height=250
for count,slope in [(24,-1),(4,0),(12,1),(8,-1),(20,1),(8,0),(16,-1),(16,1),(20,0)]:
 for _ in range(count):heights.append(height);height+=slope
assert len(heights)==128 and height==250
atlas={bytes(16):0x20}; maps=[]
for row in [14,15]:
 codes=[]
 for x in range(128):
  glyph=bytes(sum(128>>i for i in range(8) if heights[(x+i)%128]==y) for y in range(row*16,row*16+16))
  if glyph not in atlas:atlas[glyph]=0x20+len(atlas)
  codes.append(atlas[glyph])
 maps.append(codes)
assert len(atlas)==88 and max(atlas.values())==0x77
for r,codes in enumerate(maps):data('TERRMAP'+str(r),codes+codes[:7])
import random
rngworld=random.Random(6809);world=[]
while len(world)<1900:world+=rngworld.choice([heights[:68],heights[76:108]])+[250]*rngworld.randrange(12,65)
world=(world+[250]*2048)[:2048]
lookup={tuple((heights*2)[i:i+15]):i for i in range(128)}
blocks=[lookup[tuple((world*2)[i:i+15])] for i in range(0,2048,8)]
data('WORLDBLOCKS',blocks+blocks[:32]);data('PATROLHEIGHT',[sum(world[x:x+8])//8-50 for x in range(0,2048,8)])
 # V019 computes virtual tile codes from WORLDBLOCKS and TERRMAP at runtime.
# Verify all 2048 camera positions, 32 columns, both rows against the world height map.
for cam in range(2048):
 for col in range(32):
  start=(cam+8*col)&2047;phase=(blocks[start//8]+(start&7))&127
  assert tuple((world*2)[start:start+8])==tuple((heights*2)[phase:phase+8])
print('2048 world camera positions x 32 columns: terrain reference and seam pass')
# Store pre-inverted full scanlines to speed up the transient upload.
data('TERRGLYPHS',bytes(v^255 for glyph,code in atlas.items() if code!=0x20 for v in glyph))
data('TSPAN',[v for glyph,code in atlas.items() if code!=0x20 for v in (next(i for i,x in enumerate(glyph) if x),max(i for i,x in enumerate(glyph) if x))])
data('TVMAP',[0]*128);data('TRMAP',[0]*128);data('TNEED',[0]*128)
data('TGRID0',[0]*32);data('TGRID1',[0]*32);label('TGRID2');labels['TGRIDDELTA']=0xbfc0-labels['TGRID0'];data('TSCREEN',[0]*64);label('TSCREENEND')
# User's revised radar, supplied 9 Dec 2026. 1 lit pixel per column.
radheights='01210012100000121000001210000121000001000012100100000000000000001210000010000001000001210012100000001210000010001001210000000000'
assert len(radheights)==128
radphase=bytearray()
for shift in range(8):
 for tile in range(16):
  rows=[0,0,0]
  for px in range(8):rows[2-int(radheights[(tile*8+px+shift)&127])]|=128>>px
  radphase.extend(rows)
data('RADPHASE',radphase);data('RADBUF',[0]*256);data('RADOLD',[0]*256);label('RADOLDEND')
# Pixel art from Defender_Pegasus_Master_Graphics_Selected.svg.
hudlife=['0110000000','0111000000','1111111100','1111111111']
hudbomb=['101110','011111','101110']
hudfont=[r.split('/') for r in ['11111/10011/10011/10011/10011/10011/11111','00111/01111/11011/00011/00011/00011/00011','11111/10011/00011/00110/01000/10000/11111','11111/00011/00011/01111/00011/00011/11111','00111/01011/10011/11111/00011/00011/00011','11111/11000/11000/11111/00001/00001/11111','11111/11000/11000/11111/11001/11001/11111','11111/00011/00011/00110/01100/11000/11000','11111/11001/11001/01110/11001/11001/11111','11111/11001/11001/11111/00001/00001/11111']]
lifeart=[]
for count in range(4):
 tiles=bytearray(20)
 for k in range(count):
  for y,row in enumerate(hudlife):
   for x,p in enumerate(row):
    if p=='1':xx=x+12*k+1;tiles[(xx//8)*4+y]|=128>>(xx%8)
 lifeart.extend(tiles)
data('HUDLIFEART',lifeart);data('HUDFONT',[int(row,2)<<3 for digit in hudfont for row in digit]);bombart=[]
for count in range(4):
 tile=bytearray(16)
 for k in range(count):
  for y,row in enumerate(hudbomb):tile[5+4*k+y]=int(row,2)<<2
 bombart.extend(tile)
data('HUDBOMBART',bombart);data('HUDBUF',[0]*96);label('HUDBUFEND')

# Host reference: reconstruct all 128 full views, pixel-for-pixel.
reverse={c:g for g,c in atlas.items()}
for cam in range(128):
 for col in range(32):
  for r in range(2):
   glyph=reverse[maps[r][(cam+8*col)%128]]
   for sy,bits in enumerate(glyph):
    for px in range(8):assert bool(bits&(128>>px))==(heights[(cam+8*col+px)%128]==224+16*r+sy)
data('SHIPSHADOW',[0]*208);label('SHIPSHADOWEND');label('BUFFER');emit('RMB 128',*([0]*128))
# RMB raw assembler may not emit trailing zeros; use explicit bytes instead.
listing[-1]='        FCB '+','.join(['0']*128)
for off in (0,1,64,65):labels['EBUF'+str(off)]=labels['BUFFER']+off

# V0.21 title, high scores and planet breakup. Existing DP scratch variables are reused only outside gameplay.
label('BOOT');i('LDA',0x86,1);ext('STA',0xb7,'TITLEFLAG');ext('JMP',0x7e,'START')
data('TITLEFLAG',[0]);data('HISCORES',[0]*30);label('HISEND')
label('TITLE');ldy('TITLEPACK');i('LDA',0x86,33);d('STA',0x97,'COLCNT')
label('TIGLYPH');idx('LDD ,Y++',0xec,0xa1);d('STA',0x97,'S0');d('STB',0xd7,'S1');z('CLRA',0x4f);d('STA',0x97,'S2');i('LDB',0xc6,16);immw('LDX',0x8e,'BUFFER')
label('TISCAN');d('ASL',0x08,'S1');d('ROL',0x09,'S0');br('BCC',0x24,'TIOLD');idx('LDA ,Y+',0xa6,0xa0);d('STA',0x97,'S2');label('TIOLD');d('LDA',0x96,'S2');idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'TISCAN');sty_dp('BXPTR');immw('LDX',0x8e,0xbfff);d('LDA',0x96,'COLCNT');idx('STA ,X',0xa7,0x84);ldy('BUFFER');call('RAWUPLOAD');ldy_dp('BXPTR');d('INC',0x0c,'COLCNT');d('LDA',0x96,'COLCNT');i('CMPA',0x81,98);br('BNE',0x26,'TIGLYPH');i('LDA',0x86,32);idx('STA ,X',0xa7,0x84)
ldy('TITLEMAP');i('LDA',0x86,4);d('STA',0x97,'ROWCNT');label('TIROW');idx('LDX ,Y++',0xae,0xa1);idx('LDB ,Y+',0xe6,0xa0);label('TICELL');idx('LDA ,Y+',0xa6,0xa0);idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'TICELL');d('DEC',0x0a,'ROWCNT');br('BNE',0x26,'TIROW')
label('TIRELEASE');call('READKEYS');d('LDA',0x96,'KEYS');i('BITA',0x85,32);br('BNE',0x26,'TIRELEASE');label('TIPRESS');call('READKEYS');d('LDA',0x96,'KEYS');i('BITA',0x85,32);br('BEQ',0x27,'TIPRESS');z('RTS',0x39)
data('TITLEPACK',[123, 99, 1, 7, 15, 31, 62, 60, 62, 63, 61, 60, 127, 127, 224, 248, 252, 254, 62, 31, 15, 31, 62, 254, 252, 248, 224, 0, 127, 127, 3, 15, 31, 63, 62, 124, 127, 124, 62, 63, 31, 15, 3, 0, 127, 127, 192, 240, 248, 252, 124, 62, 254, 0, 124, 252, 248, 240, 192, 0, 127, 127, 7, 31, 63, 127, 124, 248, 240, 248, 124, 127, 63, 31, 7, 0, 123, 99, 128, 224, 240, 248, 125, 61, 125, 252, 188, 60, 127, 127, 15, 63, 127, 255, 249, 240, 224, 240, 249, 255, 127, 63, 15, 0, 59, 215, 193, 227, 243, 251, 121, 120, 248, 251, 249, 120, 0, 111, 239, 248, 252, 192, 224, 240, 248, 252, 62, 30, 254, 252, 240, 0, 64, 55, 240, 249, 127, 31, 6, 0, 113, 223, 241, 243, 247, 243, 241, 240, 230, 231, 131, 1, 0, 111, 239, 240, 248, 128, 192, 224, 240, 248, 124, 60, 252, 248, 224, 0, 0, 4, 31, 0, 4, 255, 0, 7, 248, 254, 255, 0, 4, 1, 0, 4, 225, 130, 4, 60, 0, 255, 0, 4, 241, 254, 4, 248, 124, 127, 63, 31, 7, 0, 255, 222, 4, 124, 248, 240, 224, 128, 0, 225, 0, 7, 252, 254, 255, 0, 4, 252, 0, 4, 63, 0, 7, 240, 252, 254, 0, 4, 3, 0, 4, 195, 0, 3, 192, 224, 128, 0, 31, 160, 16, 255, 224, 255, 187, 115, 255, 127, 31, 15, 7, 15, 31, 127, 255, 254, 248, 232, 92, 129, 193, 225, 241, 225, 193, 129, 1, 168, 80, 255, 252, 255, 252, 255, 168, 80, 255, 0, 255, 0, 255, 168, 80, 225, 1, 129, 1, 241, 164, 32, 255, 252, 255, 252, 164, 32, 255, 0, 255, 0, 164, 32, 241, 1, 193, 1, 129, 128, 255, 253, 252, 254, 127, 129, 193, 225, 241, 249, 253, 255, 127, 63, 31, 15, 7, 3, 1, 128, 0, 252, 128, 0, 63, 160, 16, 255, 192, 255, 155, 103, 255, 63, 31, 15, 31, 63, 255, 254, 252, 240, 232, 88, 3, 131, 195, 227, 195, 131, 3, 168, 80, 255, 248, 255, 248, 255, 160, 16, 195, 3, 227, 196, 96, 255, 252, 255, 253, 252, 236, 223, 255, 31, 15, 31, 255, 254, 255, 127, 63, 31, 15, 7, 134, 191, 240, 224, 192, 0, 128, 192, 224, 240, 248, 252, 13, 144, 249, 201, 249, 193, 0, 13, 208, 243, 147, 243, 163, 147, 0, 13, 176, 231, 6, 199, 0, 231, 0, 13, 176, 207, 12, 207, 193, 207, 0, 13, 16, 128, 0, 128, 0, 13, 144, 124, 96, 120, 96, 0, 13, 208, 207, 204, 207, 205, 204, 0, 13, 240, 159, 152, 158, 24, 152, 159, 0, 12, 16, 252, 48, 0, 12, 48, 248, 200, 248, 0, 13, 176, 7, 6, 7, 0, 7, 0, 13, 16, 207, 3, 195, 0, 13, 144, 207, 9, 15, 9, 0, 13, 208, 159, 153, 159, 154, 153, 0, 12, 16, 63, 12, 0]);data('TITLEMAP',[190, 170, 12, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 190, 195, 26, 45, 46, 47, 48, 46, 46, 49, 50, 46, 51, 46, 52, 53, 54, 48, 55, 56, 46, 57, 58, 46, 46, 59, 46, 46, 60, 190, 227, 26, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 65, 66, 67, 71, 72, 73, 74, 75, 76, 77, 78, 66, 79, 80, 81, 82, 191, 104, 16, 83, 84, 85, 86, 87, 88, 89, 90, 32, 91, 92, 93, 94, 95, 96, 97])
# Insert decimal score into descending top five. Equal scores may coexist; zero never displaces a positive score.
label('HIGHSCORE');immw('LDX',0x8e,'HISCORES');label('HSCAND');d('STX',0x9f,'BXPTR');ldy('SCOREDIGITS');i('LDB',0xc6,6);label('HSCMP');idx('LDA ,Y+',0xa6,0xa0);idx('CMPA ,X+',0xa1,0x80);br('BHI',0x22,'HSINSERT');br('BLO',0x25,'HSNEXT');z('DECB',0x5a);br('BNE',0x26,'HSCMP');label('HSNEXT');d('LDX',0x9e,'BXPTR');idx('LEAX 6,X',0x30,6);immw('CMPX',0x8c,'HISEND');br('BNE',0x26,'HSCAND');br('BRA',0x20,'HSDRAW')
label('HSINSERT');immw('LDX',0x8e,'HISEND');idx('LEAX -6,X',0x30,0x1a);ldy('HISEND');label('HSSHIFT');d('CMPX',0x9c,'BXPTR');br('BEQ',0x27,'HSCOPY');idx('LDA ,-X',0xa6,0x82);idx('STA ,-Y',0xa7,0xa2);br('BRA',0x20,'HSSHIFT');label('HSCOPY');ldy('SCOREDIGITS');i('LDB',0xc6,6);label('HSCP');idx('LDA ,Y+',0xa6,0xa0);idx('STA ,X+',0xa7,0x80);z('DECB',0x5a);br('BNE',0x26,'HSCP')
label('HSDRAW');immw('LDX',0x8e,0xbfff);i('LDA',0x86,0x46);idx('STA ,X',0xa7,0x84);ldy('HSAPOS');call('RAWUPLOAD');i('LDA',0x86,32);idx('STA ,X',0xa7,0x84)
immw('LDX',0x8e,0xbe6c);ldy('OVERMSG');call('WSROW');immw('LDX',0x8e,0xbea8);ldy('HSHEAD');call('WSROW');immw('LDU',0xce,'HISCORES');immw('LDX',0x8e,0xbeea);i('LDA',0x86,1);d('STA',0x97,'HUDCOUNT');label('HSROW');d('LDA',0x96,'HUDCOUNT');call('WSDIGIT');idx('LEAX 4,X',0x30,4);i('LDB',0xc6,6);label('HSDIG');idx('LDA ,U+',0xa6,0xc0);call('WSDIGIT');z('DECB',0x5a);br('BNE',0x26,'HSDIG');emit('LEAX 21,X',0x30,0x88,21);d('INC',0x0c,'HUDCOUNT');d('LDA',0x96,'HUDCOUNT');i('CMPA',0x81,6);br('BNE',0x26,'HSROW');immw('LDX',0x8e,0xbfc7);ldy('HSPROMPT');ext('JMP',0x7e,'WSROW')
data('HSAPOS',[0]*4+[0x18,0x18,0x10]+[0]*9);data('HSHEAD',ws_text('TODAY S GREATEST')[:5]+[0x46]+ws_text('S GREATEST'));data('HSPROMPT',ws_text('PRESS FIRE TO START'))
labels['OVSHADOWBASE']=labels['OVSHADOW']-30*16;labels['EBUFEND']=labels['BUFFER']+128;labels['TGRIDDELTA']=(0xbfc0-labels['TGRID0'])&65535;labels['LASOLDLO']=labels['LASOLD']+1;labels['LAS2OLDLO']=labels['LAS2OLD']+1;labels['TSCREENDIFF']=(labels['TSCREEN']-0xbfc0)&65535
for at,n,size,relative in fix:
 v=labels[n]
 if relative:
  v-=BASE+at+1;assert -128<=v<=127,(n,v)
 elif size==1:assert v>>8==0x50,(n,hex(v))
 b[at:at+size]=(v&((1<<(8*size))-1)).to_bytes(size,'big')
assert BASE+len(b)<=0xbbc0,hex(BASE+len(b)) # 512-byte flash stack plus headroom
(P/'defender_v022j_x_test.bin').write_bytes(b)
(P/'defender_v022j_x_test.asm').write_text('; Defender graphics test V0.22j X DEBUG; direct Pegasus hardware, based on supplied SI source.\n        ORG $5000\n        SETDP $50\n'+'\n'.join(listing)+'\nOVSHADOWBASE EQU OVSHADOW-480\nTGRIDDELTA EQU $BFC0-TGRID0\nLAS2OLDLO EQU LAS2OLD+1\nSCORETENS EQU SCOREDIGITS+4\nSCORE10K EQU SCOREDIGITS+1\nEBUF0 EQU BUFFER\nEBUF1 EQU BUFFER+1\nEBUF64 EQU BUFFER+64\nEBUF65 EQU BUFFER+65\nEBUFEND EQU BUFFER+128\n        END BOOT\n')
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
for x in range(80,161):
 for y in range(16,251):
  for face in (0,1):
   col=(x-9*face)//8; row=y//16
   assert 0<=col<=27 and 1<=row<=15 and 0xbe00+min(row+1,15)*32+col+3<0xc000
print(f'{len(b)} bytes, ${BASE:04X}-${BASE+len(b)-1:04X}; 2048 geometry cases pass; screen footprint bounds pass')
print('Labels:',labels)

# Destination pointer traversal and mapped PCG write addresses, all allowed positions.
for x in range(80,161):
 for y in range(16,251):
  for face in (0,1):
   base=0xbe00+(y//16)*32+(x-9*face)//8
   cell=base; buf=0
   for code in range(1,5 if y//16==15 else 9):
    off=((code-1)//4)*32+(code-1)%4
    assert cell==base+off and 0xbe00<=cell<0xc000
    assert 0xe200<=cell+0x2400<0xe400
    assert buf==((code-1)//4)*64+(code-1)%4
    assert buf+15*4<128
    cell+=1+(28 if code==4 else 0)
    buf+=1+(60 if code==4 else 0)
print('38,070 position/direction cases: all eight upload destinations and buffer indices pass')
# Verify signed fixed-point camera arithmetic across every valid state.
for v in range(-16,17):
 for f in range(4):
  for cam in range(256):
   total=(v+f)&255; signed=total if total<128 else total-256
   newcam=(cam+(signed>>2))&255; newfrac=total&3
   assert (newcam*4+newfrac)%1024==(cam*4+f+v)%1024
print('Original fractional camera arithmetic reference passes')

# Verify keyboard scan constants against MAME Pegasus matrix (active low,
# low nibble shifted to PB4..7 when control bit 3 is set).
key_matrix={'K':(1,0x40),'L':(0,0x40),'Q':(5,0x02),'A':(6,0x02),'SPACE':(6,0x10),'M':(5,0x20),'H':(3,0x40)}
scan=[(0xfd,2,0x40,17),(0xfe,2,0x40,18),(0xdf,0x0a,0x20,4),(0xbf,0x0a,0x20,8),(0xbf,2,0x10,32),(0xdf,2,0x20,64),(0xf7,2,0x40,128)]
import itertools
for flags in itertools.product([0,1],repeat=7):
 ports=[255]*8;expected=0
 for (row,mask),flag,(_,_,_,bit) in zip(key_matrix.values(),flags,scan):
  if flag:ports[row]&=~mask;expected|=bit
 result=0
 for pa,pb,mask,bit in scan:
  read=255
  for row in range(8):
   if not pa&(1<<row):read&=ports[row]
  if pb&8:read=(read<<4)&255
  if not read&mask:result|=bit
 assert expected==result
print('128 keyboard combinations pass against MAME matrix model')
key_matrix['X']=(6,0x40)
# Simulate the screen/PCG overlay lifecycle, including terrain restoration,
# stationary animation, reversals, bottom row clipping, and laser overlap.
import random
rng=random.Random(6809);screen=[0x20]*512;glyphs=dict(reverse);old=None;oldlaser=None;lastcam=None
def terrain(cam):
 return [0x20]*448+[maps[r][(cam+8*c)%128] for r in range(2) for c in range(32)]
def footprint(x,y,face):
 base=(y//16)*32+(x-9*face)//8
 return [base+r*32+c for r in range(min(2,16-y//16)) for c in range(4)]
for t in range(5000):
 x=rng.randrange(80,161);y=rng.choice([rng.randrange(16,251),207,208,223,224,239,240,250]);face=rng.randrange(2);cam=rng.randrange(128) if t%3==0 else (lastcam if lastcam is not None else 0)
 if t%5==0 and old is not None:x,y,face=lastpos
 cells=footprint(x,y,face);base=cells[0];bg=terrain(cam)
 if oldlaser is not None:
  for cell in oldlaser:screen[cell]=0x20
  if oldlaser[0]>=448:lastcam=None
 if old is not None:
  if old[0]>=416:lastcam=None
  if old[0]!=base:
   for cell in old:screen[cell]=0x20
 screen[448:]=bg[448:];lastcam=cam
 # Arbitrary raster bytes exercise bitwise OR and restoration independently
 # of the already exhaustively checked hull geometry.
 expected=[reverse[c] for c in bg]
 for code,cell in enumerate(cells,1):
  raster=bytes(rng.randrange(256) for _ in range(16));existing=screen[cell]
  glyphs[code]=bytes(a|b for a,b in zip(raster,reverse[existing])) if 0x21<=existing<=0x77 else raster
  expected[cell]=bytes(a|b for a,b in zip(raster,expected[cell]));screen[cell]=code
 laser=None
 if t%3:
  ly=rng.randrange(20,255);lc=rng.randrange(28);laser=[(ly//16)*32+lc+c for c in range(5)]
  for code,cell in enumerate(laser,9):
   if screen[cell]<9:continue
   raster=bytes([0x88,0x92,0xaa,0xdb,0xff][code-9] if r==ly%16 else 0 for r in range(16));existing=screen[cell]
   glyphs[code]=bytes(a|b for a,b in zip(raster,reverse[existing])) if 0x21<=existing<=0x77 else raster
   expected[cell]=bytes(a|b for a,b in zip(raster,expected[cell]));screen[cell]=code
 assert all(glyphs[c]==e for c,e in zip(screen,expected)),(t,x,y,face,cam)
 old=cells;oldlaser=laser;lastpos=(x,y,face)
for x in range(80,161):
 for face in range(2):
  col=(x+14)//8+1 if face else x//8-5
  assert 0<=col<=27
  while 0<=col<=27:
   assert col+4<32
   col+=4 if face else -4
print('5,000 sequential terrain/ship/laser overlay reference frames pass; laser column bounds pass')
