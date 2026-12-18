; Defender graphics test V0.22h X DEBUG; direct Pegasus hardware, based on supplied SI source.
        ORG $5000
        SETDP $50
        JMP >BOOT
XP:
        FCB $A0
YP:
        FCB $64
FACE:
        FCB $00
KEYS:
        FCB $00
PHASE:
        FCB $00
XORIG:
        FCB $00
SHIFT:
        FCB $00
VSHIFT:
        FCB $00
ROWCNT:
        FCB $00
COLCNT:
        FCB $00
SCAN:
        FCB $00
S0:
        FCB $00
S1:
        FCB $00
S2:
        FCB $00
S3:
        FCB $00
OLDVALID:
        FCB $00
VEL:
        FCB $00
FRAC:
        FCB $00
CAM:
        FCB $00,$00
LASTCAM:
        FCB $FF
TCODE:
        FCB $00
TCOUNT:
        FCB $00
OLD:
        FCB $00,$00
NEW:
        FCB $00,$00
PTR:
        FCB $00,$00
EXTPTR:
        FCB $00,$00
BUFFPTR:
        FCB $00,$00
CELL:
        FCB $00,$00
LASOLD:
        FCB $00,$00
LASCOL:
        FCB $00
LASY:
        FCB $00
LASDIR:
        FCB $00
LASACTIVE:
        FCB $00
LASCOUNT:
        FCB $00
CARRY:
        FCB $00
HID:
        FCB $00
HX:
        FCB $00,$00
HSHIFT:
        FCB $00
HROW:
        FCB $00
HCODE:
        FCB $00
HYOFF:
        FCB $00
TSTART:
        FCB $00
TEND:
        FCB $00
EX:
        FCB $00,$28
EY:
        FCB $30
EDIR:
        FCB $00
EWAIT:
        FCB $00
EOLD:
        FCB $00,$00
ESX:
        FCB $00
EROW:
        FCB $00,$00
ETARGET:
        FCB $00
EABDUCT:
        FCB $00
ETX:
        FCB $00,$00
ETY:
        FCB $00
BAGE:
        FCB $00
BXWORLD:
        FCB $00,$00
BYCENTER:
        FCB $00
BXCOUNT:
        FCB $00
BXLEFT:
        FCB $00
BXX:
        FCB $00
BYY:
        FCB $00
BXCODE:
        FCB $00
BXMASK:
        FCB $00
BXPTR:
        FCB $00,$00
BXCELL:
        FCB $00,$00
FALLID:
        FCB $00
FX:
        FCB $00,$00
FY:
        FCB $00
ARMED:
        FCB $00
RESCUES:
        FCB $00
SAFEID:
        FCB $00
DROPY:
        FCB $00
EMUT:
        FCB $00
MDX:
        FCB $00,$00
FOLD:
        FCB $00,$00
EDGE:
        FCB $00
TSHIFT:
        FCB $00
TBLOCK:
        FCB $00
HPOS:
        FCB $00,$00
VISIBLEEN:
        FCB $00
HSX:
        FCB $00
RCAM:
        FCB $00,$00
RTDEST:
        FCB $00,$00
RRBUF:
        FCB $00,$00
RROLD:
        FCB $00,$00
RRCELL:
        FCB $00,$00
RRNEXT:
        FCB $00,$00
TVIRT:
        FCB $00
TPHYS:
        FCB $00
TEVICT:
        FCB $00
RRY:
        FCB $00
RRX:
        FCB $00
RRMASK:
        FCB $00
RRCODE:
        FCB $00
RRDIRTY:
        FCB $00
TMISS:
        FCB $00
EINDEX:
        FCB $00
OVY:
        FCB $00,$00
OVMISS:
        FCB $00
HTMP:
        FCB $00
HTRY:
        FCB $00
TARGTMP:
        FCB $00
H1X:
        FCB $00,$70
H2X:
        FCB $04,$B0
H3X:
        FCB $02,$30
H4X:
        FCB $06,$E0
H5X:
        FCB $00,$00
H6X:
        FCB $00,$00
H7X:
        FCB $00,$00
H8X:
        FCB $00,$00
H9X:
        FCB $00,$00
H10X:
        FCB $00,$00
H1LOST:
        FCB $00
H2LOST:
        FCB $00
H3LOST:
        FCB $00
H4LOST:
        FCB $00
H5LOST:
        FCB $00
H6LOST:
        FCB $00
H7LOST:
        FCB $00
H8LOST:
        FCB $00
H9LOST:
        FCB $00
H10LOST:
        FCB $00
HIDX:
        FCB $00
LIVES:
        FCB $00
DEATH:
        FCB $00
WAVE:
        FCB $00
WAVETIME:
        FCB $00
SHOTIDX:
        FCB $00
FIREIDX:
        FCB $00
SHOTY:
        FCB $00
SHOTDX:
        FCB $00
SHOTDY:
        FCB $00
SHOTTTL:
        FCB $00
PBY:
        FCB $00
SHOTCOOL:
        FCB $00
RESTARTARM:
        FCB $00
SHOTX:
        FCB $00,$00
PBX:
        FCB $00,$00
HMAP:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
TMAP:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
OVRAW:
        FCB $00
RROFF:
        FCB $00
LOANCOUNT:
        FCB $00
LOANCURSOR:
        FCB $00
HUDDIGIT:
        FCB $00
HUDSHIFT:
        FCB $00
HUDROW:
        FCB $00
HUDCOUNT:
        FCB $00
BOMBS:
        FCB $03
SCOREDIGITS:
        FCB $00,$00,$00,$00,$00,$00
LAS2OLD:
        FCB $00,$00
LAS2COL:
        FCB $00
LAS2Y:
        FCB $00
LAS2DIR:
        FCB $00
LAS2ACTIVE:
        FCB $00
LAS2MODE:
        FCB $00
LASCOOL:
        FCB $00
BOMBLATCH:
        FCB $00
BOMBRNG:
        FCB $A5
BOMBACT:
        FCB $00
BOMBTARGET:
        FCB $00
SPACEWORLD:
        FCB $00
HUMLEFT:
        FCB $0A
SCOREDIRTY:
        FCB $00
RESCUECARRY:
        FCB $00
HYPERLATCH:
        FCB $00
GAMEOVER:
        FCB $00
BAITCLOCK:
        FCB $00
BONUSTTL:
        FCB $00
BONUSKIND:
        FCB $00
BONUSY:
        FCB $00
BONUSX:
        FCB $00
BONUSXLO:
        FCB $00
BONUSCOUNT:
        FCB $00
OLDSCORE:
        FCB $00
WAVEBONUS:
        FCB $00
HITID:
        FCB $00
HITPOS:
        FCB $00
HITPOSLO:
        FCB $00
EXCOUNT:
        FCB $00
EXID:
        FCB $00
HBT:
        FCB $00
HBX:
        FCB $00
HBXLO:
        FCB $00
HBY:
        FCB $00
HBOFF:
        FCB $00
START:
        LDA #$50
        TFR A,DP
        LDS #$BDFF
        LDA #$00
        STA $E601
        STA $E603
        LDA #$FF
        STA $E600
        LDA #$0F
        STA $E602
        LDA #$04
        STA $E601
        STA $E603
        LDA #$02
        STA $E602
        LDA #$A0
        STA <XP
        LDA #$64
        STA <YP
        LDA #$00
        STA <FACE
        LDA #$00
        STA <PHASE
        LDA #$00
        STA <OLDVALID
        LDA #$00
        STA <VEL
        LDA #$00
        STA <FRAC
        LDD #$0000
        STD <CAM
        LDA #$FF
        STA <LASTCAM
        LDA #$00
        STA <LASACTIVE
        LDA #$00
        STA <CARRY
        LDD #$0028
        STD <EX
        LDA #$30
        STA <EY
        LDA #$00
        STA <EDIR
        LDA #$00
        STA <EWAIT
        LDA #$00
        STA <ETARGET
        LDA #$00
        STA <EABDUCT
        LDA #$00
        STA <H1LOST
        LDA #$00
        STA <H2LOST
        CLR <LASOLD
        CLR <LASOLD+1
        CLR <LAS2ACTIVE
        CLR <LAS2MODE
        CLR <LASCOOL
        CLR <LAS2OLD
        CLR <LAS2OLDLO
        LDX #$0000
        STX <EOLD
        LDX #$BE00
        LDA #$20
CLEAR:
        STA ,X+
        CMPX #$C000
        BNE CLEAR
        LDB #$00
BLANK:
        TFR B,A
        COMA
        STA $E600
        LDA #$FF
        STA $E200
        INCB
        CMPB #$10
        BNE BLANK
        LDA >TITLEFLAG
        BEQ NOTITLE
        CLRA
        STA >TITLEFLAG
        JSR >TITLE
        JSR >WSCLEAR
NOTITLE:
        LDD #$0070
        STD <H1X
        LDD #$04B0
        STD <H2X
        LDA #$00
        STA <FALLID
        LDD #$0000
        STD <FX
        LDA #$00
        STA <FY
        LDA #$00
        STA <ARMED
        LDA #$00
        STA <RESCUES
        LDA #$00
        STA <SAFEID
        LDA #$00
        STA <DROPY
        LDA #$00
        STA <EMUT
        LDD #$0000
        STD <MDX
        LDX #$0000
        STX <FOLD
        CLR <BAGE
        CLR <BXCOUNT
        JSR >TERRINIT
        JSR >RADARINIT
        JSR >SHIPINIT
        JSR >OVINIT
        CLR <SPACEWORLD
        LDA #$01
        STA <WAVE
        JSR >MULTIINIT
        JSR >GAMEINIT
        JSR >BUILDHMAP
; Main update loop, not a fixed video-refresh interrupt. Hardware scanout not simulated by internal tests.
MAIN:
        CLR <OVMISS
        JSR >READKEYS
        JSR >OVERGATE
        TST <WAVETIME
        BEQ MAINPLAY
        JMP >WSPAUSE
MAINPLAY:
        JSR >HYPERSPACE
        JSR >PLAYERSTEP
        JSR >ALLFSTEP
        JSR >BUILDHMAP
        JSR >PLAYERPICKUP
        JSR >ALLSTEP
        JSR >SMARTBOMB
        JSR >DAMAGE
        JSR >SHOTSTEP
MAINRENDER:
        JSR >BXERASE
        JSR >LASERASE
        JSR >PLANETCHECK
        JSR >PLAYERDRAW
        JSR >WAVEQUIET
        JSR >PLAYERBURST
        JSR >HUMANS
        JSR >ALLDRAW
        JSR >EXDRAW
        JSR >HUMBURST
        JSR >BONUSDRAW
        JSR >SHOTDRAW
        JSR >ALLBURST
        JSR >RADARTICK
        JSR >WAVECHECK
        TST <WAVETIME
        BEQ MAINCONT
        JMP >WSENTER
MAINCONT:
        JSR >BAITERTICK
        JSR >SCOREHUD
        JSR >RESTARTCHECK
        INC <PHASE
        JSR >DELAY
        BRA MAIN
READKEYS:
        CLRB
        LDA #$FD
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$40
        BNE K0
        ORB #$11
K0:
        LDA #$FE
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$40
        BNE K1
        ORB #$12
K1:
        LDA #$DF
        STA $E600
        LDA #$0A
        STA $E602
        LDA $E602
        BITA #$20
        BNE K2
        ORB #$04
K2:
        LDA #$BF
        STA $E600
        LDA #$0A
        STA $E602
        LDA $E602
        BITA #$20
        BNE K3
        ORB #$08
K3:
        LDA #$BF
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$10
        BNE K4
        ORB #$20
K4:
        LDA #$DF
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$20
        BNE K5
        ORB #$40
K5:
        LDA #$F7
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$40
        BNE K6
        ORB #$80
K6:
        STB <KEYS
        RTS
MOVE:
        LDA <KEYS
        BITA #$01
        BEQ FACE1
        CLR <FACE
FACE1:
        LDA <KEYS
        BITA #$02
        BEQ VERT
        LDA #$01
        STA <FACE
VERT:
        LDA <KEYS
        BITA #$04
        BEQ V0
        LDA <YP
        SUBA #$04
        CMPA #$20
        BHS VSTORE0
        LDA #$20
VSTORE0:
        STA <YP
V0:
        LDA <KEYS
        BITA #$08
        BEQ V1
        LDA <YP
        ADDA #$04
        CMPA #$FA
        BLS VSTORE1
        LDA #$FA
VSTORE1:
        STA <YP
V1:
        TST <FACE
        BNE ANCHR
        LDB #$A0
        BRA ANCH
ANCHR:
        LDB #$50
ANCH:
        CMPB <XP
        BEQ ACCEL
        BLO ANCHDEC
        INC <XP
        INC <XP
        BRA ACCEL
ANCHDEC:
        DEC <XP
        DEC <XP
ACCEL:
        LDA <KEYS
        BITA #$10
        BEQ DRAG
        TST <FACE
        BNE ACCR
        LDA <VEL
        BEQ ACCLNORMAL
        BMI ACCLNORMAL
        SUBA #$02
ACCLNORMAL:
        SUBA #$02
        CMPA #$E4
        BPL ACCSTORE
        LDA #$E4
        BRA ACCSTORE
ACCR:
        LDA <VEL
        BPL ACCRNORMAL
        ADDA #$02
ACCRNORMAL:
        ADDA #$02
        CMPA #$1C
        BMI ACCSTORE
        LDA #$1C
ACCSTORE:
        STA <VEL
        BRA CAMSTEP
DRAG:
        LDA <VEL
        BEQ CAMSTEP
        BMI DRAGNEG
        DECA
        BRA DRAGSTORE
DRAGNEG:
        INCA
DRAGSTORE:
        STA <VEL
CAMSTEP:
        LDA <VEL
        ADDA <FRAC
        PSHS A
        ANDA #$03
        STA <FRAC
        PULS A
        ASRA
        ASRA
        TFR A,B
        SEX
        ADDD <CAM
        ANDA #$07
        STD <CAM
        RTS
TERRINIT:
        LDX #TERRGLYPHS
        LDY #$BE00
        LDA #$21
        STA <TCODE
TINIT0:
        LDA <TCODE
        STA ,Y
        JSR >TUPLOAD
        INC <TCODE
        LDA <TCODE
        CMPA #$5A
        BNE TINIT0
        LDA #$20
        STA ,Y
        RTS
TUPLOAD:
        LEAY $2400,Y
        LDA #$FF
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$FE
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$FD
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$FC
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$FB
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$FA
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F9
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F8
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F7
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F6
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F5
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F4
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F3
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F2
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F1
        STA $E600
        LDA ,X+
        STA ,Y
        LDA #$F0
        STA $E600
        LDA ,X+
        STA ,Y
        LEAY -$2400,Y
        LDA #$FF
        STA $E600
        RTS
TERRDRAW:
        LDD <CAM
        CMPD <RCAM
        BNE TNEWVIEW
        TST <LASTCAM
        BNE TCOPY
        RTS
TNEWVIEW:
        STD <RCAM
        JSR >TERRPLAN
TCOPY:
        LDX #TSCREEN
        LDY #$BFC0
TCOPYLOOP:
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        CLR <LASTCAM
        RTS
TERRPLAN:
        CLR <TMISS
        TST <SPACEWORLD
        BEQ TPNORMAL
        JMP >SPACEGROUND
TPNORMAL:
        LDD <CAM
        ANDB #$07
        STB <TSHIFT
        LDD <CAM
        LSRA
        RORB
        LSRA
        RORB
        LSRA
        RORB
        STB <TBLOCK
        LDU #TVMAP
        LDX #TGRID0
        LDY #WORLDBLOCKS
        CLRA
        LDB <TBLOCK
        LEAY D,Y
        LDU #TERRMAP0
        LDB <TSHIFT
        LEAU B,U
TDLOOP0:
        LDA ,Y+
        LDA A,U
        STA ,X+
        LDA ,Y+
        LDA A,U
        STA ,X+
        LDA ,Y+
        LDA A,U
        STA ,X+
        LDA ,Y+
        LDA A,U
        STA ,X+
        CMPX #TGRID1
        BNE TDLOOP0
        LDX #TGRID1
        LDY #WORLDBLOCKS
        CLRA
        LDB <TBLOCK
        LEAY D,Y
        LDU #TERRMAP1
        LDB <TSHIFT
        LEAU B,U
TDLOOP1:
        LDA ,Y+
        LDA A,U
        STA ,X+
        LDA ,Y+
        LDA A,U
        STA ,X+
        LDA ,Y+
        LDA A,U
        STA ,X+
        LDA ,Y+
        LDA A,U
        STA ,X+
        CMPX #TGRID2
        BNE TDLOOP1
        LDX #TGRID0
        LDU #TVMAP
TDPHYS:
        LDA ,X+
        LDA A,U
        STA 63,X
        BNE TDPHIT0
        INC <TMISS
TDPHIT0:
        LDA ,X+
        LDA A,U
        STA 63,X
        BNE TDPHIT1
        INC <TMISS
TDPHIT1:
        LDA ,X+
        LDA A,U
        STA 63,X
        BNE TDPHIT2
        INC <TMISS
TDPHIT2:
        LDA ,X+
        LDA A,U
        STA 63,X
        BNE TDPHIT3
        INC <TMISS
TDPHIT3:
        CMPX #TGRID2
        BNE TDPHYS
        TST <TMISS
        BNE TMISSPLAN
        RTS
TMISSPLAN:
TNCLR:
        JSR >TNCLEAR
        LDX #TGRID0
        LDY #TNEED
        LDB #$01
TNMARK:
        LDA ,X+
        STB A,Y
        LDA ,X+
        STB A,Y
        LDA ,X+
        STB A,Y
        LDA ,X+
        STB A,Y
        CMPX #TGRID2
        BNE TNMARK
        LDX #$BFC0
        LDY #TRMAP
        LDU #TNEED
        LDB #$01
TPIN:
        LDA ,X+
        CMPA #$21
        BLO TPNEXT
        CMPA #$5A
        BHS TPNEXT
        LDA A,Y
        STB A,U
TPNEXT:
        CMPX #$C000
        BNE TPIN
        LDX #TGRID0
        LDU #TVMAP
TRESOLVE:
        LDA ,X
        LDB A,U
        BNE TFOUND
        STA <TVIRT
        STX <RTDEST
        PSHS X
        JSR >TALLOC
        TFR A,B
        PULS X
TFOUND:
        STB 64,X
        LEAX 1,X
        CMPX #TGRID2
        BNE TRESOLVE
        RTS
; Terrain cache allocation: select an unpinned physical terrain glyph; restore destination cell before final TCOPY. TCODE remembers old atlas identity, zero if unknown.
TALLOC:
TASLOT:
        LDA <TEVICT
        ADDA #$01
        CMPA #$5A
        BLO TAWRAP
        LDA #$21
TAWRAP:
        STA <TEVICT
        LDX #TRMAP
        LDA A,X
        LDX #TNEED
        LDB A,X
        BNE TASLOT
        STA <TCODE
        LDX #TVMAP
        CLRB
        STB A,X
        LDA <TVIRT
        LDB <TEVICT
        STB A,X
        LDX #TRMAP
        STA B,X
        LDX #OVVALID
        PSHS A
        CLRA
        STA B,X
        PULS A
        SUBA #$21
        LDB #$10
        MUL
        LDX #TERRGLYPHS
        LEAX D,X
        PSHS X
        LDY <RTDEST
        LEAY >TGRIDDELTA,Y
        PULS X
        JSR >TSPANPREP
        BNE TAPART
        LDA ,Y
        PSHS A
        LDA <TEVICT
        STA ,Y
        JSR >TUPLOAD
        BRA TAREST
TAPART:
        LDA ,Y
        PSHS A
        LDA <TEVICT
        STA ,Y
        JSR >TSPANWRITE
TAREST:
        PULS A
        STA ,Y
        LDA <TEVICT
        RTS
; Compute union of old/new nonblank scanline ranges. Only use partial writer when old atlas identity is known and union is at most 8 rows; other rows are verified blank in both. X=source, Y=destination; result nonzero selects partial path.
TSPANPREP:
        LDB <TCODE
        BEQ TSPANNO
        PSHS U
        LDU #TSPAN
        SUBB #$21
        ASLB
        CLRA
        LDD D,U
        STD <TSTART
        LDB <TVIRT
        SUBB #$21
        ASLB
        CLRA
        LDD D,U
        PULS U
        CMPA <TSTART
        BLS TSPANMIN
        LDA <TSTART
TSPANMIN:
        CMPB <TEND
        BHS TSPANMAX
        LDB <TEND
TSPANMAX:
        STA <TSTART
        STB <TEND
        SUBB <TSTART
        CMPB #$08
        BHS TSPANNO
        LEAX A,X
        LDB <TEND
        COMB
        DECB
        STB <TEND
        TFR A,B
        COMB
        LDA #$01
        RTS
TSPANNO:
        CLRA
        RTS
; Partial PCG writer. B holds descending row latch, X points at start of union. Restore latch $FF and destination Y.
TSPANWRITE:
        LEAY $2400,Y
TSPANLOOP:
        STB $E600
        LDA ,X+
        STA ,Y
        DECB
        CMPB <TEND
        BNE TSPANLOOP
        LEAY -$2400,Y
        LDA #$FF
        STA $E600
        RTS
RAWUPLOAD:
        CLRB
RAWLOOP:
        TFR B,A
        COMA
        STA $E600
        LDA ,Y+
        COMA
        STA $2400,X
        INCB
        CMPB #$10
        BNE RAWLOOP
        LDA #$FF
        STA $E600
        RTS
RADARINIT:
        CLR <LOANCOUNT
        LDX #OVCLASS
        LDB #$21
        CLRA
LOANRESET:
        STA B,X
        INCB
        CMPB #$5A
        BLO LOANRESET
        LDX #TVMAP
        CLRB
RCINIT:
        TFR B,A
        ANDA #$7F
        CMPA #$20
        BLO RCZERO
        CMPA #$5A
        BLO RCPUT
RCZERO:
        CLRA
RCPUT:
        STA ,X+
        STA >127,X
        INCB
        BNE RCINIT
        LDD #$FFFF
        STD <RCAM
        LDA #$20
        STA <TEVICT
        LDX #RADBUF
        CLRA
ROINIT:
        STA ,X+
        CMPX #RADOLDEND
        BNE ROINIT
        LDX #$BE08
        STX <RRCELL
        LDA #$60
        STA <RRCODE
RINITGLYPH:
        LDX <RRCELL
        LDA <RRCODE
        STA ,X
        LDY #RADBUF
        JSR >RADUPLOADPAIR
        LDX <RRCELL
        LEAX 1,X
        STX <RRCELL
        INC <RRCODE
        LDA <RRCODE
        CMPA #$70
        BNE RINITGLYPH
        RTS
RADARTICK:
        TST <BOMBACT
        BNE RADAR
        LDA <PHASE
        BITA #$03
        BEQ RADAR
        RTS
RADAR:
        LDD <CAM
        ANDA #$07
        LSRA
        RORB
        LSRA
        RORB
        LSRA
        RORB
        LSRA
        RORB
        SUBB #$38
        ANDB #$7F
        STB <RROFF
        TST <SPACEWORLD
        BEQ RADNORMAL
        JSR >SPACERADAR
        JMP >RADBRACKET
RADNORMAL:
        ANDB #$07
        LDA #$30
        MUL
        LDX #RADPHASE
        LEAX D,X
        STX <RRBUF
        LEAX 48,X
        STX <RRNEXT
        LDX <RRBUF
        LDB <RROFF
        LSRB
        LSRB
        LSRB
        LDA #$03
        MUL
        LEAX D,X
        LDY #RADBUF
RBASELOOP:
        LDD #$0000
        STD ,Y++
        CLRA
        STD ,Y++
        STD ,Y++
        STD ,Y++
        STD ,Y++
        STD ,Y++
        LDA ,X+
        STA ,Y+
        LDA ,X+
        STA ,Y+
        LDA ,X+
        STA ,Y+
        CLRA
        STA ,Y+
        CMPX <RRNEXT
        BNE RBASECONT
        LDX <RRBUF
RBASECONT:
        CMPY #RADOLD
        BNE RBASELOOP
RADBRACKET:
        TST <DEATH
        BNE RNPLAYER
        LDA <YP
        JSR >RY
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0006
        ANDA #$07
        JSR >RPOINT
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0016
        ANDA #$07
        JSR >RPOINT
        DEC <RRY
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0006
        ANDA #$07
        JSR >RPOINT
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0016
        ANDA #$07
        JSR >RPOINT
RNPLAYER:
        LDA #$01
        STA <HIDX
RHLOOP:
        LDA <HIDX
        JSR >HAVAILABLE
        BEQ RHNO
        LDA #$0D
        STA <RRY
        LDA <HIDX
        JSR >HGETX
        JSR >RPOINT
        INC <RRY
        LEAX 1,X
        INCB
        LDA ,X
        ORA <RRMASK
        STA ,X
RHNO:
        INC <HIDX
        LDA <HIDX
        CMPA #$0B
        BLO RHLOOP
        TST <CARRY
        BEQ RNCARRY
        LDA <YP
        JSR >RY
        INC <RRY
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0006
        ANDA #$07
        JSR >RPOINT
RNCARRY:
        JSR >ALLRADAR
        LDX #RADBUF
        STX <RRBUF
        LDX #RADOLD
        STX <RROLD
        LDX #$BE08
        STX <RRCELL
        LDA #$60
        STA <RRCODE
RTILE:
        LDX #RADMASKS
        LDB <RRCODE
        SUBB #$60
        LDA B,X
        STA <HUDSHIFT
        STA <HUDCOUNT
        STA <HUDROW
        CMPB #$07
        BEQ RTILELEFT
        CMPB #$08
        BNE RTILEMASKED
        LDA #$01
        BRA RTILERET
RTILELEFT:
        LDA #$80
RTILERET:
        STA <HUDROW
        LDA #$FF
        STA <HUDCOUNT
RTILEMASKED:
        LDX <RROLD
        LDY <RRBUF
        LDU <RRCELL
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA0
        STD ,X
        PSHS B
        ORA <HUDCOUNT
        COMA
        LDB #$FC
        STB $E600
        STA $2400,U
        PULS A
        ORA <HUDROW
        COMA
        LDB #$FB
        STB $E600
        STA $2400,U
RDELTA0:
        LEAX 2,X
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA2
        STD ,X
        PSHS B
        ORA <HUDSHIFT
        COMA
        LDB #$FA
        STB $E600
        STA $2400,U
        PULS A
        ORA <HUDSHIFT
        COMA
        LDB #$F9
        STB $E600
        STA $2400,U
RDELTA2:
        LEAX 2,X
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA4
        STD ,X
        PSHS B
        ORA <HUDSHIFT
        COMA
        LDB #$F8
        STB $E600
        STA $2400,U
        PULS A
        ORA <HUDSHIFT
        COMA
        LDB #$F7
        STB $E600
        STA $2400,U
RDELTA4:
        LEAX 2,X
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA6
        STD ,X
        PSHS B
        ORA <HUDSHIFT
        COMA
        LDB #$F6
        STB $E600
        STA $2400,U
        PULS A
        ORA <HUDSHIFT
        COMA
        LDB #$F5
        STB $E600
        STA $2400,U
RDELTA6:
        LEAX 2,X
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA8
        STD ,X
        PSHS B
        ORA <HUDSHIFT
        COMA
        LDB #$F4
        STB $E600
        STA $2400,U
        PULS A
        ORA <HUDSHIFT
        COMA
        LDB #$F3
        STB $E600
        STA $2400,U
RDELTA8:
        LEAX 2,X
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA10
        STD ,X
        PSHS B
        ORA <HUDSHIFT
        COMA
        LDB #$F2
        STB $E600
        STA $2400,U
        PULS A
        ORA <HUDSHIFT
        COMA
        LDB #$F1
        STB $E600
        STA $2400,U
RDELTA10:
        LEAX 2,X
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA12
        STD ,X
        PSHS B
        ORA <HUDSHIFT
        COMA
        LDB #$F0
        STB $E600
        STA $2400,U
        PULS A
        ORA <HUDSHIFT
        COMA
        LDB #$FF
        STB $E600
        STA $2420,U
RDELTA12:
        LEAX 2,X
        LDD ,Y++
        CMPD ,X
        BEQ RDELTA14
        STD ,X
        PSHS B
        ORA <HUDSHIFT
        COMA
        LDB #$FE
        STB $E600
        STA $2420,U
        PULS A
        ORA <HUDSHIFT
        COMA
        LDB #$FD
        STB $E600
        STA $2420,U
RDELTA14:
        LEAX 2,X
        STX <RROLD
        STY <RRBUF
        LDX <RRCELL
        LEAX 1,X
        STX <RRCELL
        INC <RRCODE
        LDA <RRCODE
        CMPA #$70
        BEQ RTDONE
        JMP >RTILE
RTDONE:
        LDA #$FF
        STA $E600
        RTS
RADUPLOADPAIR:
        PSHS X
        LDX #RADMASKS
        LDB <RRCODE
        SUBB #$60
        LDA B,X
        STA <HUDSHIFT
        LDX #HUDTEMP
        CLRA
        STA ,X+
        LDA #$FF
        STA ,X+
        LDA <HUDSHIFT
        STA ,X+
        LDB #$0D
RUPTOP:
        LDA ,Y+
        ORA <HUDSHIFT
        STA ,X+
        DECB
        BNE RUPTOP
        LDA ,Y+
        ORA <HUDSHIFT
        STA ,X+
        LDA ,Y+
        ORA <HUDSHIFT
        STA ,X+
        LDA ,Y+
        ORA <HUDSHIFT
        STA ,X+
        LDA <HUDSHIFT
        STA ,X+
        STA ,X+
        STA ,X+
        LDA #$FF
        STA ,X+
        CLRA
        LDB #$09
RUPZERO:
        STA ,X+
        DECB
        BNE RUPZERO
        LDA <RRCODE
        CMPA #$67
        BEQ RUPLEFT
        CMPA #$68
        BNE RUPWRITE
        LDA #$01
        BRA RUPRET
RUPLEFT:
        LDA #$80
RUPRET:
        LDX #HUDTEMP
        ORA 4,X
        STA 4,X
        LDA <RRCODE
        CMPA #$67
        BNE RUPRIGHT2
        LDA #$80
        BRA RUPRET2
RUPRIGHT2:
        LDA #$01
RUPRET2:
        STA 19,X
        LDA #$FF
        STA 3,X
        STA 20,X
RUPWRITE:
        PULS X
        LDY #HUDTEMP
        JSR >RAWUPLOAD
        LEAX 32,X
        LDA <RRCODE
        SUBA #$52
        STA ,X
        JSR >RAWUPLOAD
        RTS
RADMASKS:
        FCB $80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01
HUDTEMP:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RY:
        LSRA
        LSRA
        LSRA
        LSRA
        DECA
        STA <RRY
        RTS
RPOINT:
        ANDA #$07
        LSRA
        RORB
        LSRA
        RORB
        LSRA
        RORB
        LSRA
        RORB
        SUBB <RROFF
        ANDB #$7F
        STB <RRX
        ANDB #$07
        LDX #BXBIT
        LDA B,X
        STA <RRMASK
        LDB <RRX
        ANDB #$78
        ASLB
        ADDB <RRY
        LDX #RADBUF
        ABX
        LDA ,X
        ORA <RRMASK
        STA ,X
        RTS
VISIBLE:
        CLR <EDGE
        ANDA #$07
        BEQ VISRIGHT
        CMPA #$07
        BNE VISNO
        CMPB #$F8
        BLO VISNO
        LDA #$01
        STA <EDGE
        BRA VISYES
VISRIGHT:
        CMPB #$F8
        BLO VISYES
        LDA #$02
        STA <EDGE
VISYES:
        LDA #$01
        RTS
VISNO:
        CLRA
        RTS
CLIPUPLOAD:
        LDA <EDGE
        BEQ CLIPGO
        TFR X,D
        ANDB #$1F
        LDA <EDGE
        CMPA #$01
        BNE CLIPR
        CMPB #$1F
        BEQ CLIPEND
        BRA CLIPGO
CLIPR:
        CMPB #$00
        BEQ CLIPEND
CLIPGO:
        JMP >OVTILE
CLIPEND:
        RTS
RENDER:
        LDA <XP
        TST <FACE
        BEQ ORIGOK
        SUBA #$09
ORIGOK:
        STA <XORIG
        ANDA #$07
        STA <SHIFT
        LDA <YP
        ANDA #$0F
        STA <VSHIFT
        LDA <YP
        ANDA #$F0
        LDB #$02
        MUL
        ADDD #$BE00
        TFR D,X
        LDB <XORIG
        LSRB
        LSRB
        LSRB
        ABX
        STX <NEW
        TST <OLDVALID
        BEQ NOOLD
        LDX <OLD
        CMPX <NEW
        BEQ NOOLD
        LDA #$20
        JSR >FILL8
NOOLD:
        JSR >TERRDRAW
        JSR >CLEARBUF128
        LDY #BUFFER
        LDB <VSHIFT
        ASLB
        ASLB
        LEAY B,Y
        LDX #SHIPFRAMES
        TST <FACE
        BEQ SHIPFACEOK
        LEAX 1536,X
SHIPFACEOK:
        LDA <KEYS
        BITA #$10
        BEQ SHIPTHRUSTOK
        LEAX 768,X
SHIPTHRUSTOK:
        LDA <PHASE
        ANDA #$03
        ASLA
        ASLA
        ASLA
        ADDA <SHIFT
        LDB #$18
        MUL
        LEAX D,X
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        LDD ,X++
        STD ,Y++
        TST <CARRY
        BEQ NOCARRYART
        LDB <SHIFT
        ADDB #$06
        TST <FACE
        BEQ CARRYART
        ADDB #$09
CARRYART:
        JSR >HUMARTDRAW
NOCARRYART:
        LDX #BUFFER
        STX <BUFFPTR
        LDX <NEW
        STX <CELL
        LDA #$01
        STA <COLCNT
UPLOAD:
        LDX <CELL
        LDY <BUFFPTR
        JSR >UPLOADONE
        LDX <BUFFPTR
        LEAX 1,X
        LDA <COLCNT
        CMPA #$04
        BNE UPNEXT
        LEAX 60,X
UPNEXT:
        STX <BUFFPTR
        LDX <CELL
        LEAX 1,X
        LDA <COLCNT
        CMPA #$04
        BNE CELLNEXT
        LEAX 28,X
CELLNEXT:
        STX <CELL
        CMPX #$C000
        BHS UPDONE
        INC <COLCNT
        LDA <COLCNT
        CMPA #$09
        BNE UPLOAD
UPDONE:
        LDA #$FF
        STA $E600
        LDX <NEW
        STX <OLD
        LDA #$01
        STA <OLDVALID
        CMPX #$BFA0
        BLO SHIPABOVE
        STA <LASTCAM
SHIPABOVE:
        RTS
UPLOADONE:
        PSHS X,Y
        LDA ,X
        CMPA #$0E
        BLO NOMERGE
        CMPA #$20
        BEQ NOMERGE
        CLRB
        LEAX $2400,X
MERGE:
        TFR B,A
        COMA
        STA $E600
        LDA ,X
        COMA
        ORA ,Y
        STA ,Y
        LEAY 4,Y
        INCB
        CMPB #$10
        BNE MERGE
NOMERGE:
        PULS X,Y
        LDB <COLCNT
        STB ,X
UPROW:
        DECB
        CLRA
        ASLB
        ASLB
        ASLB
        ASLB
        LDU #SHIPSHADOW
        LEAU D,U
        LEAX $2400,X
        LDA 0,Y
        CMPA 0,U
        BEQ UPC0
        STA 0,U
        COMA
        LDB #$FF
        STB $E600
        STA ,X
UPC0:
        LDA 4,Y
        CMPA 1,U
        BEQ UPC1
        STA 1,U
        COMA
        LDB #$FE
        STB $E600
        STA ,X
UPC1:
        LDA 8,Y
        CMPA 2,U
        BEQ UPC2
        STA 2,U
        COMA
        LDB #$FD
        STB $E600
        STA ,X
UPC2:
        LDA 12,Y
        CMPA 3,U
        BEQ UPC3
        STA 3,U
        COMA
        LDB #$FC
        STB $E600
        STA ,X
UPC3:
        LDA 16,Y
        CMPA 4,U
        BEQ UPC4
        STA 4,U
        COMA
        LDB #$FB
        STB $E600
        STA ,X
UPC4:
        LDA 20,Y
        CMPA 5,U
        BEQ UPC5
        STA 5,U
        COMA
        LDB #$FA
        STB $E600
        STA ,X
UPC5:
        LDA 24,Y
        CMPA 6,U
        BEQ UPC6
        STA 6,U
        COMA
        LDB #$F9
        STB $E600
        STA ,X
UPC6:
        LDA 28,Y
        CMPA 7,U
        BEQ UPC7
        STA 7,U
        COMA
        LDB #$F8
        STB $E600
        STA ,X
UPC7:
        LDA 32,Y
        CMPA 8,U
        BEQ UPC8
        STA 8,U
        COMA
        LDB #$F7
        STB $E600
        STA ,X
UPC8:
        LDA 36,Y
        CMPA 9,U
        BEQ UPC9
        STA 9,U
        COMA
        LDB #$F6
        STB $E600
        STA ,X
UPC9:
        LDA 40,Y
        CMPA 10,U
        BEQ UPC10
        STA 10,U
        COMA
        LDB #$F5
        STB $E600
        STA ,X
UPC10:
        LDA 44,Y
        CMPA 11,U
        BEQ UPC11
        STA 11,U
        COMA
        LDB #$F4
        STB $E600
        STA ,X
UPC11:
        LDA 48,Y
        CMPA 12,U
        BEQ UPC12
        STA 12,U
        COMA
        LDB #$F3
        STB $E600
        STA ,X
UPC12:
        LDA 52,Y
        CMPA 13,U
        BEQ UPC13
        STA 13,U
        COMA
        LDB #$F2
        STB $E600
        STA ,X
UPC13:
        LDA 56,Y
        CMPA 14,U
        BEQ UPC14
        STA 14,U
        COMA
        LDB #$F1
        STB $E600
        STA ,X
UPC14:
        LDA 60,Y
        CMPA 15,U
        BEQ UPC15
        STA 15,U
        COMA
        LDB #$F0
        STB $E600
        STA ,X
UPC15:
        LEAX -$2400,X
        RTS
SHIPINIT:
        LDX #SHIPSHADOW
        LDD #$0000
SHZ:
        STD ,X++
        CMPX #SHIPSHADOWEND
        BNE SHZ
        LDX #$BE00
        LDA #$01
        STA <COLCNT
SHINITLOOP:
        LDA <COLCNT
        STA ,X
        LDY #SHIPSHADOW
        JSR >RAWUPLOAD
        INC <COLCNT
        LDA <COLCNT
        CMPA #$0E
        BNE SHINITLOOP
        LDA #$20
        STA ,X
        RTS
CLEARBUF128:
        PSHS Y,U
        LDU #EBUFEND
        PSHS U
        JSR >CLEARSET
        JSR >CLEARBUFHALF
        BRA CLEARLAST
CLEARBUF64:
        PSHS Y,U
        LDU #EBUF64
        PSHS U
        JSR >CLEARSET
CLEARLAST:
        JSR >CLEARBUFHALF
        PULS X
        PULS Y,U
        RTS
CLEARSET:
        LDX #$0000
        LDY #$0000
        LDD #$0000
        RTS
CLEARBUFHALF:
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X,Y
        PSHU D,X
        RTS
TNCLEAR:
        PSHS Y
        LDU #TGRID0
        JSR >CLEARSET
        JSR >CLEARBUFHALF
        JSR >CLEARBUFHALF
        PULS Y
        RTS
FILL8:
        JSR >FILL4
        CMPX #$BFE0
        BHS F8DONE
        PSHS X
        LEAX 32,X
        JSR >FILL4
        PULS X
F8DONE:
        RTS
FILL4:
        CMPX #$BFC0
        BLO FILLBLANK
        LDY #TSCREEN-$BFC0
        TFR X,D
        LEAY D,Y
        LDD ,Y
        STD ,X
        LDD 2,Y
        STD 2,X
        RTS
FILLBLANK:
        LDA #$20
        STA ,X
        STA 1,X
        STA 2,X
        STA 3,X
        RTS
LASERASE:
        LDX <LASOLD
        BEQ LEDONE
        LDA #$20
        JSR >FILL4
        CMPX #$BFC0
        BLO LEBLANK5
        LDA 4,Y
        BRA LEPUT5
LEBLANK5:
        LDA #$20
LEPUT5:
        STA 4,X
        CMPX #$BFC0
        BLO LECLR
        LDA #$FF
        STA <LASTCAM
LECLR:
        CLR <LASOLD
        CLR <LASOLD+1
LEDONE:
        RTS
LASER:
        TST <LASACTIVE
        BEQ LASNEW
        LDA <LASCOL
        TST <LASDIR
        BEQ LASLEFT
        CMPA #$1B
        BHS LASREPEAT
        ADDA #$04
        CMPA #$1B
        BLS LASBOUND
        LDA #$1B
        BRA LASBOUND
LASLEFT:
        TSTA
        BEQ LASREPEAT
        SUBA #$04
        BHS LASBOUND
        CLRA
LASBOUND:
        STA <LASCOL
        BRA LASDRAW
LASREPEAT:
        CLR <LASACTIVE
        BRA LASNEW
LASEND:
        CLR <LASACTIVE
        RTS
LASNEW:
        LDA <KEYS
        BITA #$20
        BEQ LASEND
        LDA <FACE
        STA <LASDIR
        LDA <XP
        TST <LASDIR
        BEQ LNEWL
        ADDA #$0E
LNEWL:
        LSRA
        LSRA
        LSRA
        TST <LASDIR
        BEQ LSUB
        INCA
        BRA LSET
LSUB:
        SUBA #$05
LSET:
        STA <LASCOL
        LDA <YP
        ADDA #$04
        STA <LASY
        LDA #$01
        STA <LASACTIVE
LASDRAW:
        JSR >ALLHIT
        JSR >HUMANHIT
        TST <LASACTIVE
        BNE LASGO
        RTS
LASGO:
        LDA <LASY
        ANDA #$F0
        LSRA
        LSRA
        LSRA
        LSRA
        LDB #$20
        MUL
        ADDD #$BE00
        TFR D,X
        LDB <LASCOL
        ABX
        STX <LASOLD
        STX <CELL
        JSR >CLEARBUF64
        LDX #BUFFER
        LDB <LASY
        ANDB #$0F
        ASLB
        ASLB
        ABX
        TST <LASDIR
        BEQ LASARTL
        LDD #$8892
        STD ,X
        LDD #$AADB
        STD 2,X
        BRA LASARTDONE
LASARTL:
        LDD #$FFDB
        STD ,X
        LDD #$5549
        STD 2,X
LASARTDONE:
        LDX #BUFFER
        STX <BUFFPTR
        LDA #$09
        STA <COLCNT
LUPLOAD:
        LDX <CELL
        LDA ,X
        CMPA #$09
        BLO LSKIP
        LDY <BUFFPTR
        JSR >UPLOADONE
LSKIP:
        LDX <CELL
        LEAX 1,X
        STX <CELL
        LDX <BUFFPTR
        LEAX 1,X
        STX <BUFFPTR
        INC <COLCNT
        LDA <COLCNT
        CMPA #$0D
        BNE LUPLOAD
        LDX <CELL
        LDA ,X
        CMPA #$09
        BLO LFINISH
        JSR >CLEARBUF64
        LDX #BUFFER
        LDB <LASY
        ANDB #$0F
        ASLB
        ASLB
        ABX
        LDA #$FF
        TST <LASDIR
        BNE LTAIL
        LDA #$11
LTAIL:
        STA ,X
        LDY #BUFFER
        LDX <CELL
        JSR >UPLOADONE
LFINISH:
        LDA #$FF
        STA $E600
        RTS
PICKUP:
        TST <CARRY
        BEQ PNOCARRY
        JSR >ALLCATCH
        JSR >RETURNH
        TST <CARRY
        BNE PMULTIEND
        JSR >EXDELIVER
PMULTIEND:
        RTS
PNOCARRY:
        JSR >ALLCATCH
        TST <CARRY
        BEQ PGROUND
        RTS
PGROUND:
        JSR >SAFECHK
        TST <SAFEID
        BEQ PGSAFE
        RTS
PGSAFE:
        LDA <YP
        CMPA #$EC
        BHS PGNEAR
        RTS
PGNEAR:
        LDA #$01
        STA <HIDX
PLOOP:
        LDA <HIDX
        JSR >GROUNDY
        TFR B,A
        SUBA #$06
        CMPA <YP
        BHI PNEXT
        LDA <HIDX
        JSR >HGETX
        STD <HPOS
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$000E
        ANDA #$07
        SUBD <HPOS
        ANDA #$07
        CMPD #$0010
        BHI PNEXT
        LDA <HIDX
        JSR >HAVAILABLE
        BEQ PNEXT
        CMPA <SAFEID
        BEQ PNEXT
        STA <CARRY
        CLR <ARMED
        CLR <RESCUECARRY
        RTS
PNEXT:
        INC <HIDX
        LDA <HIDX
        CMPA #$0B
        BLO PLOOP
        RTS
HUMANS:
        LDA #$01
        STA <HIDX
HUMLOOP:
        LDA <HIDX
        STA <HID
        JSR >HGETX
        STD <HX
        LDD <HX
        SUBD <CAM
        JSR >VISIBLE
        BEQ HUMNEXT
        STB <HSX
        LDA <HIDX
        JSR >HAVAILABLE
        BEQ HUMNEXT
        LDA <HIDX
        JSR >GROUNDY
        TFR B,A
        SUBA #$F0
        ASLA
        ASLA
        STA <HYOFF
        LDA #$0D
        STA <HCODE
        JSR >HUMONE
HUMNEXT:
        INC <HIDX
        LDA <HIDX
        CMPA #$0B
        BLO HUMLOOP
        RTS
HUMONE:
        JSR >CLEARBUF64
        LDY #BUFFER
        LDB <HYOFF
        LEAY B,Y
        LDB <HSX
        ANDB #$07
        JSR >HUMARTDRAW
        LDX #$BFE0
        LDB <HSX
        LSRB
        LSRB
        LSRB
        ABX
        STX <CELL
        LDY #BUFFER
        LDA <HCODE
        STA <COLCNT
        JSR >CLIPUPLOAD
        LDX <CELL
        LEAX 1,X
        CMPX #$C000
        BNE HWRAP
        LDX #$BFE0
HWRAP:
        LDY #BUFFER
        LEAY 1,Y
        INC <COLCNT
        JSR >CLIPUPLOAD
HUMDONE:
        RTS
HUMARTDRAW:
        LDX #HUMART
        TFR B,A
        ANDB #$07
        LSRA
        LSRA
        LSRA
        LEAY A,Y
        LDA #$10
        MUL
        LEAX D,X
        LDD ,X++
        STD 0,Y
        LDD ,X++
        STD 4,Y
        LDD ,X++
        STD 8,Y
        LDD ,X++
        STD 12,Y
        LDD ,X++
        STD 16,Y
        LDD ,X++
        STD 20,Y
        LDD ,X++
        STD 24,Y
        LDD ,X++
        STD 28,Y
        LEAY 32,Y
        RTS
HUMART:
        FCB $C0,$00,$40,$00,$60,$00,$E0,$00,$E0,$00,$C0,$00,$C0,$00,$C0,$00,$60,$00,$20,$00,$30,$00,$70,$00,$70,$00,$60,$00,$60,$00,$60,$00,$30,$00,$10,$00,$18,$00,$38,$00,$38,$00,$30,$00,$30,$00,$30,$00,$18,$00,$08,$00,$0C,$00,$1C,$00,$1C,$00,$18,$00,$18,$00,$18,$00,$0C,$00,$04,$00,$06,$00,$0E,$00,$0E,$00,$0C,$00,$0C,$00,$0C,$00,$06,$00,$02,$00,$03,$00,$07,$00,$07,$00,$06,$00,$06,$00,$06,$00,$03,$00,$01,$00,$01,$80,$03,$80,$03,$80,$03,$00,$03,$00,$03,$00,$01,$80,$00,$80,$00,$C0,$01,$C0,$01,$C0,$01,$80,$01,$80,$01,$80
HAVAILABLE:
        STA <HTMP
        CMPA #$01
        BLO HAVNO
        CMPA #$0A
        BHI HAVNO
        CMPA <CARRY
        BEQ HAVNO
        LDX #EXTRACARRY
        LDB A,X
        BNE HAVNO
        DECA
        LDX #H1LOST
        LEAX A,X
        LDB ,X
        BNE HAVNO
        LDA <HTMP
        LDX #HMAP
        LDB A,X
        BNE HAVNO
        CMPA #$00
        RTS
HAVNO:
        CLRA
        RTS
TARGETFREE:
        CMPA #$01
        BLO TFNO
        CMPA #$0A
        BHI TFNO
        LDX #TMAP
        LDB A,X
        BNE TFNO
        JMP >HAVAILABLE
TFNO:
        CLRA
        RTS
BUILDHMAP:
        LDX #HMAP
        LDD #$0000
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        LDX #ECONTEXT0
        LDB #$01
        LDY #HMAP
        LDU #TMAP
HMAPLOOP:
        LDA 5,X
        STB A,Y
        LDA 11,X
        STB A,Y
        LDA 4,X
        STB A,U
        LEAX 16,X
        LDA 5,X
        STB A,Y
        LDA 11,X
        STB A,Y
        LDA 4,X
        STB A,U
        LEAX 16,X
        LDA 5,X
        STB A,Y
        LDA 11,X
        STB A,Y
        LDA 4,X
        STB A,U
        LEAX 16,X
        CMPX #ECONTEXTEND
        BNE HMAPLOOP
        RTS
HXPTR:
        DECA
        ASLA
        LDX #H1X
        LEAX A,X
        RTS
HLOSTPTR:
        DECA
        LDX #H1LOST
        LEAX A,X
        RTS
HGETX:
        DECA
        ASLA
        LDX #H1X
        LEAX A,X
        LDD ,X
        RTS
HLOSE:
        JSR >HLOSTPTR
        LDA ,X
        BNE HLOEND
        LDA #$01
        STA ,X
        DEC <HUMLEFT
HLOEND:
        RTS
ESTEP:
        TST <EWAIT
        BEQ EFLY
        RTS
EFLY:
        LDA <EMUT
        BEQ ELANDER
        CMPA #$02
        BNE EMUTANT
        JMP >BOMBERSTEP
EMUTANT:
        CMPA #$03
        BNE ENOTPOD
        JMP >PODSTEP
ENOTPOD:
        JMP >MSTEP
ELANDER:
        TST <EABDUCT
        BEQ ESELECT
        JMP >ELIFT
ESELECT:
        LDA <ETARGET
        BEQ ENEWT
        JSR >HAVAILABLE
        BNE ETSET
ENEWT:
        CLR <ETARGET
        LDA <PHASE
        BEQ ETSEARCH
        ADDA <EINDEX
        ANDA #$07
        BEQ ETSEARCH
        JMP >ENOTARGETMOVE
ETSEARCH:
        LDA <EINDEX
        INCA
ETMOD:
        CMPA #$0B
        BLO ETSTART
        SUBA #$0A
        BRA ETMOD
ETSTART:
        STA <TARGTMP
        LDA #$0A
        STA <HTRY
ETRY:
        LDA <TARGTMP
        JSR >TARGETFREE
        BNE ETSET
        LDA <TARGTMP
        INCA
        CMPA #$0B
        BLO ETARGWRAP
        LDA #$01
ETARGWRAP:
        STA <TARGTMP
        DEC <HTRY
        BNE ETRY
ENOTARGETMOVE:
        JMP >EPATROL
ETSET:
        STA <ETARGET
        LDX #TMAP
        LDB #$01
        STB A,X
        JSR >GROUNDY
        TFR B,A
        SUBA #$07
        STA <ETY
        LDA <ETARGET
        JSR >HGETX
        ADDD #$FFFD
        ANDA #$07
        STD <ETX
        SUBD <EX
        ANDA #$07
        STD <MDX
        ADDD #$0018
        ANDA #$07
        CMPD #$0031
        BLO ENEARTARGET
        JMP >EPATROL
ENEARTARGET:
        LDA <EY
        CMPA #$AA
        BHS EALIGN
        JMP >EPATROL
EALIGN:
        LDD <MDX
        CMPD #$0000
        BEQ EDESC
        LDA <PHASE
        BITA #$01
        BNE EEND
        LDD <MDX
        BITA #$04
        BNE EXLEFTSTEP
        LDD <EX
        ADDD #$0001
        ANDA #$07
        STD <EX
        BRA EEND
EXLEFTSTEP:
        LDD <EX
        ADDD #$FFFF
        ANDA #$07
        STD <EX
        BRA EEND
EDESC:
        LDA <EY
        CMPA <ETY
        BEQ EGRAB
        LDA <PHASE
        BITA #$01
        BNE EEND
        LDA <ETY
EVSTEP:
        CMPA <EY
        BEQ EEND
        BLO EVUP
        INC <EY
        RTS
EVUP:
        DEC <EY
EEND:
        RTS
EPATROL:
        LDB <EINDEX
        ASLB
        LDX #PATROLVEL
        LDD B,X
        ADDD <EX
        ANDA #$07
        STD <EX
        LDD <EX
        LSRA
        RORB
        LSRA
        RORB
        LSRA
        RORB
        LDX #PATROLHEIGHT
        LDA D,X
        JMP >EVSTEP
PATROLVEL:
        FCB $00,$01,$FF,$FE,$00,$02,$FF,$FF,$00,$01,$FF,$FF,$00,$02,$00,$01,$FF,$FE,$00,$01,$FF,$FF,$00,$02,$FF,$FE,$00,$01,$FF,$FF,$00,$00,$00,$00,$00,$00,$00,$01,$FF,$FE,$00,$02,$FF,$FF,$00,$01
EGRAB:
        LDA <ETARGET
        STA <EABDUCT
        LDX #HMAP
        LDB #$01
        STB A,X
        RTS
ELIFT:
        LDA <PHASE
        BITA #$01
        BNE ELEND
        DEC <EY
        LDA <EY
        CMPA #$28
        BHI ELEND
        LDA <EABDUCT
        JSR >HLOSE
EESC:
        CLR <EABDUCT
        CLR <ETARGET
        LDA #$01
        STA <EMUT
ELEND:
        RTS
BOMBERSTEP:
        LDA <WAVE
        BITA #$01
        BEQ BOMBRIGHT
        LDD <EX
        ADDD #$FFFE
        ANDA #$07
        STD <EX
        BRA BOMBDROP
BOMBRIGHT:
        LDD <EX
        ADDD #$0002
        ANDA #$07
        STD <EX
BOMBDROP:
        JSR >BOMBVERT
        JMP >MINEDROP
MSTEP:
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0003
        ANDA #$07
        SUBD <EX
        ANDA #$07
        STD <MDX
        CMPD #$0000
        BEQ MXDONE
        BITA #$04
        BNE MXNEG
        CMPD #$0003
        BLS MXAPPLY
        LDD #$0003
        BRA MXAPPLY
MXNEG:
        CMPD #$07FD
        BHS MXAPPLY
        LDD #$07FD
MXAPPLY:
        ADDD <EX
        ANDA #$07
        STD <EX
MXDONE:
        JSR >ALIENEXTRA
        JSR >RANDOM8
        ANDA #$07
        BNE MYCHASE
        JSR >RANDOM8
        ANDA #$0F
        SUBA #$08
        ADDA <EY
        CMPA #$20
        BLO MYCHASE
        CMPA #$F4
        BHS MYCHASE
        STA <EY
MYCHASE:
        LDD <MDX
        ADDD #$0040
        ANDA #$07
        CMPD #$0081
        BHS MYEND
        LDA <YP
        CMPA <EY
        BEQ MYEND
        BLO MYU0
        INC <EY
        BRA MYN0
MYU0:
        DEC <EY
MYN0:
        LDA <YP
        CMPA <EY
        BEQ MYEND
        BLO MYU1
        INC <EY
        BRA MYN1
MYU1:
        DEC <EY
MYN1:
MYEND:
        RTS
ENEXT:
        LEAX 1,X
        TFR X,D
        ANDB #$1F
        BNE ENEND
        LEAX -32,X
ENEND:
        RTS
EERASE:
        LDX <EOLD
        BEQ EEREND
        LDA #$20
        STA ,X
        JSR >ENEXT
        LDA #$20
        STA ,X
        LDX <EOLD
        CMPX #$BFE0
        BHS EERCLR
        LEAX 32,X
        STA ,X
        JSR >ENEXT
        LDA #$20
        STA ,X
EERCLR:
        LDX #$0000
        STX <EOLD
EEREND:
        RTS
EDRAW:
        TST <EWAIT
        BEQ EDVIS
        RTS
EDVIS:
        LDD <EX
        SUBD <CAM
        JSR >VISIBLE
        STA <VISIBLEEN
        BNE EDONSCREEN
        RTS
EDONSCREEN:
        STB <ESX
        TST <EABDUCT
        BNE EDCLEARFULL
        LDA <EY
        ANDA #$0F
        CMPA #$0A
        BHS EDCLEARFULL
        JSR >CLEARBUF64
        BRA EDCLEARED
EDCLEARFULL:
        JSR >CLEARBUF128
EDCLEARED:
        LDY #BUFFER
        LDB <EY
        ANDB #$0F
        ASLB
        ASLB
        LEAY B,Y
        LDB <ESX
        ANDB #$07
        LDX #ARTPTRS
        LDA <EMUT
        ASLA
        LDX A,X
EARTSEL:
        JSR >EARTDRAW
        TST <EABDUCT
        BEQ EARTDONE
        LDB <ESX
        ANDB #$07
        ADDB #$03
        JSR >HUMARTDRAW
EARTDONE:
        LDA <EY
        ANDA #$F0
        LDB #$02
        MUL
        ADDD #$BE00
        TFR D,X
        LDB <ESX
        LSRB
        LSRB
        LSRB
        ABX
        STX <EOLD
        STX <EROW
        LDA #$11
        STA <COLCNT
        LDX <EROW
        LDY #BUFFER
        JSR >CLIPUPLOAD
        INC <COLCNT
        LDX <EROW
        JSR >ENEXT
        LDY #BUFFER+1
        JSR >CLIPUPLOAD
        INC <COLCNT
        LDX <EOLD
        CMPX #$BFE0
        BHS EDEND
        LEAX 32,X
        STX <EROW
        TST <EABDUCT
        BNE EDLOWER
        LDA <EY
        ANDA #$0F
        CMPA #$0A
        BHS EDLOWER
        LDA #$15
        STA <COLCNT
        BRA EDEND
EDLOWER:
        LDX <EROW
        LDY #BUFFER+64
        JSR >CLIPUPLOAD
        INC <COLCNT
        LDX <EROW
        JSR >ENEXT
        LDY #BUFFER+65
        JSR >CLIPUPLOAD
        INC <COLCNT
EDEND:
        LDA #$FF
        STA $E600
        RTS
EHIT:
        TST <EWAIT
        BNE EHEND
        LDA <LASY
        SUBA <EY
        CMPA #$07
        BHS EHEND
EHITYOK:
        LDA <LASCOL
        LDB #$08
        MUL
        ADDD <CAM
        STD <HPOS
        LDD <EX
        SUBD <HPOS
        ADDD #$0008
        ANDA #$07
        CMPD #$0030
        BHS EHEND
        JSR >ENEMYKILL
        CLR <LASACTIVE
EHEND:
        RTS
ENEMYKILL:
        LDX #ENEMYPOINTS
        LDB <EMUT
        LDA B,X
        JSR >ADDSCORE
        JSR >BXSTART
        JSR >FSTART
        LDA <EMUT
        CMPA #$03
        BNE EKNOTPOD
        JSR >PODSPLIT
EKNOTPOD:
        CLR <EABDUCT
        LDA #$FF
        STA <EWAIT
        CLR <ETARGET
        RTS
EARTDRAW:
        LDA #$0E
        MUL
        LEAX D,X
        LDD ,X++
        STD 0,Y
        LDD ,X++
        STD 4,Y
        LDD ,X++
        STD 8,Y
        LDD ,X++
        STD 12,Y
        LDD ,X++
        STD 16,Y
        LDD ,X++
        STD 20,Y
        LDD ,X++
        STD 24,Y
        LEAY 28,Y
        RTS
FSTART:
        LDA <EABDUCT
        BEQ FSEND
        STA <FALLID
        LDD <EX
        ADDD #$0003
        ANDA #$07
        STD <FX
        LDA <EY
        ADDA #$07
        STA <FY
        STA <DROPY
FSEND:
        RTS
GROUNDY:
        LDB #$F2
        BITA #$01
        BNE GYEND
        LDB #$F8
GYEND:
        RTS
HPLACE:
        JSR >HXPTR
        LDD <HPOS
        STD ,X
        RTS
FSTEP:
        LDA <FALLID
        BEQ FSTEND
        JSR >GROUNDY
        LDA <FY
        ADDA #$02
        BCS FLAND
        PSHS B
        CMPA ,S+
        BHS FLAND
        STA <FY
        RTS
FLAND:
        LDA <DROPY
        CMPA #$DC
        BLO FDEAD
        LDD <FX
        STD <HPOS
        LDA <FALLID
        JSR >HPLACE
        INC <RESCUES
        LDA #$19
        JSR >ADDSCORE
        JSR >BONUSFALL
        BRA FLCLR
FDEAD:
        LDA <FALLID
        JSR >GROUNDY
        STB <HBY
        LDD <FX
        STD <HBX
        JSR >HUMBURSTON
        LDA <FALLID
        JSR >HLOSE
FLCLR:
        CLR <FALLID
FSTEND:
        RTS
FCATCH:
        LDA <YP
        ADDA #$06
        SUBA <FY
        ADDA #$08
        CMPA #$10
        BHI FCEND
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$000E
        ANDA #$07
        SUBD <FX
        ANDA #$07
        CMPD #$0010
        BHI FCEND
        LDA <FALLID
        TST <CARRY
        BEQ FPRIMARY
        LDX #EXTRACARRY
        LDB #$01
        STB A,X
        INC <EXCOUNT
        BRA FCAWARD
FPRIMARY:
        STA <CARRY
        LDA #$01
        STA <ARMED
        STA <RESCUECARRY
FCAWARD:
        CLR <FALLID
        LDA #$32
        JSR >ADDSCORE
        JSR >BONUSFALL
FCEND:
        RTS
RETURNH:
        LDA <CARRY
        JSR >GROUNDY
        TFR B,A
        SUBA #$06
        CMPA <YP
        BHI RCLIMB
        TST <ARMED
        BEQ REND
        LDA <KEYS
        BITA #$08
        BEQ REND
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0006
        ANDA #$07
        STD <HPOS
        LDA <CARRY
        STA <SAFEID
        JSR >HPLACE
        CLR <CARRY
        CLR <ARMED
        INC <RESCUES
        TST <RESCUECARRY
        BEQ REND
        CLR <RESCUECARRY
        LDA #$32
        JSR >ADDSCORE
        JSR >BONUSLAND
        RTS
RCLIMB:
        SUBA #$0C
        CMPA <YP
        BLO REND
        LDA #$01
        STA <ARMED
REND:
        RTS
SAFECHK:
        LDA <SAFEID
        BEQ SAEND
        LDA <YP
        CMPA #$E0
        BLO SACLR
        LDA <SAFEID
        JSR >HGETX
        STD <HPOS
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$000E
        ANDA #$07
        SUBD <HPOS
        ANDA #$07
        CMPD #$0010
        BLS SAEND
SACLR:
        CLR <SAFEID
SAEND:
        RTS
FERASE:
        LDX <FOLD
        BEQ FEEND
        LDA #$20
        STA ,X
        JSR >ENEXT
        LDA #$20
        STA ,X
        LDX <FOLD
        CMPX #$BFE0
        BHS FECLR
        LEAX 32,X
        LDA #$20
        STA ,X
        JSR >ENEXT
        LDA #$20
        STA ,X
FECLR:
        LDX #$0000
        STX <FOLD
FEEND:
        RTS
FDRAW:
        TST <FALLID
        BNE FDGO
        RTS
FDGO:
        LDD <FX
        SUBD <CAM
        JSR >VISIBLE
        BNE FDONSCREEN
        RTS
FDONSCREEN:
        STB <HSX
        LDA <FY
        ANDA #$0F
        CMPA #$09
        BHS FDCLEARFULL
        JSR >CLEARBUF64
        BRA FDCLEARED
FDCLEARFULL:
        JSR >CLEARBUF128
FDCLEARED:
        LDY #BUFFER
        LDB <FY
        ANDB #$0F
        ASLB
        ASLB
        LEAY B,Y
        LDB <HSX
        ANDB #$07
        JSR >HUMARTDRAW
        LDA <FY
        ANDA #$F0
        LDB #$02
        MUL
        ADDD #$BE00
        TFR D,X
        LDB <HSX
        LSRB
        LSRB
        LSRB
        ABX
        STX <FOLD
        STX <EROW
        LDA <FALLID
        ASLA
        ADDA #$0B
        STA <COLCNT
        LDX <EROW
        LDY #EBUF0
        JSR >CLIPUPLOAD
        INC <COLCNT
        LDX <EROW
        JSR >ENEXT
        LDY #EBUF1
        JSR >CLIPUPLOAD
        INC <COLCNT
        LDX <FOLD
        CMPX #$BFE0
        BHS FDEND
        LEAX 32,X
        STX <EROW
        LDA #$1E
        STA <COLCNT
        LDA <FY
        ANDA #$0F
        CMPA #$09
        BHS FDLOWER
        LDA #$20
        STA <COLCNT
        BRA FDEND
FDLOWER:
        LDX <EROW
        LDY #EBUF64
        JSR >CLIPUPLOAD
        INC <COLCNT
        LDX <EROW
        JSR >ENEXT
        LDY #EBUF65
        JSR >CLIPUPLOAD
        INC <COLCNT
FDEND:
        LDA #$FF
        STA $E600
        RTS
BXSTART:
        LDD <EX
        ADDD #$0004
        ANDA #$07
        STD <BXWORLD
        LDA <EY
        ADDA #$02
        STA <BYCENTER
        LDA #$01
        STA <BAGE
        RTS
BXADV:
        TST <BAGE
        BEQ BXADVEND
        INC <BAGE
        LDA <BAGE
        CMPA #$10
        BLO BXADVEND
        CLR <BAGE
BXADVEND:
        RTS
; Restore recorded original screen cells before releasing loans. 68 three-byte records.
BXERASE:
        TST <BXCOUNT
        BEQ BXEREND
        PSHS B
        LDB <BXCOUNT
        LDY #BXRECORD
BXERLOOP:
        LDX ,Y
        LDA 2,Y
        STA ,X
        LEAY 3,Y
        DECB
        BNE BXERLOOP
        CLR <BXCOUNT
        PULS B
BXEREND:
        TST <LOANCOUNT
        BEQ BXERDONE
        JSR >LOANRELEASE
BXERDONE:
        RTS
BXDRAW:
        LDA <BAGE
        BNE BXACTIVE
        RTS
BXACTIVE:
        CMPA #$01
        BNE BXSPREAD
        RTS
BXSPREAD:
        PSHS A
        LDD <BXWORLD
        SUBD <CAM
        STD <HITPOS
        PULS A
        DECA
        LDB #$3A
        MUL
        LDX #BXFRAMES
        LEAX D,X
        STX <BXPTR
        LDA #$1D
        STA <BXLEFT
BXLOOP:
        LDX <BXPTR
        LDB ,X+
        SEX
        ADDD <HITPOS
        ANDA #$07
        STB <BXX
        TFR A,B
        LDA ,X+
        STX <BXPTR
        CMPB #$00
        BNE BXNEXT
        BITA #$80
        BNE BXYNEG
        ADDA <BYCENTER
        BHS BXYOK
        BRA BXNEXT
BXYNEG:
        ADDA <BYCENTER
        BHS BXNEXT
BXYOK:
        CMPA #$20
        BLO BXNEXT
        STA <BYY
        JSR >BXPIXOK
BXNEXT:
        DEC <BXLEFT
        BNE BXLOOP
        LDA #$FF
        STA $E600
        RTS
BXPIX:
        LDA <BYY
        CMPA #$20
        BHS BXPIXOK
        RTS
BXPIXOK:
        LDA <BXX
        ANDA #$07
        LDX #BXINVBIT
        LDA A,X
        STA <BXMASK
        LDB <BYY
        ANDB #$F0
        CLRA
        ASLB
        ROLA
        ADDA #$BE
        TFR D,X
        LDB <BXX
        LSRB
        LSRB
        LSRB
        ABX
        JSR >OVALLOC
        BNE BXSET
        RTS
BXSET:
        LDX <BXCELL
        LDA <BYY
        ANDA #$0F
        COMA
        STA $E600
        LDA $2400,X
        ANDA <BXMASK
        STA $2400,X
        RTS
BXCOPY:
        LDA ,X
        CMPA #$20
        BEQ BXBLANK
        JMP >BXNONBLANK
BXBLANK:
        LDA <BXCODE
        STA ,X
        LDA #$FF
        LEAX $2400,X
        LDB #$FF
        STB $E600
        STA ,X
        LDB #$FE
        STB $E600
        STA ,X
        LDB #$FD
        STB $E600
        STA ,X
        LDB #$FC
        STB $E600
        STA ,X
        LDB #$FB
        STB $E600
        STA ,X
        LDB #$FA
        STB $E600
        STA ,X
        LDB #$F9
        STB $E600
        STA ,X
        LDB #$F8
        STB $E600
        STA ,X
        LDB #$F7
        STB $E600
        STA ,X
        LDB #$F6
        STB $E600
        STA ,X
        LDB #$F5
        STB $E600
        STA ,X
        LDB #$F4
        STB $E600
        STA ,X
        LDB #$F3
        STB $E600
        STA ,X
        LDB #$F2
        STB $E600
        STA ,X
        LDB #$F1
        STB $E600
        STA ,X
        LDB #$F0
        STB $E600
        STA ,X
        LEAX -$2400,X
        RTS
BXNONBLANK:
        LDY #BXRAW
        LEAX $2400,X
        LDB #$FF
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$FE
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$FD
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$FC
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$FB
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$FA
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F9
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F8
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F7
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F6
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F5
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F4
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F3
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F2
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F1
        STB $E600
        LDA ,X
        STA ,Y+
        LDB #$F0
        STB $E600
        LDA ,X
        STA ,Y+
        LEAX -$2400,X
        LDA <BXCODE
        STA ,X
        LDY #BXRAW
        LEAX $2400,X
        LDB #$FF
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$FE
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$FD
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$FC
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$FB
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$FA
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F9
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F8
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F7
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F6
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F5
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F4
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F3
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F2
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F1
        STB $E600
        LDA ,Y+
        STA ,X
        LDB #$F0
        STB $E600
        LDA ,Y+
        STA ,X
        LEAX -$2400,X
        RTS
BXBIT:
        FCB $80,$40,$20,$10,$08,$04,$02,$01
BXINVBIT:
        FCB $7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE
; 68 overlay codes: 11 fixed, up to 57 allocated dynamically.
BXCODES:
        FCB $1E,$1F,$76,$77,$78,$79,$7A,$7B,$7C,$7D,$7E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
BXRAW:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
; 204 bytes, 68 records of screen address (16 bit) and original character code.
BXRECORD:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
EINITIAL:
        FCB $00,$28,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$74,$48,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$F4,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06,$A4,$78,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$04,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$BC,$50,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$84,$64,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$3C,$40,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$C8,$4E,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$07,$58,$5A,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$B4,$69,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$A4,$7D,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$34,$40,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$38,$6E,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06,$54,$5E,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$D2,$58,$00,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$20,$80,$60,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$DC,$A0,$A0,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$28,$50,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$71,$61,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$BA,$72,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$83,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$4C,$94,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$28,$5A,$FF,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06,$28,$96,$FF,$00,$00,$02,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$82,$46,$FF,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$82,$66,$FF,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$82,$86,$FF,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$07,$82,$A6,$FF,$00,$00,$03,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$04,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$64,$FF,$00,$00,$05,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT0:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT1:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT2:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT3:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT4:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT5:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT6:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT7:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT8:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT9:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT10:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT11:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT12:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT13:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT14:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT15:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT16:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT17:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT18:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT19:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT20:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT21:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT22:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT23:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT24:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT25:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT26:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT27:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT28:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT29:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT30:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT31:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT32:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT33:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT34:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT35:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT36:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT37:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT38:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT39:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT40:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXT41:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
ECONTEXTEND:
ENEMYINIT:
        LDX #EINITIAL
        LDY #ECONTEXT0
MILOOP:
        LDD ,X++
        STD ,Y++
        CMPY #ECONTEXTEND
        BNE MILOOP
        LDX #BOMBVY
        LDD #$0000
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        JSR >WAVESETUP
        TST <SPACEWORLD
        BEQ EINITEND
        JMP >SPACEMUTATE
EINITEND:
        RTS
MULTIINIT:
        JSR >ENEMYINIT
HUMANINIT:
        JSR >EXRESET
        CLR <HBT
        LDD #$0070
        STD <H1X
        CLR <H1LOST
        LDD #$04B0
        STD <H2X
        CLR <H2LOST
        LDD #$0230
        STD <H3X
        CLR <H3LOST
        LDD #$06E0
        STD <H4X
        CLR <H4LOST
        LDD #$0140
        STD <H5X
        CLR <H5LOST
        LDD #$02F8
        STD <H6X
        CLR <H6LOST
        LDD #$03C0
        STD <H7X
        CLR <H7LOST
        LDD #$0578
        STD <H8X
        CLR <H8LOST
        LDD #$0622
        STD <H9X
        CLR <H9LOST
        LDD #$0794
        STD <H10X
        CLR <H10LOST
        RTS
ECTXPTR:
        LDB <EINDEX
        ASLB
        LDX #ECTABLE
        LDX B,X
        RTS
ECTABLE:
        FDB ECONTEXT0
        FDB ECONTEXT1
        FDB ECONTEXT2
        FDB ECONTEXT3
        FDB ECONTEXT4
        FDB ECONTEXT5
        FDB ECONTEXT6
        FDB ECONTEXT7
        FDB ECONTEXT8
        FDB ECONTEXT9
        FDB ECONTEXT10
        FDB ECONTEXT11
        FDB ECONTEXT12
        FDB ECONTEXT13
        FDB ECONTEXT14
        FDB ECONTEXT15
        FDB ECONTEXT16
        FDB ECONTEXT17
        FDB ECONTEXT18
        FDB ECONTEXT19
        FDB ECONTEXT20
        FDB ECONTEXT21
        FDB ECONTEXT22
        FDB ECONTEXT23
        FDB ECONTEXT24
        FDB ECONTEXT25
        FDB ECONTEXT26
        FDB ECONTEXT27
        FDB ECONTEXT28
        FDB ECONTEXT29
        FDB ECONTEXT30
        FDB ECONTEXT31
        FDB ECONTEXT32
        FDB ECONTEXT33
        FDB ECONTEXT34
        FDB ECONTEXT35
        FDB ECONTEXT36
        FDB ECONTEXT37
        FDB ECONTEXT38
        FDB ECONTEXT39
        FDB ECONTEXT40
        FDB ECONTEXT41
ELOAD:
        LDD 0,X
        STD <EX
        LDA 2,X
        STA <EY
        LDA 3,X
        STA <EWAIT
        LDD 4,X
        STD <ETARGET
        LDA 6,X
        STA <EMUT
        LDD 7,X
        STD <BAGE
        LDD 9,X
        STD <BXWORLD+1
        LDD 11,X
        STD <FALLID
        LDD 13,X
        STD <FX+1
        LDA 15,X
        STA <DROPY
        RTS
ESAVE:
        JSR >ECTXPTR
ESAVEFROMX:
        LDD <EX
        STD 0,X
        LDA <EY
        STA 2,X
        LDA <EWAIT
        STA 3,X
        LDD <ETARGET
        STD 4,X
        LDA <EMUT
        STA 6,X
        LDD <BAGE
        STD 7,X
        LDD <BXWORLD+1
        STD 9,X
        LDD <FALLID
        STD 11,X
        LDD <FX+1
        STD 13,X
        LDA <DROPY
        STA 15,X
        RTS
ALLFSTEPLOADCTX:
        LDD 11,X
        STD <FALLID
        LDD 13,X
        STD <FX+1
        LDA 15,X
        STA <DROPY
        RTS
ALLFSTEPSAVECTX:
        JSR >ECTXPTR
ALLFSTEPSAVECTXFROMX:
        LDA <FALLID
        STA 11,X
        LDA <FY
        STA 14,X
        RTS
ALLCATCHLOADCTX:
        LDD 11,X
        STD <FALLID
        LDD 13,X
        STD <FX+1
        LDA 15,X
        STA <DROPY
        RTS
ALLCATCHSAVECTX:
        JSR >ECTXPTR
ALLCATCHSAVECTXFROMX:
        LDA <FALLID
        STA 11,X
        RTS
ALLSTEPLOADCTX:
        LDD 0,X
        STD <EX
        LDA 2,X
        STA <EY
        LDA 3,X
        STA <EWAIT
        LDD 4,X
        STD <ETARGET
        LDA 6,X
        STA <EMUT
        LDA 7,X
        STA <BAGE
        RTS
ALLSTEPSAVECTX:
        JSR >ECTXPTR
ALLSTEPSAVECTXFROMX:
        LDD <EX
        STD 0,X
        LDA <EY
        STA 2,X
        LDA <EWAIT
        STA 3,X
        LDD <ETARGET
        STD 4,X
        LDA <EMUT
        STA 6,X
        LDA <BAGE
        STA 7,X
        RTS
ALLHITLOADCTX:
        LDD 0,X
        STD <EX
        LDA 2,X
        STA <EY
        LDA 3,X
        STA <EWAIT
        LDD 4,X
        STD <ETARGET
        LDA 6,X
        STA <EMUT
        LDD 7,X
        STD <BAGE
        LDD 9,X
        STD <BXWORLD+1
        LDD 11,X
        STD <FALLID
        LDD 13,X
        STD <FX+1
        LDA 15,X
        STA <DROPY
        RTS
ALLHITSAVECTX:
        JSR >ECTXPTR
ALLHITSAVECTXFROMX:
        LDA <EWAIT
        STA 3,X
        LDD <ETARGET
        STD 4,X
        LDD <BAGE
        STD 7,X
        LDD <BXWORLD+1
        STD 9,X
        LDD <FALLID
        STD 11,X
        LDD <FX+1
        STD 13,X
        LDA <DROPY
        STA 15,X
        RTS
ALLDRAWLOADCTX:
        LDD 0,X
        STD <EX
        LDA 2,X
        STA <EY
        LDA 3,X
        STA <EWAIT
        LDA 5,X
        STA <EABDUCT
        LDA 6,X
        STA <EMUT
        LDD 11,X
        STD <FALLID
        LDD 13,X
        STD <FX+1
        RTS
ALLBURSTLOADCTX:
        LDD 7,X
        STD <BAGE
        LDD 9,X
        STD <BXWORLD+1
        RTS
ALLRADARLOADCTX:
        LDD 0,X
        STD <EX
        LDA 2,X
        STA <EY
        LDA 3,X
        STA <EWAIT
        LDA 5,X
        STA <EABDUCT
        LDA 6,X
        STA <EMUT
        LDD 11,X
        STD <FALLID
        LDD 13,X
        STD <FX+1
        RTS
ALLFSTEP:
        CLR <EINDEX
        LDX #ECONTEXT0
ALLFSTEPITER:
        LDA 11,X
        BEQ ALLFSTEPNEXT
ALLFSTEPLOOP:
        PSHS X
        JSR >ALLFSTEPPROCESS
        PULS X
ALLFSTEPNEXT:
        LEAX 16,X
        INC <EINDEX
        CMPX #ECONTEXTEND
        BNE ALLFSTEPITER
        RTS
ALLFSTEPPROCESS:
        JSR >ALLFSTEPLOADCTX
        JSR >FSTEP
        LDX 2,S
        JMP >ALLFSTEPSAVECTXFROMX
ALLFSTEPSKIP:
        RTS
ALLCATCH:
        CLR <EINDEX
        LDX #ECONTEXT0
ALLCATCHITER:
        LDA 11,X
        BEQ ALLCATCHNEXT
ALLCATCHLOOP:
        PSHS X
        JSR >ALLCATCHPROCESS
        PULS X
ALLCATCHNEXT:
        LEAX 16,X
        INC <EINDEX
        CMPX #ECONTEXTEND
        BNE ALLCATCHITER
        RTS
ALLCATCHPROCESS:
        JSR >ALLCATCHLOADCTX
        JSR >FCATCH
        LDX 2,S
        JMP >ALLCATCHSAVECTXFROMX
ALLCATCHSKIP:
        RTS
ALLSTEP:
        CLR <EINDEX
        LDX #ECONTEXT0
ALLSTEPITER:
        LDA 3,X
        BEQ ALLSTEPDO
        CMPA #$FF
        BEQ ALLSTEPDORMANT
        DECA
        STA 3,X
        BRA ALLSTEPNEXT
ALLSTEPDORMANT:
        LDA 7,X
        BEQ ALLSTEPNEXT
ALLSTEPDO:
ALLSTEPLOOP:
        PSHS X
        JSR >ALLSTEPPROCESS
        PULS X
ALLSTEPNEXT:
        LEAX 16,X
        INC <EINDEX
        CMPX #ECONTEXTEND
        BNE ALLSTEPITER
        RTS
ALLSTEPPROCESS:
        JSR >ALLSTEPLOADCTX
        JSR >BXADV
        JSR >ESTEP
        LDX 2,S
        JMP >ALLSTEPSAVECTXFROMX
ALLSTEPSKIP:
        RTS
ALLHIT:
        TST <LASACTIVE
        BNE ALLHITGO
        RTS
ALLHITGO:
        CLR <EINDEX
        LDX #ECONTEXT0
ALLHITITER:
        LDA 3,X
        BEQ ALLHITDO
        BRA ALLHITNEXT
ALLHITDO:
ALLHITLOOP:
        TST <LASACTIVE
        BEQ ALLHITNEXT
        LDA <LASY
        SUBA 2,X
        CMPA #$07
        BHS ALLHITNEXT
        PSHS X
        JSR >ALLHITPROCESS
        PULS X
ALLHITNEXT:
        LEAX 16,X
        INC <EINDEX
        CMPX #ECONTEXTEND
        BNE ALLHITITER
        RTS
ALLHITPROCESS:
        JSR >ALLHITLOADCTX
        JSR >EHITYOK
        LDX 2,S
        JMP >ALLHITSAVECTXFROMX
ALLHITSKIP:
        RTS
ALLDRAW:
        LDX #ECONTEXT0
ALLDRAWITER:
        LDA 3,X
        BEQ ALLDRAWDO
        LDA 11,X
        BEQ ALLDRAWNEXT
ALLDRAWDO:
ALLDRAWLOOP:
        LDA 11,X
        BNE ALLDRAWLOAD
        LDD ,X
        SUBD <CAM
        ADDD #$0008
        ANDA #$07
        CMPD #$0108
        BHS ALLDRAWNEXT
ALLDRAWLOAD:
        PSHS X
        JSR >ALLDRAWPROCESS
        PULS X
ALLDRAWNEXT:
        LEAX 16,X
        CMPX #ECONTEXTEND
        BNE ALLDRAWITER
        LDA #$2A
        STA <EINDEX
        RTS
ALLDRAWPROCESS:
        JSR >ALLDRAWLOADCTX
        JSR >FDRAW
        JMP >EDRAW
ALLDRAWSKIP:
        RTS
ALLBURST:
        LDX #ECONTEXT0
ALLBURSTITER:
        LDA 7,X
        BEQ ALLBURSTNEXT
ALLBURSTLOOP:
        LDD 8,X
        SUBD <CAM
        ADDD #$0040
        ANDA #$07
        CMPD #$0180
        BHS ALLBURSTNEXT
        PSHS X
        JSR >ALLBURSTPROCESS
        PULS X
ALLBURSTNEXT:
        LEAX 16,X
        CMPX #ECONTEXTEND
        BNE ALLBURSTITER
        LDA #$2A
        STA <EINDEX
        RTS
ALLBURSTPROCESS:
        JSR >ALLBURSTLOADCTX
        JMP >BXDRAW
ALLBURSTSKIP:
        RTS
ALLRADAR:
        LDX #ECONTEXT0
ALLRADARITER:
        LDA 3,X
        BEQ ALLRADARDO
        LDA 11,X
        BEQ ALLRADARNEXT
ALLRADARDO:
ALLRADARLOOP:
        PSHS X
        JSR >ALLRADARPROCESS
        PULS X
ALLRADARNEXT:
        LEAX 16,X
        CMPX #ECONTEXTEND
        BNE ALLRADARITER
        LDA #$2A
        STA <EINDEX
        RTS
ALLRADARPROCESS:
        JSR >ALLRADARLOADCTX
        JMP >RADOBJECT
ALLRADARSKIP:
        RTS
CATCHONE:
        TST <FALLID
        BEQ CATCHEND
        JSR >FCATCH
CATCHEND:
        RTS
HITONE:
        TST <LASACTIVE
        BEQ HITEND
        JSR >EHIT
HITEND:
        RTS
RADOBJECT:
        TST <FALLID
        BEQ RNFALL
        LDA <FY
        JSR >RY
        LDD <FX
        JSR >RPOINT
RNFALL:
        TST <EWAIT
        BNE RNENEMY
        LDA <EY
        JSR >RY
        LDD <EX
        ADDD #$0004
        ANDA #$07
        JSR >RPOINT
        TST <EABDUCT
        BEQ RNEAB
        INC <RRY
        LDD <EX
        ADDD #$0004
        ANDA #$07
        JSR >RPOINT
RNEAB:
        LDA <EMUT
        CMPA #$01
        BNE RNENEMY
        LDD <EX
        ADDD #$0014
        ANDA #$07
        JSR >RPOINT
RNENEMY:
        RTS
; 11 fixed slots plus up to 57 loans from unreferenced terrain slots; cap 68. Actual capacity depends on current terrain. Never borrow pinned TSCREEN codes.
OVALLOC:
        CLR <OVRAW
OVALLOC0:
        STX <BXCELL
        LDA ,X
        LDU #OVCLASS
        LDB A,U
        BNE OVEXIST
OVNEW:
        LDB <BXCOUNT
        CMPB #$0B
        BLO OVSPACE
        CMPB #$44
        BHS OVFAIL
        PSHS D,X
        JSR >LOAN
        PULS D,X
        BNE OVSPACE
OVFAIL:
        INC <OVMISS
        CLRA
        RTS
OVEXIST:
        CLR <OVRAW
        LDU #OVVALID
        CLRB
        STB A,U
        BRA OVYES
OVSPACE:
        PSHS A
        LDA #$03
        MUL
        LDY #BXRECORD
        LEAY D,Y
        STX ,Y
        PULS A
        STA 2,Y
        LDB <BXCOUNT
        LDY #BXCODES
        LDA B,Y
        STA <BXCODE
        INC <BXCOUNT
        TST <OVRAW
        BNE OVYES
        LDU #OVVALID
        CLRB
        STB A,U
        JSR >BXCOPY
OVYES:
        LDA #$01
        RTS
; Loan only physical terrain codes not referenced in TSCREEN. Invalidate old atlas mapping before reuse.
LOAN:
        TST <LOANCOUNT
        BNE LOANFIND
LOANCLR:
        JSR >TNCLEAR
        LDX #TSCREEN
        LDU #TNEED
        LDB #$01
LOANPIN:
        LDA ,X+
        STB A,U
        LDA ,X+
        STB A,U
        LDA ,X+
        STB A,U
        LDA ,X+
        STB A,U
        CMPX #TSCREENEND
        BNE LOANPIN
        LDA #$21
        STA <LOANCURSOR
LOANFIND:
        LDA <LOANCURSOR
        CMPA #$5A
        BHS LOANEMPTY
        LDX #TNEED
LOANSCAN:
        CMPA #$5A
        BHS LOANFAIL
        LDB A,X
        BEQ LOANFOUND
        INCA
        BRA LOANSCAN
LOANFAIL:
        STA <LOANCURSOR
LOANEMPTY:
        CLRA
        RTS
LOANFOUND:
        TFR A,B
        INCA
        STA <LOANCURSOR
        LDX #BXCODES
        LDA <BXCOUNT
        STB A,X
        LDX #TRMAP
        LDA B,X
        BEQ LOANCLASS
        PSHS B
        CLRB
        LDX #TVMAP
        STB A,X
        PULS B
        LDX #TRMAP
        CLRA
        STA B,X
        LDX #OVVALID
        STA B,X
LOANCLASS:
        LDX #OVCLASS
        LDA #$01
        STA B,X
        INC <LOANCOUNT
        LDA #$01
        RTS
LOANRELEASE:
        LDX #BXCODES
        LEAX <11,X
        LDU #OVCLASS
        CLRB
LOANRELLOOP:
        LDA ,X+
        STB A,U
        DEC <LOANCOUNT
        BNE LOANRELLOOP
        RTS
; Compose nonempty sprite tiles with underlying graphics. Existing overlay shadow avoids unchanged writes.
OVTILE:
        CMPX #$BE40
        BHS OVTILEOK
        RTS
OVTILEOK:
        STY <OVY
        LDA 0,Y
        ORA 4,Y
        ORA 8,Y
        ORA 12,Y
        BNE OVHAVE
        LDA 16,Y
        ORA 20,Y
        ORA 24,Y
        ORA 28,Y
        BNE OVHAVE
        LDA 32,Y
        ORA 36,Y
        ORA 40,Y
        ORA 44,Y
        BNE OVHAVE
        LDA 48,Y
        ORA 52,Y
        ORA 56,Y
        ORA 60,Y
        BNE OVHAVE
        RTS
OVHAVE:
        LDA #$01
        STA <OVRAW
        JSR >OVALLOC0
        BEQ OVRETURN
        TST <OVRAW
        BEQ OVWRITE
        JMP >OVFULL
OVRETURN:
        RTS
OVWRITE:
        LDX <BXCELL
        LDY <OVY
        LEAX $2400,X
        LDA 0,Y
        BEQ OVSKIPROW0
        COMA
        LDB #$FF
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW0:
        LDA 4,Y
        BEQ OVSKIPROW1
        COMA
        LDB #$FE
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW1:
        LDA 8,Y
        BEQ OVSKIPROW2
        COMA
        LDB #$FD
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW2:
        LDA 12,Y
        BEQ OVSKIPROW3
        COMA
        LDB #$FC
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW3:
        LDA 16,Y
        BEQ OVSKIPROW4
        COMA
        LDB #$FB
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW4:
        LDA 20,Y
        BEQ OVSKIPROW5
        COMA
        LDB #$FA
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW5:
        LDA 24,Y
        BEQ OVSKIPROW6
        COMA
        LDB #$F9
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW6:
        LDA 28,Y
        BEQ OVSKIPROW7
        COMA
        LDB #$F8
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW7:
        LDA 32,Y
        BEQ OVSKIPROW8
        COMA
        LDB #$F7
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW8:
        LDA 36,Y
        BEQ OVSKIPROW9
        COMA
        LDB #$F6
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW9:
        LDA 40,Y
        BEQ OVSKIPROW10
        COMA
        LDB #$F5
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW10:
        LDA 44,Y
        BEQ OVSKIPROW11
        COMA
        LDB #$F4
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW11:
        LDA 48,Y
        BEQ OVSKIPROW12
        COMA
        LDB #$F3
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW12:
        LDA 52,Y
        BEQ OVSKIPROW13
        COMA
        LDB #$F2
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW13:
        LDA 56,Y
        BEQ OVSKIPROW14
        COMA
        LDB #$F1
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW14:
        LDA 60,Y
        BEQ OVSKIPROW15
        COMA
        LDB #$F0
        STB $E600
        ANDA ,X
        STA ,X
OVSKIPROW15:
        LEAX -$2400,X
        RTS
OVFULL:
        LDX <BXCELL
        LDA ,X
        LDY <OVY
        CMPA #$20
        BNE OVBASE
        JMP >OVREADY
OVBASE:
        CMPA #$5F
        BNE OVBASEOTHER
        LDX #HUDLINE
        JMP >OVMERGEPLAIN
OVBASEOTHER:
        CMPA #$0E
        BHS OVTERRAIN
        DECA
        LDB #$10
        MUL
        LDX #SHIPSHADOW
        LEAX D,X
        JMP >OVMERGEPLAIN
OVTERRAIN:
        LDX #TRMAP
        LDA A,X
        SUBA #$21
        LDB #$10
        MUL
        LDX #TERRGLYPHS
        LEAX D,X
        LDA ,X+
        COMA
        ORA 0,Y
        STA 0,Y
        LDA ,X+
        COMA
        ORA 4,Y
        STA 4,Y
        LDA ,X+
        COMA
        ORA 8,Y
        STA 8,Y
        LDA ,X+
        COMA
        ORA 12,Y
        STA 12,Y
        LDA ,X+
        COMA
        ORA 16,Y
        STA 16,Y
        LDA ,X+
        COMA
        ORA 20,Y
        STA 20,Y
        LDA ,X+
        COMA
        ORA 24,Y
        STA 24,Y
        LDA ,X+
        COMA
        ORA 28,Y
        STA 28,Y
        LDA ,X+
        COMA
        ORA 32,Y
        STA 32,Y
        LDA ,X+
        COMA
        ORA 36,Y
        STA 36,Y
        LDA ,X+
        COMA
        ORA 40,Y
        STA 40,Y
        LDA ,X+
        COMA
        ORA 44,Y
        STA 44,Y
        LDA ,X+
        COMA
        ORA 48,Y
        STA 48,Y
        LDA ,X+
        COMA
        ORA 52,Y
        STA 52,Y
        LDA ,X+
        COMA
        ORA 56,Y
        STA 56,Y
        LDA ,X+
        COMA
        ORA 60,Y
        STA 60,Y
        JMP >OVREADY
OVMERGEPLAIN:
        LDA ,X+
        ORA 0,Y
        STA 0,Y
        LDA ,X+
        ORA 4,Y
        STA 4,Y
        LDA ,X+
        ORA 8,Y
        STA 8,Y
        LDA ,X+
        ORA 12,Y
        STA 12,Y
        LDA ,X+
        ORA 16,Y
        STA 16,Y
        LDA ,X+
        ORA 20,Y
        STA 20,Y
        LDA ,X+
        ORA 24,Y
        STA 24,Y
        LDA ,X+
        ORA 28,Y
        STA 28,Y
        LDA ,X+
        ORA 32,Y
        STA 32,Y
        LDA ,X+
        ORA 36,Y
        STA 36,Y
        LDA ,X+
        ORA 40,Y
        STA 40,Y
        LDA ,X+
        ORA 44,Y
        STA 44,Y
        LDA ,X+
        ORA 48,Y
        STA 48,Y
        LDA ,X+
        ORA 52,Y
        STA 52,Y
        LDA ,X+
        ORA 56,Y
        STA 56,Y
        LDA ,X+
        ORA 60,Y
        STA 60,Y
OVREADY:
        LDB <BXCODE
        LDA #$10
        MUL
        LDU #OVSHADOW
        LEAU D,U
        LDB <BXCODE
        LDX #OVVALID
        LDA B,X
        BEQ OVUNCACHED
        JMP >OVCACHEWRITE
OVUNCACHED:
        LDA #$01
        STA B,X
        LDX <BXCELL
        LDA <BXCODE
        STA ,X
        LEAX $2400,X
        LDA 0,Y
        STA 0,U
        COMA
        LDB #$FF
        STB $E600
        STA ,X
        LDA 4,Y
        STA 1,U
        COMA
        LDB #$FE
        STB $E600
        STA ,X
        LDA 8,Y
        STA 2,U
        COMA
        LDB #$FD
        STB $E600
        STA ,X
        LDA 12,Y
        STA 3,U
        COMA
        LDB #$FC
        STB $E600
        STA ,X
        LDA 16,Y
        STA 4,U
        COMA
        LDB #$FB
        STB $E600
        STA ,X
        LDA 20,Y
        STA 5,U
        COMA
        LDB #$FA
        STB $E600
        STA ,X
        LDA 24,Y
        STA 6,U
        COMA
        LDB #$F9
        STB $E600
        STA ,X
        LDA 28,Y
        STA 7,U
        COMA
        LDB #$F8
        STB $E600
        STA ,X
        LDA 32,Y
        STA 8,U
        COMA
        LDB #$F7
        STB $E600
        STA ,X
        LDA 36,Y
        STA 9,U
        COMA
        LDB #$F6
        STB $E600
        STA ,X
        LDA 40,Y
        STA 10,U
        COMA
        LDB #$F5
        STB $E600
        STA ,X
        LDA 44,Y
        STA 11,U
        COMA
        LDB #$F4
        STB $E600
        STA ,X
        LDA 48,Y
        STA 12,U
        COMA
        LDB #$F3
        STB $E600
        STA ,X
        LDA 52,Y
        STA 13,U
        COMA
        LDB #$F2
        STB $E600
        STA ,X
        LDA 56,Y
        STA 14,U
        COMA
        LDB #$F1
        STB $E600
        STA ,X
        LDA 60,Y
        STA 15,U
        COMA
        LDB #$F0
        STB $E600
        STA ,X
        JMP >OVCOMMIT
OVCACHEWRITE:
        LDX #HUDTEMP
        LDA 0,Y
        CMPA 0,U
        BEQ OVCS0
        STA 0,U
        COMA
        LDB #$FF
        STB ,X+
        STA ,X+
OVCS0:
        LDA 4,Y
        CMPA 1,U
        BEQ OVCS1
        STA 1,U
        COMA
        LDB #$FE
        STB ,X+
        STA ,X+
OVCS1:
        LDA 8,Y
        CMPA 2,U
        BEQ OVCS2
        STA 2,U
        COMA
        LDB #$FD
        STB ,X+
        STA ,X+
OVCS2:
        LDA 12,Y
        CMPA 3,U
        BEQ OVCS3
        STA 3,U
        COMA
        LDB #$FC
        STB ,X+
        STA ,X+
OVCS3:
        LDA 16,Y
        CMPA 4,U
        BEQ OVCS4
        STA 4,U
        COMA
        LDB #$FB
        STB ,X+
        STA ,X+
OVCS4:
        LDA 20,Y
        CMPA 5,U
        BEQ OVCS5
        STA 5,U
        COMA
        LDB #$FA
        STB ,X+
        STA ,X+
OVCS5:
        LDA 24,Y
        CMPA 6,U
        BEQ OVCS6
        STA 6,U
        COMA
        LDB #$F9
        STB ,X+
        STA ,X+
OVCS6:
        LDA 28,Y
        CMPA 7,U
        BEQ OVCS7
        STA 7,U
        COMA
        LDB #$F8
        STB ,X+
        STA ,X+
OVCS7:
        LDA 32,Y
        CMPA 8,U
        BEQ OVCS8
        STA 8,U
        COMA
        LDB #$F7
        STB ,X+
        STA ,X+
OVCS8:
        LDA 36,Y
        CMPA 9,U
        BEQ OVCS9
        STA 9,U
        COMA
        LDB #$F6
        STB ,X+
        STA ,X+
OVCS9:
        LDA 40,Y
        CMPA 10,U
        BEQ OVCS10
        STA 10,U
        COMA
        LDB #$F5
        STB ,X+
        STA ,X+
OVCS10:
        LDA 44,Y
        CMPA 11,U
        BEQ OVCS11
        STA 11,U
        COMA
        LDB #$F4
        STB ,X+
        STA ,X+
OVCS11:
        LDA 48,Y
        CMPA 12,U
        BEQ OVCS12
        STA 12,U
        COMA
        LDB #$F3
        STB ,X+
        STA ,X+
OVCS12:
        LDA 52,Y
        CMPA 13,U
        BEQ OVCS13
        STA 13,U
        COMA
        LDB #$F2
        STB ,X+
        STA ,X+
OVCS13:
        LDA 56,Y
        CMPA 14,U
        BEQ OVCS14
        STA 14,U
        COMA
        LDB #$F1
        STB ,X+
        STA ,X+
OVCS14:
        LDA 60,Y
        CMPA 15,U
        BEQ OVCS15
        STA 15,U
        COMA
        LDB #$F0
        STB ,X+
        STA ,X+
OVCS15:
        CMPX #HUDTEMP
        BEQ OVNODIRTY
        PSHS X,Y
        LDX <BXCELL
        LDA <BXCODE
        STA ,X
        LEAX $2400,X
        LDY #HUDTEMP
OVDIRTYLOOP:
        LDD ,Y++
        STA $E600
        STB ,X
        CMPY ,S
        BNE OVDIRTYLOOP
        PULS D,Y
        BRA OVCOMMIT
OVNODIRTY:
        LDX <BXCELL
        LDA <BXCODE
        STA ,X
        RTS
OVCOMMIT:
        LEAX -$2400,X
        RTS
OVINIT:
        LDX #OVVALID
        LDD #$0000
OVZ:
        STD ,X++
        CMPX #OVSHADOW
        BNE OVZ
        RTS
OVCLASS:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$01,$01,$01,$01,$01,$01,$01,$01,$00
OVVALID:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
OVSHADOW:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
GAMEINIT:
        LDA #$03
        STA <LIVES
        LDA #$01
        STA <WAVE
        CLR <DEATH
        CLR <WAVETIME
        CLR <FIREIDX
        CLR <SHOTCOOL
        CLR <RESTARTARM
        CLR <BOMBLATCH
        CLR <BOMBACT
        CLR <SPACEWORLD
        CLR <SCOREDIRTY
        CLR <RESCUECARRY
        CLR <HYPERLATCH
        CLR <GAMEOVER
        CLR <BAITCLOCK
        CLR <BONUSTTL
        LDA #$0A
        STA <HUMLEFT
        LDA #$A5
        STA <BOMBRNG
        JSR >SHOTCLEAR
        LDX #SCOREDIGITS
        LDD #$0000
        STD ,X++
        STD ,X++
        STD ,X++
        LDA #$03
        STA <BOMBS
        JSR >LIFEHUD
        JSR >WAVEHUD
        LDA #$20
        STA <SHOTCOOL
        RTS
LIFEHUD:
        CLR <SCOREDIRTY
        LDX #HUDBUF
        LDD #$0000
HUDCLEAR:
        STD ,X++
        CMPX #HUDBUFEND
        BNE HUDCLEAR
        LDA <LIVES
        CMPA #$03
        BLS HUDLIFEOK
        LDA #$03
HUDLIFEOK:
        LDB #$14
        MUL
        LDX #HUDLIFEART
        LEAX D,X
        LDY #HUDBUF
        LDB #$05
HUDLIFELOOP:
        LDA ,X+
        STA 1,Y
        LDA ,X+
        STA 2,Y
        LDA ,X+
        STA 3,Y
        LDA ,X+
        STA 4,Y
        LEAY 16,Y
        DECB
        BNE HUDLIFELOOP
        CLR <HUDDIGIT
HUDNUM:
        LDB <HUDDIGIT
        LDX #SCOREDIGITS
        LDA B,X
        LDB #$07
        MUL
        LDX #HUDFONT
        LEAX D,X
        LDA <HUDDIGIT
        LDB #$06
        MUL
        ADDB #$01
        TFR B,A
        ANDA #$07
        STA <HUDSHIFT
        ANDB #$F8
        ASLB
        ADDB #$08
        LDY #HUDBUF
        LEAY B,Y
        LDA #$07
        STA <HUDROW
HUDNUMROW:
        LDA ,X+
        CLRB
        TST <HUDSHIFT
        BEQ HUDNUMMERGE
        LDB <HUDSHIFT
        STB <HUDCOUNT
        CLRB
HUDNUMSHIFT:
        LSRA
        RORB
        DEC <HUDCOUNT
        BNE HUDNUMSHIFT
HUDNUMMERGE:
        ORA ,Y
        STA ,Y
        ORB 16,Y
        STB 16,Y
        LEAY 1,Y
        DEC <HUDROW
        BNE HUDNUMROW
        INC <HUDDIGIT
        LDA <HUDDIGIT
        CMPA #$06
        BLO HUDNUM
        LDX #$BE00
        STX <CELL
        LDY #HUDBUF
        STY <BXPTR
        CLR <HUDDIGIT
HUDPAIRLOOP:
        LDY <BXPTR
        LDX #HUDTEMP
        CLRA
        STA ,X+
        STA ,X+
        STA ,X+
        LDB #$0D
HUDTOPCOPY:
        LDA ,Y+
        STA ,X+
        DECB
        BNE HUDTOPCOPY
        LDD ,Y++
        STD ,X++
        LEAY 1,Y
        STY <BXPTR
        CLRA
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        LDA #$FF
        STA ,X+
        CLRA
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        LDX <CELL
        LDA <HUDDIGIT
        BEQ HUDPAIRCODE
        ADDA #$59
HUDPAIRCODE:
        STA ,X
        LDY #HUDTEMP
        JSR >RAWUPLOAD
        LEAX 32,X
        LDA <HUDDIGIT
        ADDA #$70
        STA ,X
        JSR >RAWUPLOAD
        LEAX -31,X
        STX <CELL
        INC <HUDDIGIT
        LDA <HUDDIGIT
        CMPA #$05
        BNE HUDPAIRLOOP
        LDA <BOMBS
        CMPA #$03
        BLS HUDBOMBOK
        LDA #$03
HUDBOMBOK:
        LDB #$10
        MUL
        LDY #HUDBOMBART
        LEAY D,Y
        LDX #$BE06
        LDA #$5E
        STA ,X
        JSR >RAWUPLOAD
        RTS
PLAYERSTEP:
        TST <DEATH
        BEQ PSTEPLIVE
        LDA <DEATH
        CMPA #$1F
        BHS PSTEPEND
        INC <DEATH
        LDA <DEATH
        CMPA #$1F
        BNE PSTEPEND
        TST <LIVES
        BEQ PSTEPEND
        CLR <DEATH
        LDA #$64
        STA <YP
        LDA #$50
        STA <XP
        LDA #$01
        STA <FACE
        LDA #$40
        STA <SHOTCOOL
        JSR >SHOTCLEAR
        RTS
PSTEPLIVE:
        JSR >MOVE
PSTEPEND:
        RTS
PLAYERPICKUP:
        TST <DEATH
        BNE PICKEND
        JSR >PICKUP
PICKEND:
        RTS
PLAYERDRAW:
        TST <DEATH
        BNE PDNO
        JSR >RENDER
        JMP >LASER
PDNO:
        JSR >CLEARDEADSHIP
        JMP >TERRDRAW
RESTARTCHECK:
        TST <LIVES
        BNE RSEND
        LDA <DEATH
        CMPA #$1F
        BLO RSEND
        LDA <KEYS
        BITA #$20
        BNE RSPRESS
        LDA #$01
        STA <RESTARTARM
        RTS
RSPRESS:
        TST <RESTARTARM
        BEQ RSEND
        JMP >START
RSEND:
        RTS
DAMAGE:
        TST <DEATH
        BNE DMEND
        TST <SHOTCOOL
        BEQ DMGO
        DEC <SHOTCOOL
        RTS
DMGO:
        LDX #ECONTEXT0
        LDB #$2A
DMLOOP:
        LDA 3,X
        BNE DMSKIP
        LDA 2,X
        SUBA <YP
        ADDA #$06
        CMPA #$0C
        BHS DMSKIP
        PSHS B,X
        LDD ,X
        SUBD <CAM
        ANDA #$07
        STD <MDX
        CLRA
        LDB <XP
        SUBD <MDX
        ADDD #$000F
        ANDA #$07
        CMPD #$0018
        BHS DMNEXT
        PULS B,X
        TFR B,A
        COMA
        ADDA #$2B
        STA <EINDEX
        JSR >ALLHITLOADCTX
        CLR <BOMBACT
        JSR >ENEMYKILL
        JSR >ALLHITSAVECTX
        JSR >BUILDHMAP
        JMP >PLAYERHIT
DMNEXT:
        PULS B,X
DMSKIP:
        LEAX 16,X
        DECB
        BNE DMLOOP
DMEND:
        RTS
PLAYERHIT:
        TST <DEATH
        BNE PHEND
        TST <SHOTCOOL
        BNE PHEND
        DEC <LIVES
        JSR >LIFEHUD
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0007
        ANDA #$07
        STD <PBX
        LDA <YP
        ADDA #$03
        STA <PBY
        LDA #$01
        STA <DEATH
        CLR <VEL
        CLR <FRAC
        CLR <LASACTIVE
        CLR <LAS2ACTIVE
        CLR <LAS2OLD
        CLR <LAS2OLDLO
        CLR <LASCOOL
        LDA <CARRY
        BEQ PHNOC
        JSR >HLOSE
        CLR <CARRY
PHNOC:
        JSR >EXDEATH
        RTS
CLEARDEADSHIP:
        TST <OLDVALID
        BEQ PHEND
        LDX <OLD
        LDA #$20
        JSR >FILL8
        CLR <OLDVALID
        LDA #$FF
        STA <LASTCAM
PHEND:
        RTS
PLAYERBURST:
        LDA <DEATH
        CMPA #$02
        BLO PBEND
        CMPA #$1F
        BHS PBEND
        LSRA
        INCA
        CMPA #$10
        BHS PBEND
        STA <BAGE
        LDD <PBX
        ADDD #$FFF9
        ANDA #$07
        STD <BXWORLD
        LDA <PBY
        STA <BYCENTER
        JSR >BXDRAW
        LDD <PBX
        ADDD #$0007
        ANDA #$07
        STD <BXWORLD
        LDA <PBY
        STA <BYCENTER
        JSR >BXDRAW
PBEND:
        RTS
SHOTS:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
SHOTMINES:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
SHOTCLEAR:
        LDX #SHOTS
        LDB #$2A
        CLRA
SCL:
        STA ,X+
        DECB
        BNE SCL
        RTS
SHOTPTR:
        LDB <SHOTIDX
        LDA #$06
        MUL
        LDX #SHOTS
        ABX
        RTS
SHOTSTEP:
        CLR <SHOTIDX
        LDX #SHOTS
SSLOOP:
        LDA 5,X
        BEQ SSNEXT
        DECA
        STA 5,X
        BEQ SSNEXT
        LDA 3,X
        TFR A,B
        SEX
        ADDD ,X
        ANDA #$07
        STD ,X
        LDA 2,X
        ADDA 4,X
        CMPA #$20
        BLO SSEXPIRE
        CMPA #$FE
        BHS SSEXPIRE
        STA 2,X
        SUBA <YP
        CMPA #$06
        BHS SSNEXT
        LDD ,X
        SUBD <CAM
        ANDA #$07
        STD <MDX
        CLRA
        LDB <XP
        SUBD <MDX
        ADDD #$000E
        ANDA #$07
        CMPD #$000F
        BHS SSNEXT
        PSHS X
        JSR >PLAYERHIT
        PULS X
SSEXPIRE:
        CLRA
        STA 5,X
SSNEXT:
        LEAX 6,X
        INC <SHOTIDX
        LDA <SHOTIDX
        CMPA #$07
        BLO SSLOOP
        JSR >SHOTFIRE
        RTS
SHOTFIRE:
        TST <DEATH
        BEQ SFLIVE
        RTS
SFLIVE:
        LDA <PHASE
        ANDA #$07
        BEQ SFPHASE
        RTS
SFPHASE:
        LDA <FIREIDX
        STA <EINDEX
        INC <FIREIDX
        LDA <FIREIDX
        CMPA #$2A
        BLO SFINDEX
        CLR <FIREIDX
SFINDEX:
        JSR >ECTXPTR
        LDA 3,X
        BEQ SFACTIVE
        RTS
SFACTIVE:
        LDA 6,X
        CMPA #$02
        BEQ SFNOBULLET
        CMPA #$03
        BNE SFGOOD
SFNOBULLET:
        RTS
SFGOOD:
        LDD ,X
        ADDD #$0004
        ANDA #$07
        STD <SHOTX
        SUBD <CAM
        ANDA #$07
        CMPD #$0100
        BLO SFVISIBLE
        RTS
SFVISIBLE:
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0007
        SUBD <SHOTX
        ANDA #$07
        BITA #$04
        BEQ SFR
        LDA #$FD
        BRA SFDX
SFR:
        LDA #$03
SFDX:
        STA <SHOTDX
        LDA 2,X
        ADDA #$03
        STA <SHOTY
        CMPA <YP
        BLO SFDOWN
        LDA #$FE
        BRA SFDY
SFDOWN:
        LDA #$02
SFDY:
        STA <SHOTDY
SFSLOTSTART:
        CLR <SHOTIDX
        LDX #SHOTS
SFSLOT:
        LDA 5,X
        BEQ SFMAKE
        LEAX 6,X
        INC <SHOTIDX
        LDA <SHOTIDX
        CMPA #$04
        BLO SFSLOT
        RTS
SFMAKE:
        LDD <SHOTX
        STD ,X
        LDA <SHOTY
        STA 2,X
        LDA <SHOTDX
        STA 3,X
        LDA <SHOTDY
        STA 4,X
        LDA #$30
        STA 5,X
SFEND:
        RTS
MINEDROP:
        TST <DEATH
        BNE MDEND
        LDA <PHASE
        ADDA <EINDEX
        ANDA #$1F
        BNE MDEND
        LDD <EX
        ADDD #$0003
        ANDA #$07
        STD <SHOTX
        SUBD <CAM
        ANDA #$07
        CMPD #$0100
        BHS MDEND
        LDA #$04
        STA <SHOTIDX
        LDX #SHOTMINES
MDLOOP:
        LDA 5,X
        BEQ MDMAKE
        LEAX 6,X
        INC <SHOTIDX
        LDA <SHOTIDX
        CMPA #$07
        BLO MDLOOP
        RTS
MDMAKE:
        LDD <SHOTX
        STD ,X
        LDA <EY
        ADDA #$08
        STA 2,X
        CLRA
        STA 3,X
        STA 4,X
        LDA #$60
        STA 5,X
MDEND:
        RTS
SHOTDRAW:
        CLR <SHOTIDX
        LDX #SHOTS
SDLOOP:
        LDA 5,X
        BEQ SDNEXT
        LDD ,X
        SUBD <CAM
        ANDA #$07
        CMPD #$0100
        BHS SDNEXT
        STB <BXX
        LDA 2,X
        STA <BYY
        LDA 3,X
        BNE SDBULLET
        PSHS X
        JSR >MINEDRAW
        BRA SDPOP
SDBULLET:
        PSHS X
        JSR >BXPIX
SDPOP:
        PULS X
SDNEXT:
        LEAX 6,X
        INC <SHOTIDX
        LDA <SHOTIDX
        CMPA #$07
        BLO SDLOOP
        RTS
MINEDRAW:
        JSR >BXPIX
        LDA <BXX
        CMPA #$01
        BLO MINEEND
        CMPA #$FF
        BHS MINEEND
        LDA <PHASE
        BITA #$04
        BNE MINECROSS
        DEC <BXX
        DEC <BYY
        JSR >BXPIX
        INC <BXX
        INC <BXX
        JSR >BXPIX
        INC <BYY
        INC <BYY
        JSR >BXPIX
        DEC <BXX
        DEC <BXX
        JMP >BXPIX
MINECROSS:
        DEC <BXX
        JSR >BXPIX
        INC <BXX
        INC <BXX
        JSR >BXPIX
        DEC <BXX
        DEC <BYY
        JSR >BXPIX
        INC <BYY
        INC <BYY
        JMP >BXPIX
MINEEND:
        RTS
SMARTBOMB:
        CLR <BOMBACT
        LDA <KEYS
        BITA #$40
        BNE SBPRESS
        CLR <BOMBLATCH
        RTS
SBPRESS:
        TST <BOMBLATCH
        BNE SBRETURN
        INC <BOMBLATCH
        TST <DEATH
        BNE SBRETURN
        TST <LIVES
        BEQ SBRETURN
        TST <BOMBS
        BEQ SBRETURN
        BRA SBFIRE
SBRETURN:
        RTS
SBFIRE:
        DEC <BOMBS
        INC <BOMBACT
        JSR >WHITEFLASH
        CLR <EINDEX
SBENEMY:
        JSR >ECTXPTR
        LDA 3,X
        BNE SBNEXT
        LDD ,X
        SUBD <CAM
        JSR >VISIBLE
        BEQ SBNEXT
        LDA <EDGE
        CMPA #$01
        BNE SBKILL
        CMPB #$FB
        BHS SBKILL
        LDA 6,X
        CMPA #$02
        BEQ SBNEXT
SBKILL:
        JSR >ALLHITLOADCTX
        JSR >ENEMYKILL
        JSR >ALLHITSAVECTX
SBNEXT:
        INC <EINDEX
        LDA <EINDEX
        CMPA #$2A
        BLO SBENEMY
        LDX #SHOTS
        LDB #$07
SBSHOT:
        PSHS B
        LDA 5,X
        BEQ SBSNEXT
        LDD ,X
        SUBD <CAM
        ANDA #$07
        CMPD #$0100
        BHS SBSNEXT
        CLRA
        STA 5,X
SBSNEXT:
        PULS B
        LEAX 6,X
        DECB
        BNE SBSHOT
        JSR >BUILDHMAP
        JMP >LIFEHUD
WHITEFLASH:
        LDX #$BE00
WFSAVE:
        LDD ,X
        PSHS A,B
        LDD #$A0A0
        STD ,X++
        CMPX #$C000
        BNE WFSAVE
        LDY #$1000
WFWAIT:
        LEAY -1,Y
        BNE WFWAIT
WFRESTORE:
        LEAX -2,X
        PULS A,B
        STD ,X
        CMPX #$BE00
        BNE WFRESTORE
        RTS
ADDSCORE:
        PSHS A,B,X
        PSHS A
        LDA <SCORE10K
        STA <OLDSCORE
        PULS A
        LDX #SCORETENS
ASADD:
        ADDA ,X
        CLRB
ASDIV:
        CMPA #$0A
        BLO ASSTORE
        SUBA #$0A
        INCB
        BRA ASDIV
ASSTORE:
        STA ,X
        CMPB #$00
        BEQ ASEND
        CMPX #SCOREDIGITS
        BEQ ASEND
        LEAX -1,X
        TFR B,A
        BRA ASADD
ASEND:
        LDA <SCORE10K
        CMPA <OLDSCORE
        BEQ ASNOEXTRA
        LDA <LIVES
        BEQ ASNOEXTRA
        CMPA #$63
        BHS ASBOMB
        INC <LIVES
ASBOMB:
        LDA <BOMBS
        CMPA #$63
        BHS ASNOEXTRA
        INC <BOMBS
ASNOEXTRA:
        LDA #$01
        STA <SCOREDIRTY
        PULS A,B,X,PC
SCOREHUD:
        TST <SCOREDIRTY
        BEQ SCHEND
        CLR <SCOREDIRTY
        JMP >LIFEHUD
SCHEND:
        RTS
PLANETCHECK:
        TST <SPACEWORLD
        BNE PCEND
        LDA #$BF
        STA $E600
        LDA $E602
        BITA #$40
        BNE PCNORMAL
        LDB #$0A
XKILL:
        TFR B,A
        JSR >HLOSE
        DECB
        BNE XKILL
        JSR >EXRESET
        CLR <CARRY
        CLR <RESCUECARRY
        LDX #ECONTEXT0
        LDB #$2A
XCTX:
        STA 5,X
        STA 11,X
        LEAX 16,X
        DECB
        BNE XCTX
PCNORMAL:
        TST <HUMLEFT
        BNE PCEND
        INC <SPACEWORLD
        JSR >WHITEFLASH
        JSR >PFLASHNEXT
        JSR >PFLASHNEXT
        JSR >PFLASHNEXT
        LDD #$FFFF
        STD <RCAM
        INC <BOMBACT
        JSR >SPACEMUTATE
PCEND:
        RTS
PFLASHNEXT:
        LDY #$2000
PFLASHGAP:
        LEAY -1,Y
        BNE PFLASHGAP
        JMP >WHITEFLASH
SPACEMUTATE:
        LDX #ECONTEXT0
        LDB #$2A
SMLOOP:
        LDA 3,X
        CMPA #$FF
        BEQ SMNEXT
        LDA 6,X
        BNE SMNEXT
        LDA #$01
        STA 6,X
        CLRA
        STA 4,X
        STA 5,X
SMNEXT:
        LEAX 16,X
        DECB
        BNE SMLOOP
        RTS
SPACEGROUND:
        LDX #TSCREEN
        LDD #$2020
SGLOOP:
        STD ,X++
        CMPX #TSCREENEND
        BNE SGLOOP
        RTS
SPACERADAR:
        LDX #RADBUF
SRLOOP:
        LDD #$0000
        STD ,X++
        CLRA
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        CLRB
        STD ,X++
        CMPX #RADOLD
        BNE SRLOOP
        RTS
BOMBVY:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
BOMBVERT:
        LDB <EINDEX
        SUBB #$0F
        ASLB
        LDX #BOMBVY
        ABX
        LDA <BOMBRNG
        LSRA
        BCC BVRNG
        EORA #$B8
BVRNG:
        STA <BOMBRNG
        ANDA #$07
        SUBA #$04
        ADDA ,X
        STA ,X
        BPL BVDAMP
        ADDA #$07
BVDAMP:
        ASRA
        ASRA
        ASRA
        COMA
        INCA
        ADDA ,X
        STA ,X
        LDD <EX
        SUBD <CAM
        ANDA #$07
        CMPD #$0100
        BHS BVOFF
        LDA <YP
        STA <BOMBTARGET
        LDA <EY
        CMPA <BOMBTARGET
        BLO BVABOVE
        SUBA <BOMBTARGET
        CMPA #$11
        BLO BVPLUS
        CMPA #$20
        BHS BVMINUS
        BRA BVAPPLY
BVABOVE:
        LDA <BOMBTARGET
        SUBA <EY
        CMPA #$11
        BLO BVMINUS
        CMPA #$20
        BHS BVPLUS
        BRA BVAPPLY
BVOFF:
        LDA <EY
        CMPA #$50
        BLO BVPLUS
        CMPA #$71
        BHS BVMINUS
        BRA BVAPPLY
BVPLUS:
        LDA #$02
        BRA BVSTEER
BVMINUS:
        LDA #$FE
BVSTEER:
        ADDA ,X
        STA ,X
BVAPPLY:
        LDA ,X
        ADDA 1,X
        PSHS A
        ANDA #$0F
        STA 1,X
        PULS A
        ASRA
        ASRA
        ASRA
        ASRA
        ADDA <EY
        CMPA #$20
        BHS BVTOP
        LDA #$F4
        BRA BVSTORE
BVTOP:
        CMPA #$F5
        BLO BVSTORE
        LDA #$20
BVSTORE:
        STA <EY
        RTS
WAVEQUIET:
        LDA <BAITCLOCK
        CMPA #$FF
        BEQ WQEND
        LDX #ECONTEXT0
        LDB #$29
WQLOOP:
        LDA 3,X
        CMPA #$FF
        BNE WQEND
        LEAX 16,X
        DECB
        BNE WQLOOP
        LDA #$FF
        STA 3,X
        STA <BAITCLOCK
        CLRA
        STA 7,X
        JSR >SHOTCLEAR
WQEND:
        RTS
WAVECHECK:
        TST <LIVES
        BEQ WCEND
        TST <DEATH
        BNE WCEND
        TST <CARRY
        BNE WCEND
        LDX #ECONTEXT0
        LDB #$29
WCLOOP:
        LDA 3,X
        CMPA #$FF
        BNE WCEND
        LDA 7,X
        BNE WCEND
        LDA 11,X
        BNE WCEND
        LEAX 16,X
        DECB
        BNE WCLOOP
        INC <WAVETIME
        LDA <HUMLEFT
        LDB #$03
        MUL
        ADDB #$65
        CMPB <WAVETIME
        BHI WCEND
        CLR <WAVETIME
        JSR >WAVEAWARD
        INC <WAVE
        BNE WCNOW
        INC <WAVE
WCNOW:
        JSR >PLANETRESTORE
        JSR >ENEMYINIT
        JSR >SHOTCLEAR
WCEND:
        RTS
RANDOM8:
        LDA <BOMBRNG
        LSRA
        BCC R8END
        EORA #$B8
R8END:
        STA <BOMBRNG
        RTS
PODSTEP:
        LDA <EINDEX
        BITA #$01
        BNE PODLEFT
        LDD <EX
        ADDD #$0001
        ANDA #$07
        STD <EX
        BRA PODVERT
PODLEFT:
        LDD <EX
        ADDD #$FFFF
        ANDA #$07
        STD <EX
PODVERT:
        LDA <PHASE
        ADDA <EINDEX
        BITA #$01
        BNE PODEND
        BITA #$40
        BEQ PODUP
        LDA <EY
        CMPA #$C8
        BHS PODEND
        INC <EY
        BRA PODEND
PODUP:
        LDA <EY
        CMPA #$30
        BLS PODEND
        DEC <EY
PODEND:
        RTS
ALIENEXTRA:
        LDA <EMUT
        CMPA #$04
        BLO AXEND
        LDD <MDX
        CMPD #$0000
        BEQ AXEND
        BITA #$04
        BNE AXNEG
        CMPD #$0005
        BLO AXEND
        LDD <EX
        ADDD #$0002
        ANDA #$07
        STD <EX
        RTS
AXNEG:
        CMPD #$07FB
        BHS AXEND
        LDD <EX
        ADDD #$FFFE
        ANDA #$07
        STD <EX
AXEND:
        RTS
PODSPLIT:
        TST <BOMBACT
        BEQ PSLASER
        LDA #$2D
        JSR >ADDSCORE
        RTS
PSLASER:
        LDA <EINDEX
        SUBA #$19
        CMPA #$04
        BHS PSEND
        LDB #$30
        MUL
        LDX #ECONTEXT29
        LEAX D,X
        LDD <EX
        ADDD #$FFF4
        ANDA #$07
        STD ,X
        LDA <EY
        ADDA #$F8
        CMPA #$20
        BHS PSY0
        LDA #$20
PSY0:
        CMPA #$F4
        BLO PSYOK0
        LDA #$F4
PSYOK0:
        STA 2,X
        LDA #$01
        STA 3,X
        LEAX 16,X
        LDD <EX
        ADDD #$0000
        ANDA #$07
        STD ,X
        LDA <EY
        ADDA #$00
        CMPA #$20
        BHS PSY1
        LDA #$20
PSY1:
        CMPA #$F4
        BLO PSYOK1
        LDA #$F4
PSYOK1:
        STA 2,X
        LDA #$04
        STA 3,X
        LEAX 16,X
        LDD <EX
        ADDD #$000C
        ANDA #$07
        STD ,X
        LDA <EY
        ADDA #$08
        CMPA #$20
        BHS PSY2
        LDA #$20
PSY2:
        CMPA #$F4
        BLO PSYOK2
        LDA #$F4
PSYOK2:
        STA 2,X
        LDA #$07
        STA 3,X
        LEAX 16,X
PSEND:
        RTS
WAVESETUP:
        CLR <BAITCLOCK
        LDA <WAVE
        CMPA #$01
        BNE WSLATER
        LDX #ECONTEXT15
        LDA #$FF
        STA 3,X
        LEAX 16,X
        STA 3,X
        LEAX 16,X
        STA 3,X
        LEAX 16,X
        RTS
WSLATER:
        LDX #ECONTEXT18
        LDA #$A0
        STA 3,X
        LEAX 16,X
        STA 3,X
        LEAX 16,X
        STA 3,X
        LEAX 16,X
        STA 3,X
        LEAX 16,X
        STA 3,X
        LEAX 16,X
        LDX #ECONTEXT25
        LDA #$5A
        STA 3,X
        LDA <WAVE
        CMPA #$03
        BLO WSEND
        LDX #ECONTEXT23
        LDA #$82
        STA 3,X
        LDX #ECONTEXT26
        STA 3,X
        STA 19,X
        LDA <WAVE
        CMPA #$04
        BLO WSEND
        LDX #ECONTEXT24
        LDA #$B4
        STA 3,X
        LDX #ECONTEXT28
        STA 3,X
WSEND:
        RTS
BAITERTICK:
        LDA <BAITCLOCK
        CMPA #$FF
        BEQ BTEND
        TST <DEATH
        BNE BTEND
        TST <WAVETIME
        BNE BTEND
        TST <PHASE
        BNE BTEND
        INC <BAITCLOCK
        LDA <BAITCLOCK
        CMPA #$06
        BLO BTEND
        LDX #ECONTEXT41
        LDA 3,X
        CMPA #$FF
        BNE BTEND
        LDA 7,X
        BNE BTEND
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$00A0
        ANDA #$07
        STD ,X
        LDA #$64
        STA 2,X
        LDA #$01
        STA 3,X
        CLR <BAITCLOCK
BTEND:
        RTS
WAVEAWARD:
        LDA <WAVE
        CMPA #$05
        BLS WAOK
        LDA #$05
WAOK:
        LDB #$0A
        MUL
        STB <WAVEBONUS
        LDA <HUMLEFT
        STA <BONUSCOUNT
        BEQ WAEND
WALOOP:
        LDA <WAVEBONUS
        JSR >ADDSCORE
        DEC <BONUSCOUNT
        BNE WALOOP
WAEND:
        RTS
PLANETRESTORE:
        LDA <WAVE
PRMOD:
        CMPA #$05
        BLO PRCHECK
        SUBA #$05
        BRA PRMOD
PRCHECK:
        TSTA
        BNE PREND
        JSR >HUMANINIT
        LDA #$0A
        STA <HUMLEFT
        CLR <SPACEWORLD
        CLR <CARRY
        CLR <ARMED
        CLR <RESCUECARRY
        CLR <SAFEID
        LDD #$FFFF
        STD <RCAM
PREND:
        RTS
HUMANHIT:
        TST <LASACTIVE
        BNE HHSTART
        RTS
HHSTART:
        LDA <LASCOL
        LDB #$08
        MUL
        ADDD <CAM
        ANDA #$07
        STD <HITPOS
        LDA <LASY
        CMPA #$F2
        BLO HHSTARTAIR
        LDA #$01
        STA <HITID
HHLOOP:
        LDA <HITID
        JSR >HAVAILABLE
        BEQ HHNEXT
        JSR >GROUNDY
        TFR B,A
        STA <ETY
        LDA <HITID
        JSR >HGETX
        JSR >HHBOX
        BEQ HHNEXT
        LDA <HITID
        JSR >HLOSE
        CLR <LASACTIVE
        RTS
HHNEXT:
        INC <HITID
        LDA <HITID
        CMPA #$0B
        BLO HHLOOP
HHSTARTAIR:
        LDX #ECONTEXT0
HHAIR:
        LDA 11,X
        BNE HHAIRDO
        LDA 5,X
        BEQ HHASKIP
HHAIRDO:
        PSHS X
        LDA 11,X
        BEQ HHAB
        STA <HITID
        LDA 14,X
        STA <ETY
        LDD 12,X
        JSR >HHBOX
        BEQ HHAB
        PULS X
        CLRA
        STA 11,X
        BRA HHAIRKILL
HHAB:
        PULS X
        PSHS X
        LDA 5,X
        BEQ HHANEXT
        STA <HITID
        LDA 2,X
        ADDA #$07
        STA <ETY
        LDD ,X
        ADDD #$0003
        ANDA #$07
        JSR >HHBOX
        BEQ HHANEXT
        PULS X
        CLRA
        STA 5,X
        STA 4,X
HHAIRKILL:
        LDA <HITID
        JSR >HLOSE
        CLR <LASACTIVE
        JSR >BUILDHMAP
        RTS
HHANEXT:
        PULS X
HHASKIP:
        LEAX 16,X
        CMPX #ECONTEXTEND
        BNE HHAIR
        RTS
HHBOX:
        PSHS D
        SUBD <HITPOS
        ADDD #$0002
        ANDA #$07
        CMPD #$002A
        BHS HHMISS
        LDA <LASY
        SUBA <ETY
        CMPA #$08
        BHS HHMISS
        PULS D
        STD <HBX
        LDA <ETY
        STA <HBY
        JSR >HUMBURSTON
        LDA #$01
        RTS
HHMISS:
        PULS D
        CLRA
        RTS
BONUSFALL:
        STA <BONUSKIND
        LDD <FX
        STD <BONUSX
        LDA <FY
        BRA BONUSPOS
BONUSLAND:
        STA <BONUSKIND
        LDD <HPOS
        STD <BONUSX
        LDA <YP
        ADDA #$06
BONUSPOS:
        CMPA #$40
        BHS BONUSABOVE
        ADDA #$10
        BRA BONUSSET
BONUSABOVE:
        SUBA #$10
BONUSSET:
        STA <BONUSY
        LDA #$23
        STA <BONUSTTL
        RTS
BONUSDRAW:
        TST <BONUSTTL
        BNE BDGO
        RTS
BDGO:
        DEC <BONUSTTL
        BNE BDLIFE
        RTS
BDLIFE:
        LDD <BONUSX
        SUBD <CAM
        ANDA #$07
        CMPD #$00F5
        BLO BDVISIBLE
        RTS
BDVISIBLE:
        STB <ESX
        LDA <BONUSKIND
        CMPA #$19
        BEQ BD250
        LDX #BONUS500
        BRA BDSET
BD250:
        LDX #BONUS250
BDSET:
        STX <BXPTR
        LDA #$05
        STA <BONUSCOUNT
        LDA <BONUSY
        STA <BYY
BDROW:
        LDX <BXPTR
        LDD ,X++
        STX <BXPTR
        STD <HITPOS
        LDA <ESX
        STA <BXX
        LDA #$0B
        STA <BXLEFT
BDPIX:
        LDD <HITPOS
        ASLB
        ROLA
        STD <HITPOS
        BHS BDNO
        JSR >BXPIX
BDNO:
        INC <BXX
        DEC <BXLEFT
        BNE BDPIX
        INC <BYY
        DEC <BONUSCOUNT
        BNE BDROW
        LDA #$FF
        STA $E600
        RTS
BONUS250:
        FCB $EE,$E0,$28,$A0,$EE,$A0,$82,$A0,$EE,$E0
BONUS500:
        FCB $EE,$E0,$8A,$A0,$EA,$A0,$2A,$A0,$EE,$E0
WAVEHUD:
        LDA <WAVE
        CMPA #$64
        BLO WHINDEX
        LDA #$63
WHINDEX:
        PSHS U
        CLRB
WHDIV:
        CMPA #$0A
        BLO WHDIGITS
        SUBA #$0A
        INCB
        BRA WHDIV
WHDIGITS:
        PSHS A
        TFR B,A
        LDB #$05
        MUL
        LDU #WAVENUMBERS
        LEAU D,U
        PULS A
        LDB #$05
        MUL
        LDX #WAVENUMBERS
        LEAX D,X
        LDY #WAVEBUF
        LEAY 10,Y
        LDA ,U+
        ASLA
        ASLA
        ASLA
        ASLA
        ORA ,X+
        CLRB
        LSRA
        RORB
        LSRA
        RORB
        STB 16,Y
        STA ,Y+
        LDA ,U+
        ASLA
        ASLA
        ASLA
        ASLA
        ORA ,X+
        CLRB
        LSRA
        RORB
        LSRA
        RORB
        STB 16,Y
        STA ,Y+
        LDA ,U+
        ASLA
        ASLA
        ASLA
        ASLA
        ORA ,X+
        CLRB
        LSRA
        RORB
        LSRA
        RORB
        STB 16,Y
        STA ,Y+
        LDA ,U+
        ASLA
        ASLA
        ASLA
        ASLA
        ORA ,X+
        CLRB
        LSRA
        RORB
        LSRA
        RORB
        STB 16,Y
        STA ,Y+
        LDA ,U+
        ASLA
        ASLA
        ASLA
        ASLA
        ORA ,X+
        CLRB
        LSRA
        RORB
        LSRA
        RORB
        STB 16,Y
        STA ,Y+
        PULS U
        LDX #$BE18
        LDA #$7F
        STA ,X
        LDY #WAVEBUF
        JSR >RAWUPLOAD
        LEAX 1,X
        LDA #$75
        STA ,X
        JSR >RAWUPLOAD
        JSR >HUDFRAME
        RTS
HUDFRAME:
        LDX #$BE25
        LDA #$5F
        STA ,X
        LDY #HUDLINE
        JSR >RAWUPLOAD
        LDA #$5F
HFLINE:
        STA ,X+
        CMPX #$BE28
        BNE HFLINE
        LDX #$BE38
HFLINE2:
        STA ,X+
        CMPX #$BE40
        BNE HFLINE2
        RTS
HUDLINE:
        FCB $00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00
WAVEBUF:
        FCB $00,$00,$00,$00,$11,$11,$15,$15,$0A,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
WAVENUMBERS:
        FCB $07,$05,$05,$05,$07,$02,$06,$02,$02,$07,$07,$01,$07,$04,$07,$07,$01,$07,$01,$07,$05,$05,$07,$01,$01,$07,$04,$07,$01,$07,$07,$04,$07,$05,$07,$07,$01,$02,$02,$02,$07,$05,$07,$05,$07,$07,$05,$07,$01,$07
WSCLEAR:
        LDX #$BE00
        LDA #$20
WSCLRLOOP:
        STA ,X+
        CMPX #$C000
        BNE WSCLRLOOP
        RTS
WSLOADFONT:
        LDX #$BFFF
        LDY #ARCUDGS
        STY <BXPTR
        LDA #$21
        STA <COLCNT
WSUPLOAD:
        LDY <BXPTR
        LDX #BUFFER
        CLRA
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        LDB #$08
WSUNPACK:
        LDA ,Y+
        STA ,X+
        DECB
        BNE WSUNPACK
        CLRA
        STA ,X+
        STA ,X+
        STA ,X+
        STA ,X+
        STY <BXPTR
        LDX #$BFFF
        LDA <COLCNT
        STA ,X
        LDY #BUFFER
        JSR >RAWUPLOAD
        INC <COLCNT
        LDA <COLCNT
        CMPA #$45
        BNE WSUPLOAD
        STA ,X
        LDY #ARCUHUM
        JSR >RAWUPLOAD
        LDA #$20
        STA ,X
        RTS
WAVESUMMARY:
        LDA <WAVETIME
        CMPA #$01
        BEQ WSFIRST
        JMP >WSCOUNT
WSFIRST:
        JSR >WSCLEAR
        JSR >WSLOADFONT
        LDA <WAVE
        CLRB
WS100:
        CMPA #$64
        BLO WS100END
        SUBA #$64
        INCB
        BRA WS100
WS100END:
        STB <HUDCOUNT
        CLRB
WS10:
        CMPA #$0A
        BLO WS10END
        SUBA #$0A
        INCB
        BRA WS10
WS10END:
        STB <HUDDIGIT
        STA <HUDROW
        LDX #$BE8A
        TST <HUDCOUNT
        BEQ WSNOT100
        LEAX -1,X
WSNOT100:
        LDY #WSHEAD
        JSR >WSROW
        LDA <HUDCOUNT
        BEQ WSNOHUNDRED
        JSR >WSDIGIT
WSNOHUNDRED:
        LDA <HUDCOUNT
        ORA <HUDDIGIT
        BEQ WSNOTENS
        LDA <HUDDIGIT
        JSR >WSDIGIT
WSNOTENS:
        LDA <HUDROW
        JSR >WSDIGIT
        LDX #$BEAC
        LDY #WSCOMPLETE
        JSR >WSROW
        LDX #$BF0B
        LDY #WSBONUS
        JSR >WSROW
        LDA <WAVE
        CMPA #$05
        BLS WSRATE
        LDA #$05
WSRATE:
        JSR >WSDIGIT
        CLRA
        JSR >WSDIGIT
        CLRA
        JSR >WSDIGIT
        LDX #$BF2C
        LDY #WSHUMANS
        JSR >WSROW
        CLRA
        JSR >WSDIGIT
        CLRA
        JSR >WSDIGIT
        CLR <BONUSCOUNT
        RTS
WSCOUNT:
        LDA <BONUSCOUNT
        CMPA <HUMLEFT
        BHS WSCEND
        INCA
        LDB #$03
        MUL
        CMPB <WAVETIME
        BNE WSCEND
        LDB <BONUSCOUNT
        ASLB
        LDX #$BF47
        ABX
        LDA #$45
        STA ,X
        INC <BONUSCOUNT
        LDX #$BF33
        LDA <BONUSCOUNT
        CMPA #$0A
        BLO WSCONE
        LDA #$01
        JSR >WSDIGIT
        CLRA
        BRA WSCUNIT
WSCONE:
        LEAX 1,X
WSCUNIT:
        JSR >WSDIGIT
WSCEND:
        RTS
WSDIGIT:
        ADDA #$21
WSGLYPH:
        STA ,X+
        RTS
WSROW:
        LDA ,Y+
        CMPA #$FF
        BEQ WSROWEND
        JSR >WSGLYPH
        BRA WSROW
WSROWEND:
        RTS
WSPAUSE:
        JSR >WAVECHECK
        TST <WAVETIME
        BNE WSENTER
        JSR >WSRESTORE
        JMP >MAINRENDER
WSENTER:
        JSR >WAVESUMMARY
        LDY #$1388
WSWAIT:
        LEAY -1,Y
        BNE WSWAIT
        JMP >MAIN
WSRESTORE:
        JSR >WSCLEAR
        JSR >TERRINIT
        JSR >RADARINIT
        JSR >SHIPINIT
        JSR >OVINIT
        LDX #TRMAP
        CLRA
WSTRMAP:
        STA ,X+
        INCA
        CMPA #$21
        BLO WSTRMAP
WSTRIDENT:
        STA ,X+
        INCA
        CMPA #$5A
        BLO WSTRIDENT
        CLRA
WSTRTAIL:
        STA ,X+
        CMPX #TNEED
        BNE WSTRTAIL
        CLR <OLDVALID
        CLR <LASOLD
        CLR <LASOLDLO
        CLR <LASACTIVE
        CLR <BXCOUNT
        CLR <BONUSTTL
        CLR <HBT
        CLR <KEYS
        CLR <BOMBACT
        LDA #$FF
        STA <LASTCAM
        JSR >LIFEHUD
        JSR >WAVEHUD
        JSR >RADAR
        RTS
ARCUDGS:
        FCB $7C,$4C,$4C,$4C,$4C,$4C,$7C,$00,$1C,$3C,$6C,$0C,$0C,$0C,$0C,$00,$7C,$4C,$0C,$18,$20,$40,$7C,$00,$7C,$0C,$0C,$3C,$0C,$0C,$7C,$00,$1C,$2C,$4C,$7C,$0C,$0C,$0C,$00,$7C,$60,$60,$7C,$04,$04,$7C,$00,$7C,$60,$60,$7C,$64,$64,$7C,$00,$7C,$0C,$0C,$18,$30,$60,$60,$00,$7C,$64,$64,$38,$64,$64,$7C,$00,$7C,$64,$64,$7C,$04,$04,$7C,$00,$7C,$4C,$4C,$7C,$4C,$4C,$4C,$00,$7C,$4C,$4C,$7C,$4C,$4C,$7C,$00,$7C,$60,$60,$60,$60,$60,$7C,$00,$78,$4C,$4C,$4C,$4C,$4C,$78,$00,$7C,$60,$60,$78,$60,$60,$7C,$00,$7C,$60,$60,$78,$60,$60,$60,$00,$7C,$60,$60,$6C,$64,$64,$7C,$00,$64,$64,$64,$7C,$64,$64,$64,$00,$60,$60,$60,$60,$60,$60,$60,$00,$0C,$0C,$0C,$0C,$0C,$4C,$7C,$00,$44,$48,$50,$70,$50,$48,$44,$00,$60,$60,$60,$60,$60,$60,$7C,$00,$FE,$D6,$D6,$D6,$C6,$C6,$C6,$00,$7C,$64,$64,$64,$64,$64,$64,$00,$7C,$64,$64,$64,$64,$64,$7C,$00,$7C,$64,$64,$7C,$60,$60,$60,$00,$7C,$64,$64,$64,$64,$6C,$7C,$08,$7C,$64,$64,$7C,$68,$64,$64,$00,$7C,$60,$60,$7C,$0C,$0C,$7C,$00,$7E,$18,$18,$18,$18,$18,$18,$00,$64,$64,$64,$64,$64,$64,$7C,$00,$44,$44,$44,$44,$44,$28,$10,$00,$6A,$6A,$6A,$6A,$6A,$6A,$14,$00,$44,$44,$28,$10,$28,$44,$44,$00,$44,$44,$28,$10,$10,$10,$10,$00,$7C,$08,$10,$20,$40,$40,$7C,$00
ARCUHUM:
        FCB $00,$00,$00,$00,$30,$10,$18,$38,$38,$30,$30,$30,$00,$00,$00,$00
WSHEAD:
        FCB $2B,$3E,$3E,$2B,$2D,$35,$20,$41,$2B,$40,$2F,$20,$FF
WSCOMPLETE:
        FCB $2D,$39,$37,$3A,$36,$2F,$3E,$2F,$2E,$FF
WSBONUS:
        FCB $2C,$39,$38,$3F,$3D,$20,$42,$20,$FF
WSHUMANS:
        FCB $32,$3F,$37,$2B,$38,$3D,$20,$FF
HYPERSPACE:
        LDA <KEYS
        BITA #$80
        BNE HYPRESS
        CLR <HYPERLATCH
        RTS
HYPRESS:
        TST <HYPERLATCH
        BNE HYEND
        INC <HYPERLATCH
        TST <DEATH
        BNE HYEND
        JSR >RANDOM8
        ANDA #$07
        BNE HYSAFE
        CLR <SHOTCOOL
        JMP >PLAYERHIT
HYSAFE:
        PSHS A
        JSR >RANDOM8
        TFR A,B
        PULS A
        STD <CAM
        JSR >RANDOM8
        ANDA #$7F
        ADDA #$30
        STA <YP
        CLR <VEL
        CLR <FRAC
        CLR <LASACTIVE
        LDA #$20
        STA <SHOTCOOL
        JSR >WHITEFLASH
HYEND:
        RTS
OVERGATE:
        TST <LIVES
        BNE OGEND
        LDA <DEATH
        CMPA #$1F
        BLO OGEND
        TST <GAMEOVER
        BNE OGWAIT
        INC <GAMEOVER
        JSR >BXERASE
        JSR >SCOREHUD
        LDX #$BE40
        LDA #$20
OGCLEAR:
        STA ,X+
        CMPX #$C000
        BNE OGCLEAR
        JSR >WSLOADFONT
        JSR >HIGHSCORE
OGWAIT:
        JSR >RESTARTCHECK
        JSR >DELAY
        PULS X
        JMP >MAIN
OGEND:
        RTS
OVERMSG:
        FCB $31,$2B,$37,$2F,$20,$39,$40,$2F,$3C,$FF
EART:
        FCB $3E,$00,$6B,$00,$6B,$00,$3E,$00,$2A,$00,$49,$00,$88,$80,$1F,$00,$35,$80,$35,$80,$1F,$00,$15,$00,$24,$80,$44,$40,$0F,$80,$1A,$C0,$1A,$C0,$0F,$80,$0A,$80,$12,$40,$22,$20,$07,$C0,$0D,$60,$0D,$60,$07,$C0,$05,$40,$09,$20,$11,$10,$03,$E0,$06,$B0,$06,$B0,$03,$E0,$02,$A0,$04,$90,$08,$88,$01,$F0,$03,$58,$03,$58,$01,$F0,$01,$50,$02,$48,$04,$44,$00,$F8,$01,$AC,$01,$AC,$00,$F8,$00,$A8,$01,$24,$02,$22,$00,$7C,$00,$D6,$00,$D6,$00,$7C,$00,$54,$00,$92,$01,$11
MART:
        FCB $3E,$00,$63,$00,$63,$00,$3E,$00,$2A,$00,$49,$00,$88,$80,$1F,$00,$31,$80,$31,$80,$1F,$00,$15,$00,$24,$80,$44,$40,$0F,$80,$18,$C0,$18,$C0,$0F,$80,$0A,$80,$12,$40,$22,$20,$07,$C0,$0C,$60,$0C,$60,$07,$C0,$05,$40,$09,$20,$11,$10,$03,$E0,$06,$30,$06,$30,$03,$E0,$02,$A0,$04,$90,$08,$88,$01,$F0,$03,$18,$03,$18,$01,$F0,$01,$50,$02,$48,$04,$44,$00,$F8,$01,$8C,$01,$8C,$00,$F8,$00,$A8,$01,$24,$02,$22,$00,$7C,$00,$C6,$00,$C6,$00,$7C,$00,$54,$00,$92,$01,$11
BOMBERART:
        FCB $7C,$00,$84,$00,$B4,$00,$B4,$00,$84,$00,$F8,$00,$00,$00,$3E,$00,$42,$00,$5A,$00,$5A,$00,$42,$00,$7C,$00,$00,$00,$1F,$00,$21,$00,$2D,$00,$2D,$00,$21,$00,$3E,$00,$00,$00,$0F,$80,$10,$80,$16,$80,$16,$80,$10,$80,$1F,$00,$00,$00,$07,$C0,$08,$40,$0B,$40,$0B,$40,$08,$40,$0F,$80,$00,$00,$03,$E0,$04,$20,$05,$A0,$05,$A0,$04,$20,$07,$C0,$00,$00,$01,$F0,$02,$10,$02,$D0,$02,$D0,$02,$10,$03,$E0,$00,$00,$00,$F8,$01,$08,$01,$68,$01,$68,$01,$08,$01,$F0,$00,$00
PODART:
        FCB $38,$00,$7C,$00,$D6,$00,$FE,$00,$D6,$00,$7C,$00,$38,$00,$1C,$00,$3E,$00,$6B,$00,$7F,$00,$6B,$00,$3E,$00,$1C,$00,$0E,$00,$1F,$00,$35,$80,$3F,$80,$35,$80,$1F,$00,$0E,$00,$07,$00,$0F,$80,$1A,$C0,$1F,$C0,$1A,$C0,$0F,$80,$07,$00,$03,$80,$07,$C0,$0D,$60,$0F,$E0,$0D,$60,$07,$C0,$03,$80,$01,$C0,$03,$E0,$06,$B0,$07,$F0,$06,$B0,$03,$E0,$01,$C0,$00,$E0,$01,$F0,$03,$58,$03,$F8,$03,$58,$01,$F0,$00,$E0,$00,$70,$00,$F8,$01,$AC,$01,$FC,$01,$AC,$00,$F8,$00,$70
SWARMART:
        FCB $00,$00,$28,$00,$7C,$00,$38,$00,$44,$00,$00,$00,$00,$00,$00,$00,$14,$00,$3E,$00,$1C,$00,$22,$00,$00,$00,$00,$00,$00,$00,$0A,$00,$1F,$00,$0E,$00,$11,$00,$00,$00,$00,$00,$00,$00,$05,$00,$0F,$80,$07,$00,$08,$80,$00,$00,$00,$00,$00,$00,$02,$80,$07,$C0,$03,$80,$04,$40,$00,$00,$00,$00,$00,$00,$01,$40,$03,$E0,$01,$C0,$02,$20,$00,$00,$00,$00,$00,$00,$00,$A0,$01,$F0,$00,$E0,$01,$10,$00,$00,$00,$00,$00,$00,$00,$50,$00,$F8,$00,$70,$00,$88,$00,$00,$00,$00
BAITERART:
        FCB $1C,$00,$3E,$00,$FF,$80,$5D,$00,$00,$00,$00,$00,$00,$00,$0E,$00,$1F,$00,$7F,$C0,$2E,$80,$00,$00,$00,$00,$00,$00,$07,$00,$0F,$80,$3F,$E0,$17,$40,$00,$00,$00,$00,$00,$00,$03,$80,$07,$C0,$1F,$F0,$0B,$A0,$00,$00,$00,$00,$00,$00,$01,$C0,$03,$E0,$0F,$F8,$05,$D0,$00,$00,$00,$00,$00,$00,$00,$E0,$01,$F0,$07,$FC,$02,$E8,$00,$00,$00,$00,$00,$00,$00,$70,$00,$F8,$03,$FE,$01,$74,$00,$00,$00,$00,$00,$00,$00,$38,$00,$7C,$01,$FF,$00,$BA,$00,$00,$00,$00,$00,$00
ARTPTRS:
        FDB EART
        FDB MART
        FDB BOMBERART
        FDB PODART
        FDB SWARMART
        FDB BAITERART
ENEMYPOINTS:
        FCB $0F,$0F,$19,$64,$0F,$14
BXFRAMES:
        FCB $FE,$FE,$FF,$FE,$00,$FE,$01,$FE,$02,$FE,$FD,$FF,$FE,$FF,$00,$FF,$02,$FF,$03,$FF,$FD,$00,$FE,$00,$00,$00,$02,$00,$03,$00,$FE,$01,$FF,$01,$00,$01,$01,$01,$02,$01,$FE,$02,$00,$02,$02,$02,$FD,$03,$00,$03,$03,$03,$FC,$04,$00,$04,$04,$04,$FD,$FD,$FE,$FD,$00,$FD,$01,$FD,$03,$FD,$FB,$FE,$FD,$FE,$00,$FE,$03,$FE,$04,$FE,$FB,$00,$FD,$00,$00,$00,$03,$00,$04,$00,$FD,$01,$FE,$01,$00,$01,$01,$01,$03,$01,$FD,$03,$00,$03,$03,$03,$FB,$04,$00,$04,$04,$04,$FA,$06,$00,$06,$06,$06,$FC,$FC,$FD,$FC,$00,$FC,$01,$FC,$04,$FC,$F9,$FD,$FC,$FD,$00,$FD,$04,$FD,$05,$FD,$F9,$00,$FC,$00,$00,$00,$04,$00,$05,$00,$FC,$01,$FD,$01,$00,$01,$01,$01,$04,$01,$FC,$04,$00,$04,$04,$04,$F9,$05,$00,$05,$05,$05,$F8,$08,$00,$08,$08,$08,$FB,$FB,$FC,$FB,$00,$FB,$01,$FB,$05,$FB,$F7,$FC,$FB,$FC,$00,$FC,$05,$FC,$06,$FC,$F7,$00,$FB,$00,$00,$00,$05,$00,$06,$00,$FB,$01,$FC,$01,$00,$01,$01,$01,$05,$01,$FB,$05,$00,$05,$05,$05,$F7,$06,$00,$06,$06,$06,$F6,$0A,$00,$0A,$0A,$0A,$F9,$F9,$FA,$F9,$00,$F9,$01,$F9,$07,$F9,$F3,$FA,$F9,$FA,$00,$FA,$07,$FA,$08,$FA,$F3,$00,$F9,$00,$00,$00,$07,$00,$08,$00,$F9,$01,$FA,$01,$00,$01,$01,$01,$07,$01,$F9,$07,$00,$07,$07,$07,$F3,$08,$00,$08,$08,$08,$F2,$0E,$00,$0E,$0E,$0E,$F7,$F7,$F8,$F7,$00,$F7,$01,$F7,$09,$F7,$EF,$F8,$F7,$F8,$00,$F8,$09,$F8,$0A,$F8,$EF,$00,$F7,$00,$00,$00,$09,$00,$0A,$00,$F7,$01,$F8,$01,$00,$01,$01,$01,$09,$01,$F7,$09,$00,$09,$09,$09,$EF,$0A,$00,$0A,$0A,$0A,$EE,$12,$00,$12,$12,$12,$F5,$F5,$F6,$F5,$00,$F5,$01,$F5,$0B,$F5,$EB,$F6,$F5,$F6,$00,$F6,$0B,$F6,$0C,$F6,$EB,$00,$F5,$00,$00,$00,$0B,$00,$0C,$00,$F5,$01,$F6,$01,$00,$01,$01,$01,$0B,$01,$F5,$0B,$00,$0B,$0B,$0B,$EB,$0C,$00,$0C,$0C,$0C,$EA,$16,$00,$16,$16,$16,$F3,$F3,$F4,$F3,$00,$F3,$01,$F3,$0D,$F3,$E7,$F4,$F3,$F4,$00,$F4,$0D,$F4,$0E,$F4,$E7,$00,$F3,$00,$00,$00,$0D,$00,$0E,$00,$F3,$01,$F4,$01,$00,$01,$01,$01,$0D,$01,$F3,$0D,$00,$0D,$0D,$0D,$E7,$0E,$00,$0E,$0E,$0E,$E6,$1A,$00,$1A,$1A,$1A,$F1,$F1,$F2,$F1,$00,$F1,$01,$F1,$0F,$F1,$E3,$F2,$F1,$F2,$00,$F2,$0F,$F2,$10,$F2,$E3,$00,$F1,$00,$00,$00,$0F,$00,$10,$00,$F1,$01,$F2,$01,$00,$01,$01,$01,$0F,$01,$F1,$0F,$00,$0F,$0F,$0F,$E3,$10,$00,$10,$10,$10,$E2,$1E,$00,$1E,$1E,$1E,$EF,$EF,$F0,$EF,$00,$EF,$01,$EF,$11,$EF,$DF,$F0,$EF,$F0,$00,$F0,$11,$F0,$12,$F0,$DF,$00,$EF,$00,$00,$00,$11,$00,$12,$00,$EF,$01,$F0,$01,$00,$01,$01,$01,$11,$01,$EF,$11,$00,$11,$11,$11,$DF,$12,$00,$12,$12,$12,$DE,$22,$00,$22,$22,$22,$ED,$ED,$EE,$ED,$00,$ED,$01,$ED,$13,$ED,$DB,$EE,$ED,$EE,$00,$EE,$13,$EE,$14,$EE,$DB,$00,$ED,$00,$00,$00,$13,$00,$14,$00,$ED,$01,$EE,$01,$00,$01,$01,$01,$13,$01,$ED,$13,$00,$13,$13,$13,$DB,$14,$00,$14,$14,$14,$DA,$26,$00,$26,$26,$26,$EB,$EB,$EC,$EB,$00,$EB,$01,$EB,$15,$EB,$D7,$EC,$EB,$EC,$00,$EC,$15,$EC,$16,$EC,$D7,$00,$EB,$00,$00,$00,$15,$00,$16,$00,$EB,$01,$EC,$01,$00,$01,$01,$01,$15,$01,$EB,$15,$00,$15,$15,$15,$D7,$16,$00,$16,$16,$16,$D6,$2A,$00,$2A,$2A,$2A,$E9,$E9,$EA,$E9,$00,$E9,$01,$E9,$17,$E9,$D3,$EA,$E9,$EA,$00,$EA,$17,$EA,$18,$EA,$D3,$00,$E9,$00,$00,$00,$17,$00,$18,$00,$E9,$01,$EA,$01,$00,$01,$01,$01,$17,$01,$E9,$17,$00,$17,$17,$17,$D3,$18,$00,$18,$18,$18,$D2,$2E,$00,$2E,$2E,$2E,$E7,$E7,$E8,$E7,$00,$E7,$01,$E7,$19,$E7,$CF,$E8,$E7,$E8,$00,$E8,$19,$E8,$1A,$E8,$CF,$00,$E7,$00,$00,$00,$19,$00,$1A,$00,$E7,$01,$E8,$01,$00,$01,$01,$01,$19,$01,$E7,$19,$00,$19,$19,$19,$CF,$1A,$00,$1A,$1A,$1A,$CE,$32,$00,$32,$32,$32,$E5,$E5,$E6,$E5,$00,$E5,$01,$E5,$1B,$E5,$CB,$E6,$E5,$E6,$00,$E6,$1B,$E6,$1C,$E6,$CB,$00,$E5,$00,$00,$00,$1B,$00,$1C,$00,$E5,$01,$E6,$01,$00,$01,$01,$01,$1B,$01,$E5,$1B,$00,$1B,$1B,$1B,$CB,$1C,$00,$1C,$1C,$1C,$CA,$36,$00,$36,$36,$36
EXTRACARRY:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
EXRESET:
        LDX #EXTRACARRY
        CLRA
        STA 0,X
        STA 1,X
        STA 2,X
        STA 3,X
        STA 4,X
        STA 5,X
        STA 6,X
        STA 7,X
        STA 8,X
        STA 9,X
        STA 10,X
        CLR <EXCOUNT
        RTS
EXDELIVER:
        TST <EXCOUNT
        BNE EXDGO
        RTS
EXDGO:
        LDA #$01
        STA <EXID
        LDA #$0A
        STA <HBOFF
EXDLOOP:
        LDX #EXTRACARRY
        LDA <EXID
        LDB A,X
        BEQ EXDNEXT
        CLRB
        STB A,X
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0000
        ANDA #$07
        ADDB <HBOFF
        BCC EXDXOK
        INCA
EXDXOK:
        ANDA #$07
        STD <HPOS
        LDA <EXID
        JSR >HPLACE
        INC <RESCUES
        LDA #$32
        JSR >ADDSCORE
        JSR >BONUSLAND
        LDA <HBOFF
        ADDA #$04
        STA <HBOFF
EXDNEXT:
        INC <EXID
        LDA <EXID
        CMPA #$0B
        BLO EXDLOOP
        CLR <EXCOUNT
        RTS
EXDEATH:
        TST <EXCOUNT
        BNE EXKGO
        RTS
EXKGO:
        LDA #$01
        STA <EXID
EXKLOOP:
        LDX #EXTRACARRY
        LDA <EXID
        LDB A,X
        BEQ EXKNEXT
        JSR >HLOSE
EXKNEXT:
        INC <EXID
        LDA <EXID
        CMPA #$0B
        BLO EXKLOOP
        JMP >EXRESET
EXDRAW:
        TST <EXCOUNT
        BNE EXDRAWGO
        RTS
EXDRAWGO:
        LDA #$01
        STA <EXID
        LDA #$0A
        STA <HBOFF
EXDRAWLOOP:
        LDX #EXTRACARRY
        LDA <EXID
        LDB A,X
        BEQ EXDRAWNEXT
        STA <FALLID
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0000
        ANDA #$07
        ADDB <HBOFF
        BCC EXDRAWX
        INCA
EXDRAWX:
        ANDA #$07
        STD <FX
        LDA <YP
        ADDA #$06
        BCS EXDRAWNEXT
        STA <FY
        JSR >FDRAW
        LDA <HBOFF
        ADDA #$04
        STA <HBOFF
EXDRAWNEXT:
        INC <EXID
        LDA <EXID
        CMPA #$0B
        BLO EXDRAWLOOP
        RTS
HUMBURSTON:
        LDA #$08
        STA <HBT
        RTS
HUMBURST:
        TST <HBT
        BNE HBGO
        RTS
HBGO:
        DEC <HBT
        BNE HBLIVE
        RTS
HBLIVE:
        LDA #$08
        SUBA <HBT
        LSRA
        INCA
        STA <HBOFF
        LDD <HBX
        SUBD <CAM
        ANDA #$07
        SUBB <HBOFF
        BCS HBNO0
        CMPA #$00
        BNE HBNO0
        STB <BXX
        LDA <HBY
        SUBA <HBOFF
        BCS HBNO0
        CMPA #$20
        BLO HBNO0
        STA <BYY
        JSR >BXPIX
HBNO0:
        LDD <HBX
        SUBD <CAM
        ANDA #$07
        ADDB <HBOFF
        BCS HBNO1
        CMPA #$00
        BNE HBNO1
        STB <BXX
        LDA <HBY
        SUBA <HBOFF
        BCS HBNO1
        CMPA #$20
        BLO HBNO1
        STA <BYY
        JSR >BXPIX
HBNO1:
        LDD <HBX
        SUBD <CAM
        ANDA #$07
        SUBB <HBOFF
        BCS HBNO2
        CMPA #$00
        BNE HBNO2
        STB <BXX
        LDA <HBY
        ADDA <HBOFF
        BCS HBNO2
        CMPA #$20
        BLO HBNO2
        STA <BYY
        JSR >BXPIX
HBNO2:
        LDD <HBX
        SUBD <CAM
        ANDA #$07
        ADDB <HBOFF
        BCS HBNO3
        CMPA #$00
        BNE HBNO3
        STB <BXX
        LDA <HBY
        ADDA <HBOFF
        BCS HBNO3
        CMPA #$20
        BLO HBNO3
        STA <BYY
        JSR >BXPIX
HBNO3:
        LDA #$FF
        STA $E600
        RTS
DELAY:
        LDY #$0040
WAIT:
        LEAY -1,Y
        BNE WAIT
        RTS
HULL_L:
        FCB $00,$18,$00,$00,$3C,$00,$00,$7E,$00,$17,$FC,$00,$FF,$FE,$00,$01,$F8,$00
HULL_R:
        FCB $00,$18,$00,$00,$3C,$00,$00,$7E,$00,$00,$3F,$E8,$00,$7F,$FF,$00,$1F,$80
IDLE_L:
        FCB $00,$00,$00,$00,$00,$40,$00,$00,$C0,$00,$00,$A0,$00,$00,$C0,$00,$00,$40,$00,$00,$00,$00,$00,$40,$00,$00,$80,$00,$00,$E0,$00,$00,$80,$00,$00,$40,$00,$00,$00,$00,$00,$40,$00,$00,$A0,$00,$00,$C0,$00,$00,$A0,$00,$00,$40,$00,$00,$00,$00,$00,$40,$00,$00,$C0,$00,$00,$80,$00,$00,$C0,$00,$00,$40
THRUST_L:
        FCB $00,$00,$00,$00,$00,$50,$00,$00,$E8,$00,$00,$DB,$00,$00,$E4,$00,$00,$50,$00,$00,$00,$00,$00,$60,$00,$00,$D4,$00,$00,$AA,$00,$00,$D8,$00,$00,$60,$00,$00,$00,$00,$00,$40,$00,$00,$EA,$00,$00,$D5,$00,$00,$B0,$00,$00,$40,$00,$00,$00,$00,$00,$50,$00,$00,$A8,$00,$00,$EB,$00,$00,$E4,$00,$00,$40
IDLE_R:
        FCB $00,$00,$00,$02,$00,$00,$03,$00,$00,$05,$00,$00,$03,$00,$00,$02,$00,$00,$00,$00,$00,$02,$00,$00,$01,$00,$00,$07,$00,$00,$01,$00,$00,$02,$00,$00,$00,$00,$00,$02,$00,$00,$05,$00,$00,$03,$00,$00,$05,$00,$00,$02,$00,$00,$00,$00,$00,$02,$00,$00,$03,$00,$00,$01,$00,$00,$03,$00,$00,$02,$00,$00
THRUST_R:
        FCB $00,$00,$00,$0A,$00,$00,$17,$00,$00,$DB,$00,$00,$27,$00,$00,$0A,$00,$00,$00,$00,$00,$06,$00,$00,$2B,$00,$00,$55,$00,$00,$1B,$00,$00,$06,$00,$00,$00,$00,$00,$02,$00,$00,$57,$00,$00,$AB,$00,$00,$0D,$00,$00,$02,$00,$00,$00,$00,$00,$0A,$00,$00,$15,$00,$00,$D7,$00,$00,$27,$00,$00,$02,$00,$00
SHIPFRAMES:
        FCB $00,$18,$00,$00,$00,$3C,$40,$00,$00,$7E,$C0,$00,$17,$FC,$A0,$00,$FF,$FE,$C0,$00,$01,$F8,$40,$00,$00,$0C,$00,$00,$00,$1E,$20,$00,$00,$3F,$60,$00,$0B,$FE,$50,$00,$7F,$FF,$60,$00,$00,$FC,$20,$00,$00,$06,$00,$00,$00,$0F,$10,$00,$00,$1F,$B0,$00,$05,$FF,$28,$00,$3F,$FF,$B0,$00,$00,$7E,$10,$00,$00,$03,$00,$00,$00,$07,$88,$00,$00,$0F,$D8,$00,$02,$FF,$94,$00,$1F,$FF,$D8,$00,$00,$3F,$08,$00,$00,$01,$80,$00,$00,$03,$C4,$00,$00,$07,$EC,$00,$01,$7F,$CA,$00,$0F,$FF,$EC,$00,$00,$1F,$84,$00,$00,$00,$C0,$00,$00,$01,$E2,$00,$00,$03,$F6,$00,$00,$BF,$E5,$00,$07,$FF,$F6,$00,$00,$0F,$C2,$00,$00,$00,$60,$00,$00,$00,$F1,$00,$00,$01,$FB,$00,$00,$5F,$F2,$80,$03,$FF,$FB,$00,$00,$07,$E1,$00,$00,$00,$30,$00,$00,$00,$78,$80,$00,$00,$FD,$80,$00,$2F,$F9,$40,$01,$FF,$FD,$80,$00,$03,$F0,$80,$00,$18,$00,$00,$00,$3C,$40,$00,$00,$7E,$80,$00,$17,$FC,$E0,$00,$FF,$FE,$80,$00,$01,$F8,$40,$00,$00,$0C,$00,$00,$00,$1E,$20,$00,$00,$3F,$40,$00,$0B,$FE,$70,$00,$7F,$FF,$40,$00,$00,$FC,$20,$00,$00,$06,$00,$00,$00,$0F,$10,$00,$00,$1F,$A0,$00,$05,$FF,$38,$00,$3F,$FF,$A0,$00,$00,$7E,$10,$00,$00,$03,$00,$00,$00,$07,$88,$00,$00,$0F,$D0,$00,$02,$FF,$9C,$00,$1F,$FF,$D0,$00,$00,$3F,$08,$00,$00,$01,$80,$00,$00,$03,$C4,$00,$00,$07,$E8,$00,$01,$7F,$CE,$00,$0F,$FF,$E8,$00,$00,$1F,$84,$00,$00,$00,$C0,$00,$00,$01,$E2,$00,$00,$03,$F4,$00,$00,$BF,$E7,$00,$07,$FF,$F4,$00,$00,$0F,$C2,$00,$00,$00,$60,$00,$00,$00,$F1,$00,$00,$01,$FA,$00,$00,$5F,$F3,$80,$03,$FF,$FA,$00,$00,$07,$E1,$00,$00,$00,$30,$00,$00,$00,$78,$80,$00,$00,$FD,$00,$00,$2F,$F9,$C0,$01,$FF,$FD,$00,$00,$03,$F0,$80,$00,$18,$00,$00,$00,$3C,$40,$00,$00,$7E,$A0,$00,$17,$FC,$C0,$00,$FF,$FE,$A0,$00,$01,$F8,$40,$00,$00,$0C,$00,$00,$00,$1E,$20,$00,$00,$3F,$50,$00,$0B,$FE,$60,$00,$7F,$FF,$50,$00,$00,$FC,$20,$00,$00,$06,$00,$00,$00,$0F,$10,$00,$00,$1F,$A8,$00,$05,$FF,$30,$00,$3F,$FF,$A8,$00,$00,$7E,$10,$00,$00,$03,$00,$00,$00,$07,$88,$00,$00,$0F,$D4,$00,$02,$FF,$98,$00,$1F,$FF,$D4,$00,$00,$3F,$08,$00,$00,$01,$80,$00,$00,$03,$C4,$00,$00,$07,$EA,$00,$01,$7F,$CC,$00,$0F,$FF,$EA,$00,$00,$1F,$84,$00,$00,$00,$C0,$00,$00,$01,$E2,$00,$00,$03,$F5,$00,$00,$BF,$E6,$00,$07,$FF,$F5,$00,$00,$0F,$C2,$00,$00,$00,$60,$00,$00,$00,$F1,$00,$00,$01,$FA,$80,$00,$5F,$F3,$00,$03,$FF,$FA,$80,$00,$07,$E1,$00,$00,$00,$30,$00,$00,$00,$78,$80,$00,$00,$FD,$40,$00,$2F,$F9,$80,$01,$FF,$FD,$40,$00,$03,$F0,$80,$00,$18,$00,$00,$00,$3C,$40,$00,$00,$7E,$C0,$00,$17,$FC,$80,$00,$FF,$FE,$C0,$00,$01,$F8,$40,$00,$00,$0C,$00,$00,$00,$1E,$20,$00,$00,$3F,$60,$00,$0B,$FE,$40,$00,$7F,$FF,$60,$00,$00,$FC,$20,$00,$00,$06,$00,$00,$00,$0F,$10,$00,$00,$1F,$B0,$00,$05,$FF,$20,$00,$3F,$FF,$B0,$00,$00,$7E,$10,$00,$00,$03,$00,$00,$00,$07,$88,$00,$00,$0F,$D8,$00,$02,$FF,$90,$00,$1F,$FF,$D8,$00,$00,$3F,$08,$00,$00,$01,$80,$00,$00,$03,$C4,$00,$00,$07,$EC,$00,$01,$7F,$C8,$00,$0F,$FF,$EC,$00,$00,$1F,$84,$00,$00,$00,$C0,$00,$00,$01,$E2,$00,$00,$03,$F6,$00,$00,$BF,$E4,$00,$07,$FF,$F6,$00,$00,$0F,$C2,$00,$00,$00,$60,$00,$00,$00,$F1,$00,$00,$01,$FB,$00,$00,$5F,$F2,$00,$03,$FF,$FB,$00,$00,$07,$E1,$00,$00,$00,$30,$00,$00,$00,$78,$80,$00,$00,$FD,$80,$00,$2F,$F9,$00,$01,$FF,$FD,$80,$00,$03,$F0,$80,$00,$18,$00,$00,$00,$3C,$50,$00,$00,$7E,$E8,$00,$17,$FC,$DB,$00,$FF,$FE,$E4,$00,$01,$F8,$50,$00,$00,$0C,$00,$00,$00,$1E,$28,$00,$00,$3F,$74,$00,$0B,$FE,$6D,$80,$7F,$FF,$72,$00,$00,$FC,$28,$00,$00,$06,$00,$00,$00,$0F,$14,$00,$00,$1F,$BA,$00,$05,$FF,$36,$C0,$3F,$FF,$B9,$00,$00,$7E,$14,$00,$00,$03,$00,$00,$00,$07,$8A,$00,$00,$0F,$DD,$00,$02,$FF,$9B,$60,$1F,$FF,$DC,$80,$00,$3F,$0A,$00,$00,$01,$80,$00,$00,$03,$C5,$00,$00,$07,$EE,$80,$01,$7F,$CD,$B0,$0F,$FF,$EE,$40,$00,$1F,$85,$00,$00,$00,$C0,$00,$00,$01,$E2,$80,$00,$03,$F7,$40,$00,$BF,$E6,$D8,$07,$FF,$F7,$20,$00,$0F,$C2,$80,$00,$00,$60,$00,$00,$00,$F1,$40,$00,$01,$FB,$A0,$00,$5F,$F3,$6C,$03,$FF,$FB,$90,$00,$07,$E1,$40,$00,$00,$30,$00,$00,$00,$78,$A0,$00,$00,$FD,$D0,$00,$2F,$F9,$B6,$01,$FF,$FD,$C8,$00,$03,$F0,$A0,$00,$18,$00,$00,$00,$3C,$60,$00,$00,$7E,$D4,$00,$17,$FC,$AA,$00,$FF,$FE,$D8,$00,$01,$F8,$60,$00,$00,$0C,$00,$00,$00,$1E,$30,$00,$00,$3F,$6A,$00,$0B,$FE,$55,$00,$7F,$FF,$6C,$00,$00,$FC,$30,$00,$00,$06,$00,$00,$00,$0F,$18,$00,$00,$1F,$B5,$00,$05,$FF,$2A,$80,$3F,$FF,$B6,$00,$00,$7E,$18,$00,$00,$03,$00,$00,$00,$07,$8C,$00,$00,$0F,$DA,$80,$02,$FF,$95,$40,$1F,$FF,$DB,$00,$00,$3F,$0C,$00,$00,$01,$80,$00,$00,$03,$C6,$00,$00,$07,$ED,$40,$01,$7F,$CA,$A0,$0F,$FF,$ED,$80,$00,$1F,$86,$00,$00,$00,$C0,$00,$00,$01,$E3,$00,$00,$03,$F6,$A0,$00,$BF,$E5,$50,$07,$FF,$F6,$C0,$00,$0F,$C3,$00,$00,$00,$60,$00,$00,$00,$F1,$80,$00,$01,$FB,$50,$00,$5F,$F2,$A8,$03,$FF,$FB,$60,$00,$07,$E1,$80,$00,$00,$30,$00,$00,$00,$78,$C0,$00,$00,$FD,$A8,$00,$2F,$F9,$54,$01,$FF,$FD,$B0,$00,$03,$F0,$C0,$00,$18,$00,$00,$00,$3C,$40,$00,$00,$7E,$EA,$00,$17,$FC,$D5,$00,$FF,$FE,$B0,$00,$01,$F8,$40,$00,$00,$0C,$00,$00,$00,$1E,$20,$00,$00,$3F,$75,$00,$0B,$FE,$6A,$80,$7F,$FF,$58,$00,$00,$FC,$20,$00,$00,$06,$00,$00,$00,$0F,$10,$00,$00,$1F,$BA,$80,$05,$FF,$35,$40,$3F,$FF,$AC,$00,$00,$7E,$10,$00,$00,$03,$00,$00,$00,$07,$88,$00,$00,$0F,$DD,$40,$02,$FF,$9A,$A0,$1F,$FF,$D6,$00,$00,$3F,$08,$00,$00,$01,$80,$00,$00,$03,$C4,$00,$00,$07,$EE,$A0,$01,$7F,$CD,$50,$0F,$FF,$EB,$00,$00,$1F,$84,$00,$00,$00,$C0,$00,$00,$01,$E2,$00,$00,$03,$F7,$50,$00,$BF,$E6,$A8,$07,$FF,$F5,$80,$00,$0F,$C2,$00,$00,$00,$60,$00,$00,$00,$F1,$00,$00,$01,$FB,$A8,$00,$5F,$F3,$54,$03,$FF,$FA,$C0,$00,$07,$E1,$00,$00,$00,$30,$00,$00,$00,$78,$80,$00,$00,$FD,$D4,$00,$2F,$F9,$AA,$01,$FF,$FD,$60,$00,$03,$F0,$80,$00,$18,$00,$00,$00,$3C,$50,$00,$00,$7E,$A8,$00,$17,$FC,$EB,$00,$FF,$FE,$E4,$00,$01,$F8,$40,$00,$00,$0C,$00,$00,$00,$1E,$28,$00,$00,$3F,$54,$00,$0B,$FE,$75,$80,$7F,$FF,$72,$00,$00,$FC,$20,$00,$00,$06,$00,$00,$00,$0F,$14,$00,$00,$1F,$AA,$00,$05,$FF,$3A,$C0,$3F,$FF,$B9,$00,$00,$7E,$10,$00,$00,$03,$00,$00,$00,$07,$8A,$00,$00,$0F,$D5,$00,$02,$FF,$9D,$60,$1F,$FF,$DC,$80,$00,$3F,$08,$00,$00,$01,$80,$00,$00,$03,$C5,$00,$00,$07,$EA,$80,$01,$7F,$CE,$B0,$0F,$FF,$EE,$40,$00,$1F,$84,$00,$00,$00,$C0,$00,$00,$01,$E2,$80,$00,$03,$F5,$40,$00,$BF,$E7,$58,$07,$FF,$F7,$20,$00,$0F,$C2,$00,$00,$00,$60,$00,$00,$00,$F1,$40,$00,$01,$FA,$A0,$00,$5F,$F3,$AC,$03,$FF,$FB,$90,$00,$07,$E1,$00,$00,$00,$30,$00,$00,$00,$78,$A0,$00,$00,$FD,$50,$00,$2F,$F9,$D6,$01,$FF,$FD,$C8,$00,$03,$F0,$80,$00,$18,$00,$00,$02,$3C,$00,$00,$03,$7E,$00,$00,$05,$3F,$E8,$00,$03,$7F,$FF,$00,$02,$1F,$80,$00,$00,$0C,$00,$00,$01,$1E,$00,$00,$01,$BF,$00,$00,$02,$9F,$F4,$00,$01,$BF,$FF,$80,$01,$0F,$C0,$00,$00,$06,$00,$00,$00,$8F,$00,$00,$00,$DF,$80,$00,$01,$4F,$FA,$00,$00,$DF,$FF,$C0,$00,$87,$E0,$00,$00,$03,$00,$00,$00,$47,$80,$00,$00,$6F,$C0,$00,$00,$A7,$FD,$00,$00,$6F,$FF,$E0,$00,$43,$F0,$00,$00,$01,$80,$00,$00,$23,$C0,$00,$00,$37,$E0,$00,$00,$53,$FE,$80,$00,$37,$FF,$F0,$00,$21,$F8,$00,$00,$00,$C0,$00,$00,$11,$E0,$00,$00,$1B,$F0,$00,$00,$29,$FF,$40,$00,$1B,$FF,$F8,$00,$10,$FC,$00,$00,$00,$60,$00,$00,$08,$F0,$00,$00,$0D,$F8,$00,$00,$14,$FF,$A0,$00,$0D,$FF,$FC,$00,$08,$7E,$00,$00,$00,$30,$00,$00,$04,$78,$00,$00,$06,$FC,$00,$00,$0A,$7F,$D0,$00,$06,$FF,$FE,$00,$04,$3F,$00,$00,$18,$00,$00,$02,$3C,$00,$00,$01,$7E,$00,$00,$07,$3F,$E8,$00,$01,$7F,$FF,$00,$02,$1F,$80,$00,$00,$0C,$00,$00,$01,$1E,$00,$00,$00,$BF,$00,$00,$03,$9F,$F4,$00,$00,$BF,$FF,$80,$01,$0F,$C0,$00,$00,$06,$00,$00,$00,$8F,$00,$00,$00,$5F,$80,$00,$01,$CF,$FA,$00,$00,$5F,$FF,$C0,$00,$87,$E0,$00,$00,$03,$00,$00,$00,$47,$80,$00,$00,$2F,$C0,$00,$00,$E7,$FD,$00,$00,$2F,$FF,$E0,$00,$43,$F0,$00,$00,$01,$80,$00,$00,$23,$C0,$00,$00,$17,$E0,$00,$00,$73,$FE,$80,$00,$17,$FF,$F0,$00,$21,$F8,$00,$00,$00,$C0,$00,$00,$11,$E0,$00,$00,$0B,$F0,$00,$00,$39,$FF,$40,$00,$0B,$FF,$F8,$00,$10,$FC,$00,$00,$00,$60,$00,$00,$08,$F0,$00,$00,$05,$F8,$00,$00,$1C,$FF,$A0,$00,$05,$FF,$FC,$00,$08,$7E,$00,$00,$00,$30,$00,$00,$04,$78,$00,$00,$02,$FC,$00,$00,$0E,$7F,$D0,$00,$02,$FF,$FE,$00,$04,$3F,$00,$00,$18,$00,$00,$02,$3C,$00,$00,$05,$7E,$00,$00,$03,$3F,$E8,$00,$05,$7F,$FF,$00,$02,$1F,$80,$00,$00,$0C,$00,$00,$01,$1E,$00,$00,$02,$BF,$00,$00,$01,$9F,$F4,$00,$02,$BF,$FF,$80,$01,$0F,$C0,$00,$00,$06,$00,$00,$00,$8F,$00,$00,$01,$5F,$80,$00,$00,$CF,$FA,$00,$01,$5F,$FF,$C0,$00,$87,$E0,$00,$00,$03,$00,$00,$00,$47,$80,$00,$00,$AF,$C0,$00,$00,$67,$FD,$00,$00,$AF,$FF,$E0,$00,$43,$F0,$00,$00,$01,$80,$00,$00,$23,$C0,$00,$00,$57,$E0,$00,$00,$33,$FE,$80,$00,$57,$FF,$F0,$00,$21,$F8,$00,$00,$00,$C0,$00,$00,$11,$E0,$00,$00,$2B,$F0,$00,$00,$19,$FF,$40,$00,$2B,$FF,$F8,$00,$10,$FC,$00,$00,$00,$60,$00,$00,$08,$F0,$00,$00,$15,$F8,$00,$00,$0C,$FF,$A0,$00,$15,$FF,$FC,$00,$08,$7E,$00,$00,$00,$30,$00,$00,$04,$78,$00,$00,$0A,$FC,$00,$00,$06,$7F,$D0,$00,$0A,$FF,$FE,$00,$04,$3F,$00,$00,$18,$00,$00,$02,$3C,$00,$00,$03,$7E,$00,$00,$01,$3F,$E8,$00,$03,$7F,$FF,$00,$02,$1F,$80,$00,$00,$0C,$00,$00,$01,$1E,$00,$00,$01,$BF,$00,$00,$00,$9F,$F4,$00,$01,$BF,$FF,$80,$01,$0F,$C0,$00,$00,$06,$00,$00,$00,$8F,$00,$00,$00,$DF,$80,$00,$00,$4F,$FA,$00,$00,$DF,$FF,$C0,$00,$87,$E0,$00,$00,$03,$00,$00,$00,$47,$80,$00,$00,$6F,$C0,$00,$00,$27,$FD,$00,$00,$6F,$FF,$E0,$00,$43,$F0,$00,$00,$01,$80,$00,$00,$23,$C0,$00,$00,$37,$E0,$00,$00,$13,$FE,$80,$00,$37,$FF,$F0,$00,$21,$F8,$00,$00,$00,$C0,$00,$00,$11,$E0,$00,$00,$1B,$F0,$00,$00,$09,$FF,$40,$00,$1B,$FF,$F8,$00,$10,$FC,$00,$00,$00,$60,$00,$00,$08,$F0,$00,$00,$0D,$F8,$00,$00,$04,$FF,$A0,$00,$0D,$FF,$FC,$00,$08,$7E,$00,$00,$00,$30,$00,$00,$04,$78,$00,$00,$06,$FC,$00,$00,$02,$7F,$D0,$00,$06,$FF,$FE,$00,$04,$3F,$00,$00,$18,$00,$00,$0A,$3C,$00,$00,$17,$7E,$00,$00,$DB,$3F,$E8,$00,$27,$7F,$FF,$00,$0A,$1F,$80,$00,$00,$0C,$00,$00,$05,$1E,$00,$00,$0B,$BF,$00,$00,$6D,$9F,$F4,$00,$13,$BF,$FF,$80,$05,$0F,$C0,$00,$00,$06,$00,$00,$02,$8F,$00,$00,$05,$DF,$80,$00,$36,$CF,$FA,$00,$09,$DF,$FF,$C0,$02,$87,$E0,$00,$00,$03,$00,$00,$01,$47,$80,$00,$02,$EF,$C0,$00,$1B,$67,$FD,$00,$04,$EF,$FF,$E0,$01,$43,$F0,$00,$00,$01,$80,$00,$00,$A3,$C0,$00,$01,$77,$E0,$00,$0D,$B3,$FE,$80,$02,$77,$FF,$F0,$00,$A1,$F8,$00,$00,$00,$C0,$00,$00,$51,$E0,$00,$00,$BB,$F0,$00,$06,$D9,$FF,$40,$01,$3B,$FF,$F8,$00,$50,$FC,$00,$00,$00,$60,$00,$00,$28,$F0,$00,$00,$5D,$F8,$00,$03,$6C,$FF,$A0,$00,$9D,$FF,$FC,$00,$28,$7E,$00,$00,$00,$30,$00,$00,$14,$78,$00,$00,$2E,$FC,$00,$01,$B6,$7F,$D0,$00,$4E,$FF,$FE,$00,$14,$3F,$00,$00,$18,$00,$00,$06,$3C,$00,$00,$2B,$7E,$00,$00,$55,$3F,$E8,$00,$1B,$7F,$FF,$00,$06,$1F,$80,$00,$00,$0C,$00,$00,$03,$1E,$00,$00,$15,$BF,$00,$00,$2A,$9F,$F4,$00,$0D,$BF,$FF,$80,$03,$0F,$C0,$00,$00,$06,$00,$00,$01,$8F,$00,$00,$0A,$DF,$80,$00,$15,$4F,$FA,$00,$06,$DF,$FF,$C0,$01,$87,$E0,$00,$00,$03,$00,$00,$00,$C7,$80,$00,$05,$6F,$C0,$00,$0A,$A7,$FD,$00,$03,$6F,$FF,$E0,$00,$C3,$F0,$00,$00,$01,$80,$00,$00,$63,$C0,$00,$02,$B7,$E0,$00,$05,$53,$FE,$80,$01,$B7,$FF,$F0,$00,$61,$F8,$00,$00,$00,$C0,$00,$00,$31,$E0,$00,$01,$5B,$F0,$00,$02,$A9,$FF,$40,$00,$DB,$FF,$F8,$00,$30,$FC,$00,$00,$00,$60,$00,$00,$18,$F0,$00,$00,$AD,$F8,$00,$01,$54,$FF,$A0,$00,$6D,$FF,$FC,$00,$18,$7E,$00,$00,$00,$30,$00,$00,$0C,$78,$00,$00,$56,$FC,$00,$00,$AA,$7F,$D0,$00,$36,$FF,$FE,$00,$0C,$3F,$00,$00,$18,$00,$00,$02,$3C,$00,$00,$57,$7E,$00,$00,$AB,$3F,$E8,$00,$0D,$7F,$FF,$00,$02,$1F,$80,$00,$00,$0C,$00,$00,$01,$1E,$00,$00,$2B,$BF,$00,$00,$55,$9F,$F4,$00,$06,$BF,$FF,$80,$01,$0F,$C0,$00,$00,$06,$00,$00,$00,$8F,$00,$00,$15,$DF,$80,$00,$2A,$CF,$FA,$00,$03,$5F,$FF,$C0,$00,$87,$E0,$00,$00,$03,$00,$00,$00,$47,$80,$00,$0A,$EF,$C0,$00,$15,$67,$FD,$00,$01,$AF,$FF,$E0,$00,$43,$F0,$00,$00,$01,$80,$00,$00,$23,$C0,$00,$05,$77,$E0,$00,$0A,$B3,$FE,$80,$00,$D7,$FF,$F0,$00,$21,$F8,$00,$00,$00,$C0,$00,$00,$11,$E0,$00,$02,$BB,$F0,$00,$05,$59,$FF,$40,$00,$6B,$FF,$F8,$00,$10,$FC,$00,$00,$00,$60,$00,$00,$08,$F0,$00,$01,$5D,$F8,$00,$02,$AC,$FF,$A0,$00,$35,$FF,$FC,$00,$08,$7E,$00,$00,$00,$30,$00,$00,$04,$78,$00,$00,$AE,$FC,$00,$01,$56,$7F,$D0,$00,$1A,$FF,$FE,$00,$04,$3F,$00,$00,$18,$00,$00,$0A,$3C,$00,$00,$15,$7E,$00,$00,$D7,$3F,$E8,$00,$27,$7F,$FF,$00,$02,$1F,$80,$00,$00,$0C,$00,$00,$05,$1E,$00,$00,$0A,$BF,$00,$00,$6B,$9F,$F4,$00,$13,$BF,$FF,$80,$01,$0F,$C0,$00,$00,$06,$00,$00,$02,$8F,$00,$00,$05,$5F,$80,$00,$35,$CF,$FA,$00,$09,$DF,$FF,$C0,$00,$87,$E0,$00,$00,$03,$00,$00,$01,$47,$80,$00,$02,$AF,$C0,$00,$1A,$E7,$FD,$00,$04,$EF,$FF,$E0,$00,$43,$F0,$00,$00,$01,$80,$00,$00,$A3,$C0,$00,$01,$57,$E0,$00,$0D,$73,$FE,$80,$02,$77,$FF,$F0,$00,$21,$F8,$00,$00,$00,$C0,$00,$00,$51,$E0,$00,$00,$AB,$F0,$00,$06,$B9,$FF,$40,$01,$3B,$FF,$F8,$00,$10,$FC,$00,$00,$00,$60,$00,$00,$28,$F0,$00,$00,$55,$F8,$00,$03,$5C,$FF,$A0,$00,$9D,$FF,$FC,$00,$08,$7E,$00,$00,$00,$30,$00,$00,$14,$78,$00,$00,$2A,$FC,$00,$01,$AE,$7F,$D0,$00,$4E,$FF,$FE,$00,$04,$3F,$00
TERRMAP0:
        FCB $20,$20,$20,$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$42,$43,$44,$29,$2A,$45,$46,$47,$48,$49,$4A,$3D,$3E,$4B,$4C,$4D,$4E,$4F,$50,$51,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$22,$23,$24,$25,$26,$53,$54,$55,$56,$57,$58,$4D,$4E,$4F,$50,$51,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$22,$23
TERRMAP1:
        FCB $2D,$2E,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$39,$3A,$6B,$6C,$6D,$6E,$6F,$70,$71,$71,$72,$73,$74,$75,$76,$77,$2D,$2E,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$20,$20,$20,$20,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$39,$3A,$6B,$6C,$6D,$6E,$6F,$70,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$72,$73,$74,$75,$76,$77,$2D,$2E,$59,$5A,$5B,$5C,$5D
WORLDBLOCKS:
        FCB $4C,$08,$10,$18,$20,$28,$30,$60,$68,$72,$77,$7F,$07,$0F,$17,$1F,$27,$2F,$5F,$67,$72,$72,$72,$72,$72,$77,$7F,$07,$0F,$17,$1F,$27,$2F,$5F,$67,$72,$72,$72,$72,$72,$72,$79,$4D,$09,$11,$19,$21,$29,$31,$61,$69,$72,$72,$72,$72,$74,$7C,$04,$0C,$14,$1C,$24,$2C,$5C,$64,$72,$72,$72,$72,$72,$72,$75,$7D,$51,$59,$61,$69,$72,$72,$72,$72,$74,$7C,$04,$0C,$14,$1C,$24,$2C,$5C,$64,$72,$78,$4C,$54,$5C,$64,$72,$72,$72,$72,$72,$72,$77,$7F,$53,$5B,$63,$6B,$79,$4D,$55,$5D,$65,$72,$77,$7F,$53,$5B,$63,$6B,$72,$72,$72,$72,$72,$76,$7E,$06,$0E,$16,$1E,$26,$2E,$5E,$66,$72,$72,$72,$72,$72,$72,$76,$7E,$52,$5A,$62,$6A,$72,$77,$7F,$53,$5B,$63,$6B,$72,$78,$4C,$54,$5C,$64,$72,$72,$72,$72,$72,$72,$75,$7D,$05,$0D,$15,$1D,$25,$2D,$5D,$65,$72,$73,$7B,$03,$0B,$13,$1B,$23,$2B,$33,$63,$6B,$72,$72,$72,$72,$79,$4D,$55,$5D,$65,$75,$7D,$05,$0D,$15,$1D,$25,$2D,$5D,$65,$72,$72,$72,$72,$72,$72,$7A,$4E,$56,$5E,$66,$72,$72,$72,$7A,$4E,$56,$5E,$66,$72,$74,$7C,$04,$0C,$14,$1C,$24,$2C,$5C,$64,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$78,$4C,$08,$10,$18,$20,$28,$30,$60,$68,$72,$77,$7F,$07,$0F,$17,$1F,$27,$2F,$5F,$67,$72,$72,$72,$72,$72,$77,$7F,$07,$0F,$17,$1F,$27
PATROLHEIGHT:
        FCB $C4,$BC,$B4,$B0,$B7,$B8,$B7,$BF,$C6,$C8,$C8,$C5,$BD,$B5,$B0,$B6,$B9,$B6,$BE,$C6,$C8,$C8,$C8,$C8,$C8,$C8,$C5,$BD,$B5,$B0,$B6,$B9,$B6,$BE,$C6,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C3,$BB,$B3,$B1,$B8,$B7,$B8,$C0,$C7,$C8,$C8,$C8,$C8,$C8,$C7,$C0,$B8,$B1,$B3,$BA,$B6,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BF,$BA,$C0,$C7,$C8,$C8,$C8,$C8,$C8,$C7,$C0,$B8,$B1,$B3,$BA,$B6,$BB,$C3,$C8,$C8,$C4,$BC,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C5,$BD,$BA,$C2,$C7,$C8,$C3,$BB,$BC,$C4,$C8,$C8,$C5,$BD,$BA,$C2,$C7,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BE,$B6,$B0,$B5,$B9,$B6,$BD,$C5,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BE,$BA,$C1,$C7,$C8,$C8,$C5,$BD,$BA,$C2,$C7,$C8,$C8,$C4,$BC,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BF,$B7,$B0,$B4,$BA,$B6,$BC,$C4,$C8,$C8,$C7,$C1,$B9,$B1,$B2,$B9,$B6,$BA,$C2,$C7,$C8,$C8,$C8,$C8,$C8,$C3,$BB,$BC,$C4,$C8,$C6,$BF,$B7,$B0,$B4,$BA,$B6,$BC,$C4,$C8,$C8,$C8,$C8,$C8,$C8,$C7,$C2,$BA,$BD,$C5,$C8,$C8,$C8,$C7,$C2,$BA,$BD,$C5,$C8,$C8,$C7,$C0,$B8,$B1,$B3,$BA,$B6,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8
TERRGLYPHS:
        FCB $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$E0,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C1,$BE,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$83,$7D,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$07,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$0F,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$1F,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$3F,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FA,$FD,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EE,$F5,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BE,$DD,$EB,$F7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$7D,$BB,$D7,$EF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$77,$AF,$DF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$5F,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FA,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$F5,$EE,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$EB,$DD,$BE,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$D7,$BB,$7D,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$AF,$77,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$5F,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FA,$F7,$EF,$DF,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$F5,$EE,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$EB,$DD,$BE,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$D7,$BB,$7D,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$AF,$77,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$5F,$EF,$F7,$FB,$FD,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$F8,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$E0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$C0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$80,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$01,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$07,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$1F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$3F,$FF,$FF,$FF,$FF,$FF
; Two bytes per nonblank terrain atlas glyph: first and last nonblank row indices.
TSPAN:
        FCB $0F,$0F,$0E,$0F,$0D,$0F,$0C,$0F,$0B,$0F,$0A,$0F,$09,$0F,$08,$0F,$07,$0E,$06,$0D,$05,$0C,$04,$0B,$03,$0A,$02,$09,$02,$08,$02,$07,$02,$06,$02,$05,$02,$04,$02,$04,$02,$05,$02,$06,$02,$07,$02,$08,$02,$09,$03,$0A,$04,$0B,$05,$0C,$06,$0D,$07,$0E,$08,$0E,$09,$0E,$0A,$0E,$0A,$0E,$09,$0E,$08,$0E,$06,$0C,$06,$0B,$06,$0A,$06,$0A,$06,$0B,$06,$0C,$08,$0F,$09,$0F,$0A,$0F,$0B,$0F,$0C,$0F,$0D,$0F,$0E,$0F,$0F,$0F,$0A,$0F,$0A,$0F,$0A,$0E,$0A,$0E,$0A,$0F,$0A,$0F,$01,$08,$00,$07,$00,$06,$00,$05,$00,$04,$00,$03,$00,$02,$00,$01,$00,$00,$00,$00,$00,$01,$00,$02,$00,$03,$00,$04,$00,$05,$00,$06,$00,$07,$01,$08,$04,$0A,$05,$0A,$06,$0A,$07,$0A,$08,$0A,$09,$0A,$0A,$0A,$09,$0A,$08,$0A,$07,$0A,$06,$0A,$05,$0A,$04,$0A
TVMAP:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
TRMAP:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
TNEED:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
TGRID0:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
TGRID1:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
TGRID2:
TSCREEN:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
TSCREENEND:
RADPHASE:
        FCB $21,$52,$8C,$01,$82,$7C,$01,$82,$7C,$02,$85,$78,$00,$04,$FB,$10,$29,$C6,$00,$00,$FF,$00,$00,$FF,$40,$A0,$1F,$00,$81,$7E,$02,$05,$F8,$10,$28,$C7,$04,$0A,$F1,$00,$08,$F7,$08,$94,$63,$00,$00,$FF,$42,$A5,$18,$02,$05,$F8,$02,$05,$F8,$04,$0A,$F1,$00,$08,$F7,$20,$52,$8D,$00,$00,$FF,$00,$01,$FE,$80,$41,$3E,$00,$02,$FD,$04,$0A,$F1,$20,$50,$8F,$08,$14,$E3,$00,$11,$EE,$10,$28,$C7,$00,$00,$FF,$84,$4A,$31,$04,$0A,$F1,$04,$0A,$F1,$08,$14,$E3,$00,$10,$EF,$40,$A4,$1B,$00,$00,$FF,$01,$02,$FC,$00,$82,$7D,$00,$04,$FB,$08,$14,$E3,$40,$A0,$1F,$10,$28,$C7,$00,$22,$DD,$20,$50,$8F,$00,$01,$FE,$08,$94,$63,$08,$14,$E3,$08,$14,$E3,$10,$28,$C7,$00,$21,$DE,$80,$48,$37,$00,$00,$FF,$02,$05,$F8,$00,$04,$FB,$00,$08,$F7,$10,$29,$C6,$80,$40,$3F,$20,$50,$8F,$00,$44,$BB,$40,$A0,$1F,$01,$02,$FC,$10,$28,$C7,$10,$28,$C7,$10,$28,$C7,$20,$50,$8F,$01,$42,$BC,$00,$90,$6F,$00,$00,$FF,$04,$0A,$F1,$00,$08,$F7,$00,$10,$EF,$21,$52,$8C,$00,$80,$7F,$40,$A0,$1F,$00,$89,$76,$80,$40,$3F,$02,$05,$F8,$20,$50,$8F,$20,$50,$8F,$20,$50,$8F,$40,$A0,$1F,$02,$85,$78,$00,$20,$DF,$00,$00,$FF,$08,$14,$E3,$00,$10,$EF,$00,$20,$DF,$42,$A5,$18,$00,$01,$FE,$80,$41,$3E,$01,$12,$EC,$00,$80,$7F,$04,$0A,$F1,$40,$A0,$1F,$40,$A0,$1F,$40,$A1,$1E,$80,$41,$3E,$04,$0A,$F1,$00,$40,$BF,$00,$00,$FF,$10,$28,$C7,$00,$20,$DF,$00,$41,$BE,$84,$4A,$31,$01,$02,$FC,$00,$82,$7D,$02,$25,$D8,$00,$00,$FF,$08,$14,$E3,$80,$41,$3E,$80,$41,$3E,$81,$42,$3C,$00,$82,$7D,$08,$14,$E3,$00,$80,$7F,$00,$00,$FF,$20,$50,$8F,$00,$40,$BF,$01,$82,$7C,$08,$94,$63,$02,$05,$F8,$00,$04,$FB,$04,$4A,$B1,$00,$00,$FF,$10,$29,$C6
RADBUF:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RADOLD:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RADOLDEND:
HUDLIFEART:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$30,$38,$7F,$7F,$00,$00,$80,$E0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$30,$38,$7F,$7F,$03,$03,$87,$E7,$00,$80,$F8,$FE,$00,$00,$00,$00,$00,$00,$00,$00,$30,$38,$7F,$7F,$03,$03,$87,$E7,$00,$80,$F8,$FE,$30,$38,$7F,$7F,$00,$00,$80,$E0
HUDFONT:
        FCB $F8,$98,$98,$98,$98,$98,$F8,$38,$78,$D8,$18,$18,$18,$18,$F8,$98,$18,$30,$40,$80,$F8,$F8,$18,$18,$78,$18,$18,$F8,$38,$58,$98,$F8,$18,$18,$18,$F8,$C0,$C0,$F8,$08,$08,$F8,$F8,$C0,$C0,$F8,$C8,$C8,$F8,$F8,$18,$18,$30,$60,$C0,$C0,$F8,$C8,$C8,$70,$C8,$C8,$F8,$F8,$C8,$C8,$F8,$08,$08,$F8
HUDBOMBART:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$B8,$7C,$B8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$B8,$7C,$B8,$00,$B8,$7C,$B8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$B8,$7C,$B8,$00,$B8,$7C,$B8,$00,$B8,$7C,$B8
HUDBUF:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
HUDBUFEND:
SHIPSHADOW:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
SHIPSHADOWEND:
BUFFER:
        FCB 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
BOOT:
        LDA #$01
        STA >TITLEFLAG
        JMP >START
TITLEFLAG:
        FCB $00
HISCORES:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
HISEND:
TITLE:
        LDY #TITLEPACK
        LDA #$21
        STA <COLCNT
TIGLYPH:
        LDD ,Y++
        STA <S0
        STB <S1
        CLRA
        STA <S2
        LDB #$10
        LDX #BUFFER
TISCAN:
        ASL <S1
        ROL <S0
        BCC TIOLD
        LDA ,Y+
        STA <S2
TIOLD:
        LDA <S2
        STA ,X+
        DECB
        BNE TISCAN
        STY <BXPTR
        LDX #$BFFF
        LDA <COLCNT
        STA ,X
        LDY #BUFFER
        JSR >RAWUPLOAD
        LDY <BXPTR
        INC <COLCNT
        LDA <COLCNT
        CMPA #$62
        BNE TIGLYPH
        LDA #$20
        STA ,X
        LDY #TITLEMAP
        LDA #$04
        STA <ROWCNT
TIROW:
        LDX ,Y++
        LDB ,Y+
TICELL:
        LDA ,Y+
        STA ,X+
        DECB
        BNE TICELL
        DEC <ROWCNT
        BNE TIROW
TIRELEASE:
        JSR >READKEYS
        LDA <KEYS
        BITA #$20
        BNE TIRELEASE
TIPRESS:
        JSR >READKEYS
        LDA <KEYS
        BITA #$20
        BEQ TIPRESS
        RTS
TITLEPACK:
        FCB $7B,$63,$01,$07,$0F,$1F,$3E,$3C,$3E,$3F,$3D,$3C,$7F,$7F,$E0,$F8,$FC,$FE,$3E,$1F,$0F,$1F,$3E,$FE,$FC,$F8,$E0,$00,$7F,$7F,$03,$0F,$1F,$3F,$3E,$7C,$7F,$7C,$3E,$3F,$1F,$0F,$03,$00,$7F,$7F,$C0,$F0,$F8,$FC,$7C,$3E,$FE,$00,$7C,$FC,$F8,$F0,$C0,$00,$7F,$7F,$07,$1F,$3F,$7F,$7C,$F8,$F0,$F8,$7C,$7F,$3F,$1F,$07,$00,$7B,$63,$80,$E0,$F0,$F8,$7D,$3D,$7D,$FC,$BC,$3C,$7F,$7F,$0F,$3F,$7F,$FF,$F9,$F0,$E0,$F0,$F9,$FF,$7F,$3F,$0F,$00,$3B,$D7,$C1,$E3,$F3,$FB,$79,$78,$F8,$FB,$F9,$78,$00,$6F,$EF,$F8,$FC,$C0,$E0,$F0,$F8,$FC,$3E,$1E,$FE,$FC,$F0,$00,$40,$37,$F0,$F9,$7F,$1F,$06,$00,$71,$DF,$F1,$F3,$F7,$F3,$F1,$F0,$E6,$E7,$83,$01,$00,$6F,$EF,$F0,$F8,$80,$C0,$E0,$F0,$F8,$7C,$3C,$FC,$F8,$E0,$00,$00,$04,$1F,$00,$04,$FF,$00,$07,$F8,$FE,$FF,$00,$04,$01,$00,$04,$E1,$82,$04,$3C,$00,$FF,$00,$04,$F1,$FE,$04,$F8,$7C,$7F,$3F,$1F,$07,$00,$FF,$DE,$04,$7C,$F8,$F0,$E0,$80,$00,$E1,$00,$07,$FC,$FE,$FF,$00,$04,$FC,$00,$04,$3F,$00,$07,$F0,$FC,$FE,$00,$04,$03,$00,$04,$C3,$00,$03,$C0,$E0,$80,$00,$1F,$A0,$10,$FF,$E0,$FF,$BB,$73,$FF,$7F,$1F,$0F,$07,$0F,$1F,$7F,$FF,$FE,$F8,$E8,$5C,$81,$C1,$E1,$F1,$E1,$C1,$81,$01,$A8,$50,$FF,$FC,$FF,$FC,$FF,$A8,$50,$FF,$00,$FF,$00,$FF,$A8,$50,$E1,$01,$81,$01,$F1,$A4,$20,$FF,$FC,$FF,$FC,$A4,$20,$FF,$00,$FF,$00,$A4,$20,$F1,$01,$C1,$01,$81,$80,$FF,$FD,$FC,$FE,$7F,$81,$C1,$E1,$F1,$F9,$FD,$FF,$7F,$3F,$1F,$0F,$07,$03,$01,$80,$00,$FC,$80,$00,$3F,$A0,$10,$FF,$C0,$FF,$9B,$67,$FF,$3F,$1F,$0F,$1F,$3F,$FF,$FE,$FC,$F0,$E8,$58,$03,$83,$C3,$E3,$C3,$83,$03,$A8,$50,$FF,$F8,$FF,$F8,$FF,$A0,$10,$C3,$03,$E3,$C4,$60,$FF,$FC,$FF,$FD,$FC,$EC,$DF,$FF,$1F,$0F,$1F,$FF,$FE,$FF,$7F,$3F,$1F,$0F,$07,$86,$BF,$F0,$E0,$C0,$00,$80,$C0,$E0,$F0,$F8,$FC,$0D,$90,$F9,$C9,$F9,$C1,$00,$0D,$D0,$F3,$93,$F3,$A3,$93,$00,$0D,$B0,$E7,$06,$C7,$00,$E7,$00,$0D,$B0,$CF,$0C,$CF,$C1,$CF,$00,$0D,$10,$80,$00,$80,$00,$0D,$90,$7C,$60,$78,$60,$00,$0D,$D0,$CF,$CC,$CF,$CD,$CC,$00,$0D,$F0,$9F,$98,$9E,$18,$98,$9F,$00,$0C,$10,$FC,$30,$00,$0C,$30,$F8,$C8,$F8,$00,$0D,$B0,$07,$06,$07,$00,$07,$00,$0D,$10,$CF,$03,$C3,$00,$0D,$90,$CF,$09,$0F,$09,$00,$0D,$D0,$9F,$99,$9F,$9A,$99,$00,$0C,$10,$3F,$0C,$00
TITLEMAP:
        FCB $BE,$AA,$0C,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$BE,$C3,$1A,$2D,$2E,$2F,$30,$2E,$2E,$31,$32,$2E,$33,$2E,$34,$35,$36,$30,$37,$38,$2E,$39,$3A,$2E,$2E,$3B,$2E,$2E,$3C,$BE,$E3,$1A,$3D,$3E,$3F,$40,$41,$42,$43,$44,$45,$46,$41,$42,$43,$47,$48,$49,$4A,$4B,$4C,$4D,$4E,$42,$4F,$50,$51,$52,$BF,$68,$10,$53,$54,$55,$56,$57,$58,$59,$5A,$20,$5B,$5C,$5D,$5E,$5F,$60,$61
HIGHSCORE:
        LDX #HISCORES
HSCAND:
        STX <BXPTR
        LDY #SCOREDIGITS
        LDB #$06
HSCMP:
        LDA ,Y+
        CMPA ,X+
        BHI HSINSERT
        BLO HSNEXT
        DECB
        BNE HSCMP
HSNEXT:
        LDX <BXPTR
        LEAX 6,X
        CMPX #HISEND
        BNE HSCAND
        BRA HSDRAW
HSINSERT:
        LDX #HISEND
        LEAX -6,X
        LDY #HISEND
HSSHIFT:
        CMPX <BXPTR
        BEQ HSCOPY
        LDA ,-X
        STA ,-Y
        BRA HSSHIFT
HSCOPY:
        LDY #SCOREDIGITS
        LDB #$06
HSCP:
        LDA ,Y+
        STA ,X+
        DECB
        BNE HSCP
HSDRAW:
        LDX #$BFFF
        LDA #$46
        STA ,X
        LDY #HSAPOS
        JSR >RAWUPLOAD
        LDA #$20
        STA ,X
        LDX #$BE6C
        LDY #OVERMSG
        JSR >WSROW
        LDX #$BEA8
        LDY #HSHEAD
        JSR >WSROW
        LDU #HISCORES
        LDX #$BEEA
        LDA #$01
        STA <HUDCOUNT
HSROW:
        LDA <HUDCOUNT
        JSR >WSDIGIT
        LEAX 4,X
        LDB #$06
HSDIG:
        LDA ,U+
        JSR >WSDIGIT
        DECB
        BNE HSDIG
        LEAX 21,X
        INC <HUDCOUNT
        LDA <HUDCOUNT
        CMPA #$06
        BNE HSROW
        LDX #$BFC7
        LDY #HSPROMPT
        JMP >WSROW
HSAPOS:
        FCB $00,$00,$00,$00,$18,$18,$10,$00,$00,$00,$00,$00,$00,$00,$00,$00
HSHEAD:
        FCB $3E,$39,$2E,$2B,$43,$46,$3D,$20,$31,$3C,$2F,$2B,$3E,$2F,$3D,$3E,$FF
HSPROMPT:
        FCB $3A,$3C,$2F,$3D,$3D,$20,$30,$33,$3C,$2F,$20,$3E,$39,$20,$3D,$3E,$2B,$3C,$3E,$FF
TGRIDDELTA EQU $BFC0-TGRID0
LASOLDLO EQU LASOLD+1
LAS2OLDLO EQU LAS2OLD+1
SCORETENS EQU SCOREDIGITS+4
SCORE10K EQU SCOREDIGITS+1
EBUF0 EQU BUFFER
EBUF1 EQU BUFFER+1
EBUF64 EQU BUFFER+64
EBUF65 EQU BUFFER+65
EBUFEND EQU BUFFER+128
        END BOOT
