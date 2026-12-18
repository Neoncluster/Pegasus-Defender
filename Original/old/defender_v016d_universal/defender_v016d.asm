; Defender graphics test V0.16d; direct Pegasus hardware, based on supplied SI source.
        ORG $5000
        SETDP $50
        JMP >START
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
H1LOST:
        FCB $00
H2LOST:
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
H1X:
        FCB $00,$70
H2X:
        FCB $04,$B0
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
H3X:
        FCB $02,$30
H4X:
        FCB $06,$E0
H3LOST:
        FCB $00
H4LOST:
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
H5X:
        FCB $00,$00
H5LOST:
        FCB $00
H6X:
        FCB $00,$00
H6LOST:
        FCB $00
H7X:
        FCB $00,$00
H7LOST:
        FCB $00
H8X:
        FCB $00,$00
H8LOST:
        FCB $00
H9X:
        FCB $00,$00
H9LOST:
        FCB $00
H10X:
        FCB $00,$00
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
        JSR >MULTIINIT
        JSR >GAMEINIT
        JSR >BUILDHMAP
MAIN:
        JSR >BXERASE
        CLR <OVMISS
        JSR >READKEYS
        JSR >PLAYERSTEP
        JSR >ALLFSTEP
        JSR >BUILDHMAP
        JSR >PLAYERPICKUP
        JSR >LASERASE
        JSR >ALLSTEP
        JSR >DAMAGE
        JSR >SHOTSTEP
        JSR >PLAYERDRAW
        JSR >PLAYERBURST
        JSR >HUMANS
        JSR >ALLDRAW
        JSR >SHOTDRAW
        JSR >ALLBURST
        JSR >RADARTICK
        JSR >WAVECHECK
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
        CMPA #$F0
        BEQ CAMSTEP
        DEC <VEL
        BRA CAMSTEP
ACCR:
        LDA <VEL
        CMPA #$10
        BEQ CAMSTEP
        INC <VEL
        BRA CAMSTEP
DRAG:
        LDA <PHASE
        BITA #$03
        BNE CAMSTEP
        LDA <VEL
        BEQ CAMSTEP
        BMI DRAGNEG
        DEC <VEL
        BRA CAMSTEP
DRAGNEG:
        INC <VEL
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
        CMPA #$60
        BNE TINIT0
        LDA #$20
        STA ,Y
        RTS
TUPLOAD:
        LDA #$FF
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$FE
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$FD
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$FC
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$FB
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$FA
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F9
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F8
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F7
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F6
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F5
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F4
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F3
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F2
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F1
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$F0
        STA $E600
        LDA ,X+
        STA $2400,Y
        LDA #$FF
        STA $E600
        RTS
TERRDRAW:
        LDD <CAM
        CMPD <RCAM
        BEQ TCOPY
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
        CMPX #TSCREENEND
        BNE TCOPYLOOP
        RTS
TERRPLAN:
        CLR <TMISS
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
        LDY #TPTR0
        LDA <TSHIFT
        ASLA
        LDY A,Y
        CLRA
        LDB <TBLOCK
        LEAY D,Y
TDLOOP0:
        LDA ,Y+
        STA ,X
        LDA A,U
        STA 64,X
        BNE THIT0
        INC <TMISS
THIT0:
        LEAX 1,X
        CMPX #TGRID1
        BNE TDLOOP0
        LDX #TGRID1
        LDY #TPTR1
        LDA <TSHIFT
        ASLA
        LDY A,Y
        CLRA
        LDB <TBLOCK
        LEAY D,Y
TDLOOP1:
        LDA ,Y+
        STA ,X
        LDA A,U
        STA 64,X
        BNE THIT1
        INC <TMISS
THIT1:
        LEAX 1,X
        CMPX #TGRID2
        BNE TDLOOP1
        TST <TMISS
        BNE TMISSPLAN
        RTS
TMISSPLAN:
        LDX #TNEED
        LDD #$0000
TNCLR:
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
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        STD ,X++
        LDX #TGRID0
        LDY #TNEED
        LDB #$01
TNMARK:
        LDA ,X+
        STB A,Y
        CMPX #TGRID2
        BNE TNMARK
        LDX #$BFC0
        LDY #TRMAP
        LDB #$01
TPIN:
        LDA ,X+
        CMPA #$21
        BLO TPNEXT
        CMPA #$60
        BHS TPNEXT
        LDA A,Y
        PSHS X
        LDX #TNEED
        STB A,X
        PULS X
TPNEXT:
        CMPX #$C000
        BNE TPIN
        LDX #TGRID0
        STX <RTDEST
TRESOLVE:
        LDX <RTDEST
        LDA ,X
        STA <TVIRT
        LDX #TVMAP
        LDA A,X
        BNE TFOUND
        JSR >TALLOC
TFOUND:
        LDX <RTDEST
        STA 64,X
        LEAX 1,X
        STX <RTDEST
        CMPX #TGRID2
        BNE TRESOLVE
        RTS
TALLOC:
TASLOT:
        LDA <TEVICT
        ADDA #$01
        CMPA #$60
        BLO TAWRAP
        LDA #$21
TAWRAP:
        STA <TEVICT
        LDX #TRMAP
        LDA A,X
        LDX #TNEED
        LDB A,X
        BNE TASLOT
        LDX #TVMAP
        CLRB
        STB A,X
        LDA <TVIRT
        LDB <TEVICT
        STB A,X
        LDX #TRMAP
        STA B,X
        SUBA #$21
        LDB #$10
        MUL
        LDX #TERRGLYPHS
        LEAX D,X
        LDY <RTDEST
        LEAY TGRIDDELTA,Y
        LDA ,Y
        PSHS A
        LDA <TEVICT
        STA ,Y
        JSR >TUPLOAD
        PULS A
        STA ,Y
        LDA <TEVICT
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
        LDX #TVMAP
        CLRB
RCINIT:
        TFR B,A
        ANDA #$7F
        CMPA #$20
        BLO RCZERO
        CMPA #$60
        BLO RCPUT
RCZERO:
        CLRA
RCPUT:
        STA ,X+
        STA 127,X
        INCB
        BNE RCINIT
        LDD #$FFFF
        STD <RCAM
        LDA #$20
        STA <TEVICT
        LDX #RADOLD
        LDA #$FF
        CLRB
ROINIT:
        STA ,X+
        DECB
        BNE ROINIT
        RTS
RADARTICK:
        LDA <PHASE
        BITA #$03
        BEQ RADAR
        RTS
RADAR:
        LDX #RADBASE
        LDY #RADBUF
RBASELOOP:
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
        CMPX #RADBUF
        BNE RBASELOOP
        LDA #$00
        STA <RRY
        LDD <CAM
        ADDD #$0000
        ANDA #$07
        JSR >RPOINT
        LDA #$01
        STA <RRY
        LDD <CAM
        ADDD #$0000
        ANDA #$07
        JSR >RPOINT
        LDA #$02
        STA <RRY
        LDD <CAM
        ADDD #$0000
        ANDA #$07
        JSR >RPOINT
        LDA #$0F
        STA <RRY
        LDD <CAM
        ADDD #$0000
        ANDA #$07
        JSR >RPOINT
        LDA #$00
        STA <RRY
        LDD <CAM
        ADDD #$00FF
        ANDA #$07
        JSR >RPOINT
        LDA #$01
        STA <RRY
        LDD <CAM
        ADDD #$00FF
        ANDA #$07
        JSR >RPOINT
        LDA #$02
        STA <RRY
        LDD <CAM
        ADDD #$00FF
        ANDA #$07
        JSR >RPOINT
        LDA #$0F
        STA <RRY
        LDD <CAM
        ADDD #$00FF
        ANDA #$07
        JSR >RPOINT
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
        DEC <RRY
        CLRA
        LDB <XP
        ADDD <CAM
        ADDD #$0006
        ANDA #$07
        JSR >RPOINT
        INC <RRY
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
        LDA <HIDX
        JSR >HGETX
        JSR >RPOINT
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
        LDX <RROLD
        LEAX 16,X
        STX <RRNEXT
        LEAX -16,X
        LDY <RRBUF
        CLR <RRDIRTY
RTCMP:
        LDD ,Y++
        CMPD ,X
        BEQ RTSAME
        INC <RRDIRTY
RTSAME:
        STD ,X++
        CMPX <RRNEXT
        BNE RTCMP
        STX <RROLD
        LDX <RRCELL
        LDA <RRCODE
        STA ,X
        TST <RRDIRTY
        BEQ RTSKIP
        LDY <RRBUF
        JSR >RAWUPLOAD
RTSKIP:
        LDX <RRBUF
        LEAX 16,X
        STX <RRBUF
        LDX <RRCELL
        LEAX 1,X
        STX <RRCELL
        INC <RRCODE
        LDA <RRCODE
        CMPA #$70
        BNE RTILE
        RTS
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
        LSRA
        LSRA
        LSRA
        LSRA
        LDB #$20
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
        RTS
UPLOADONE:
        PSHS X,Y
        LDA ,X
        CMPA #$0D
        BLO NOMERGE
        CMPA #$20
        BEQ NOMERGE
        CLRB
MERGE:
        TFR B,A
        COMA
        STA $E600
        LDA $2400,X
        COMA
        ORA ,Y
        STA ,Y
        LEAY 4,Y
        INCB
        CMPB #$10
        BNE MERGE
NOMERGE:
        PULS X,Y
        LDA <COLCNT
        STA ,X
        CLRB
UPROW:
        LDB <COLCNT
        DECB
        LDA #$10
        MUL
        LDU #SHIPSHADOW
        LEAU D,U
        LDA 0,Y
        CMPA 0,U
        BEQ UPC0
        STA 0,U
        COMA
        LDB #$FF
        STB $E600
        STA $2400,X
UPC0:
        LDA 4,Y
        CMPA 1,U
        BEQ UPC1
        STA 1,U
        COMA
        LDB #$FE
        STB $E600
        STA $2400,X
UPC1:
        LDA 8,Y
        CMPA 2,U
        BEQ UPC2
        STA 2,U
        COMA
        LDB #$FD
        STB $E600
        STA $2400,X
UPC2:
        LDA 12,Y
        CMPA 3,U
        BEQ UPC3
        STA 3,U
        COMA
        LDB #$FC
        STB $E600
        STA $2400,X
UPC3:
        LDA 16,Y
        CMPA 4,U
        BEQ UPC4
        STA 4,U
        COMA
        LDB #$FB
        STB $E600
        STA $2400,X
UPC4:
        LDA 20,Y
        CMPA 5,U
        BEQ UPC5
        STA 5,U
        COMA
        LDB #$FA
        STB $E600
        STA $2400,X
UPC5:
        LDA 24,Y
        CMPA 6,U
        BEQ UPC6
        STA 6,U
        COMA
        LDB #$F9
        STB $E600
        STA $2400,X
UPC6:
        LDA 28,Y
        CMPA 7,U
        BEQ UPC7
        STA 7,U
        COMA
        LDB #$F8
        STB $E600
        STA $2400,X
UPC7:
        LDA 32,Y
        CMPA 8,U
        BEQ UPC8
        STA 8,U
        COMA
        LDB #$F7
        STB $E600
        STA $2400,X
UPC8:
        LDA 36,Y
        CMPA 9,U
        BEQ UPC9
        STA 9,U
        COMA
        LDB #$F6
        STB $E600
        STA $2400,X
UPC9:
        LDA 40,Y
        CMPA 10,U
        BEQ UPC10
        STA 10,U
        COMA
        LDB #$F5
        STB $E600
        STA $2400,X
UPC10:
        LDA 44,Y
        CMPA 11,U
        BEQ UPC11
        STA 11,U
        COMA
        LDB #$F4
        STB $E600
        STA $2400,X
UPC11:
        LDA 48,Y
        CMPA 12,U
        BEQ UPC12
        STA 12,U
        COMA
        LDB #$F3
        STB $E600
        STA $2400,X
UPC12:
        LDA 52,Y
        CMPA 13,U
        BEQ UPC13
        STA 13,U
        COMA
        LDB #$F2
        STB $E600
        STA $2400,X
UPC13:
        LDA 56,Y
        CMPA 14,U
        BEQ UPC14
        STA 14,U
        COMA
        LDB #$F1
        STB $E600
        STA $2400,X
UPC14:
        LDA 60,Y
        CMPA 15,U
        BEQ UPC15
        STA 15,U
        COMA
        LDB #$F0
        STB $E600
        STA $2400,X
UPC15:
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
        CMPA #$0D
        BNE SHINITLOOP
        LDA #$20
        STA ,X
        RTS
CLEARBUF128:
        LDX #BUFFER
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
        BRA CLEARBUFHALF
CLEARBUF64:
        LDX #BUFFER
        LDD #$0000
CLEARBUFHALF:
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
        RTS
FILL8:
        JSR >FILL4
        CMPX #$BFE0
        BHS F8DONE
        STA 32,X
        STA 33,X
        STA 34,X
        STA 35,X
F8DONE:
        RTS
FILL4:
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
        CMPA #$1C
        BHS LASREPEAT
        ADDA #$04
        CMPA #$1C
        BLS LASBOUND
        LDA #$1C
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
        SUBA #$04
LSET:
        STA <LASCOL
        LDA <YP
        ADDA #$04
        STA <LASY
        LDA #$01
        STA <LASACTIVE
LASDRAW:
        JSR >ALLHIT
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
        LDA #$FF
        JSR >FILL4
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
        LDA #$FF
        STA $E600
        RTS
PICKUP:
        TST <CARRY
        BEQ PNOCARRY
        JMP >RETURNH
PNOCARRY:
        JSR >ALLCATCH
        TST <CARRY
        BEQ PGROUND
        RTS
PGROUND:
        JSR >SAFECHK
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
        LDD <HX
        SUBD <CAM
        JSR >VISIBLE
        BNE HUMONSCREEN
        RTS
HUMONSCREEN:
        STB <HSX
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
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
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
        JSR >HLOSTPTR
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
HMAPLOOP:
        LDY #HMAP
        LDA 5,X
        STB A,Y
        LDA 11,X
        STB A,Y
        LDY #TMAP
        LDA 4,X
        STB A,Y
        LEAX 16,X
        CMPX #ECONTEXTEND
        BNE HMAPLOOP
        RTS
HXPTR:
        DECA
        ASLA
        LDX #HXPTRTABLE
        LDX A,X
        RTS
HXPTRTABLE:
        FDB H1X
        FDB H2X
        FDB H3X
        FDB H4X
        FDB H5X
        FDB H6X
        FDB H7X
        FDB H8X
        FDB H9X
        FDB H10X
HLOSTPTR:
        DECA
        ASLA
        LDX #HLOSTPTRTABLE
        LDX A,X
        RTS
HLOSTPTRTABLE:
        FDB H1LOST
        FDB H2LOST
        FDB H3LOST
        FDB H4LOST
        FDB H5LOST
        FDB H6LOST
        FDB H7LOST
        FDB H8LOST
        FDB H9LOST
        FDB H10LOST
HGETX:
        JSR >HXPTR
        LDD ,X
        RTS
HLOSE:
        JSR >HLOSTPTR
        LDA #$01
        STA ,X
        RTS
ESTEP:
        TST <EWAIT
        BEQ EFLY
        RTS
EFLY:
        TST <EMUT
        BEQ ELANDER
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
        CMPA #$0B
        BLO ETSTART
        SUBA #$0A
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
        FCB $00,$01,$FF,$FE,$00,$02,$FF,$FF,$00,$01,$FF,$FF,$00,$02,$00,$01,$FF,$FE,$00,$01,$FF,$FF,$00,$02,$FF,$FE,$00,$01,$FF,$FF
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
        JSR >CLEARBUF128
        LDY #BUFFER
        LDB <EY
        ANDB #$0F
        ASLB
        ASLB
        LEAY B,Y
        LDB <ESX
        ANDB #$07
        LDX #EART
        TST <EMUT
        BEQ EARTSEL
        LDX #MART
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
        LSRA
        LSRA
        LSRA
        LSRA
        LDB #$20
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
        LDA <LASCOL
        LDB #$08
        MUL
        ADDD <CAM
        STD <HPOS
        LDD <EX
        SUBD <HPOS
        ADDD #$0008
        ANDA #$07
        CMPD #$0028
        BHS EHEND
        JSR >BXSTART
        JSR >FSTART
        CLR <EABDUCT
        LDA #$FF
        STA <EWAIT
        CLR <ETARGET
        CLR <LASACTIVE
EHEND:
        RTS
EARTDRAW:
        LDA #$0E
        MUL
        LEAX D,X
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
        LDD ,X++
        STD ,Y
        LEAY 4,Y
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
        BRA FLCLR
FDEAD:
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
        STA <CARRY
        CLR <FALLID
        LDA #$01
        STA <ARMED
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
        JSR >CLEARBUF128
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
BXERASE:
        TST <BXCOUNT
        BEQ BXEREND
        LDY #BXRECORD
BXERLOOP:
        LDX ,Y
        LDA 2,Y
        STA ,X
        LEAY 3,Y
        DEC <BXCOUNT
        BNE BXERLOOP
BXEREND:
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
        LDA ,X+
        TFR A,B
        SEX
        ADDD <BXWORLD
        SUBD <CAM
        ANDA #$07
        STB <BXX
        PSHS A
        LDA ,X+
        STX <BXPTR
        PULS B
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
        JSR >BXPIX
BXNEXT:
        DEC <BXLEFT
        BNE BXLOOP
        LDA #$FF
        STA $E600
        RTS
BXPIX:
        LDA <BXX
        ANDA #$07
        LDX #BXBIT
        LDA A,X
        STA <BXMASK
        LDA <BYY
        ANDA #$F0
        LDB #$02
        MUL
        ADDD #$BE00
        TFR D,X
        LDB <BXX
        LSRB
        LSRB
        LSRB
        ABX
        STX <BXCELL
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
        COMA
        ORA <BXMASK
        COMA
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
        LDB #$FF
        STB $E600
        STA $2400,X
        LDB #$FE
        STB $E600
        STA $2400,X
        LDB #$FD
        STB $E600
        STA $2400,X
        LDB #$FC
        STB $E600
        STA $2400,X
        LDB #$FB
        STB $E600
        STA $2400,X
        LDB #$FA
        STB $E600
        STA $2400,X
        LDB #$F9
        STB $E600
        STA $2400,X
        LDB #$F8
        STB $E600
        STA $2400,X
        LDB #$F7
        STB $E600
        STA $2400,X
        LDB #$F6
        STB $E600
        STA $2400,X
        LDB #$F5
        STB $E600
        STA $2400,X
        LDB #$F4
        STB $E600
        STA $2400,X
        LDB #$F3
        STB $E600
        STA $2400,X
        LDB #$F2
        STB $E600
        STA $2400,X
        LDB #$F1
        STB $E600
        STA $2400,X
        LDB #$F0
        STB $E600
        STA $2400,X
        RTS
BXNONBLANK:
        LDY #BXRAW
        LDB #$FF
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$FE
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$FD
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$FC
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$FB
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$FA
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F9
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F8
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F7
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F6
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F5
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F4
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F3
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F2
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F1
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDB #$F0
        STB $E600
        LDA $2400,X
        STA ,Y+
        LDA <BXCODE
        STA ,X
        LDY #BXRAW
        LDB #$FF
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$FE
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$FD
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$FC
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$FB
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$FA
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F9
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F8
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F7
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F6
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F5
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F4
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F3
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F2
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F1
        STB $E600
        LDA ,Y+
        STA $2400,X
        LDB #$F0
        STB $E600
        LDA ,Y+
        STA $2400,X
        RTS
BXBIT:
        FCB $80,$40,$20,$10,$08,$04,$02,$01
BXCODES:
        FCB $0D,$0E,$0F,$10,$11,$12,$13,$14,$15,$16,$17,$18,$19,$1A,$1B,$1C,$1D,$1E,$1F,$70,$71,$72,$73,$74,$75,$76,$77,$78,$79,$7A,$7B,$7C,$7D,$7E,$7F
BXRAW:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
BXRECORD:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
EINITIAL:
        FCB $00,$28,$30,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$74,$48,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$F4,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06,$A4,$78,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$04,$3C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$BC,$50,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$84,$64,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$3C,$40,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$05,$C8,$4E,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$07,$58,$5A,$60,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$B4,$69,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$01,$A4,$7D,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$03,$34,$40,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$38,$6E,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$06,$54,$5E,$C0,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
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
ECONTEXTEND:
ENEMYINIT:
        LDX #EINITIAL
        LDY #ECONTEXT0
        LDB #$F0
MILOOP:
        LDA ,X+
        STA ,Y+
        DECB
        BNE MILOOP
        RTS
MULTIINIT:
        JSR >ENEMYINIT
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
        LDA #$00
        STA <EINDEX
        LDX #ECONTEXT0
        JSR >ALLFSTEPLOOP
        LDA #$01
        STA <EINDEX
        LDX #ECONTEXT1
        JSR >ALLFSTEPLOOP
        LDA #$02
        STA <EINDEX
        LDX #ECONTEXT2
        JSR >ALLFSTEPLOOP
        LDA #$03
        STA <EINDEX
        LDX #ECONTEXT3
        JSR >ALLFSTEPLOOP
        LDA #$04
        STA <EINDEX
        LDX #ECONTEXT4
        JSR >ALLFSTEPLOOP
        LDA #$05
        STA <EINDEX
        LDX #ECONTEXT5
        JSR >ALLFSTEPLOOP
        LDA #$06
        STA <EINDEX
        LDX #ECONTEXT6
        JSR >ALLFSTEPLOOP
        LDA #$07
        STA <EINDEX
        LDX #ECONTEXT7
        JSR >ALLFSTEPLOOP
        LDA #$08
        STA <EINDEX
        LDX #ECONTEXT8
        JSR >ALLFSTEPLOOP
        LDA #$09
        STA <EINDEX
        LDX #ECONTEXT9
        JSR >ALLFSTEPLOOP
        LDA #$0A
        STA <EINDEX
        LDX #ECONTEXT10
        JSR >ALLFSTEPLOOP
        LDA #$0B
        STA <EINDEX
        LDX #ECONTEXT11
        JSR >ALLFSTEPLOOP
        LDA #$0C
        STA <EINDEX
        LDX #ECONTEXT12
        JSR >ALLFSTEPLOOP
        LDA #$0D
        STA <EINDEX
        LDX #ECONTEXT13
        JSR >ALLFSTEPLOOP
        LDA #$0E
        STA <EINDEX
        LDX #ECONTEXT14
        JSR >ALLFSTEPLOOP
        LDA #$0F
        STA <EINDEX
        RTS
ALLFSTEPLOOP:
        LDA 11,X
        BEQ ALLFSTEPSKIP
        JSR >ALLFSTEPLOADCTX
        JSR >FSTEP
        JSR >ALLFSTEPSAVECTX
ALLFSTEPSKIP:
        RTS
ALLCATCH:
        LDA #$00
        STA <EINDEX
        LDX #ECONTEXT0
        JSR >ALLCATCHLOOP
        LDA #$01
        STA <EINDEX
        LDX #ECONTEXT1
        JSR >ALLCATCHLOOP
        LDA #$02
        STA <EINDEX
        LDX #ECONTEXT2
        JSR >ALLCATCHLOOP
        LDA #$03
        STA <EINDEX
        LDX #ECONTEXT3
        JSR >ALLCATCHLOOP
        LDA #$04
        STA <EINDEX
        LDX #ECONTEXT4
        JSR >ALLCATCHLOOP
        LDA #$05
        STA <EINDEX
        LDX #ECONTEXT5
        JSR >ALLCATCHLOOP
        LDA #$06
        STA <EINDEX
        LDX #ECONTEXT6
        JSR >ALLCATCHLOOP
        LDA #$07
        STA <EINDEX
        LDX #ECONTEXT7
        JSR >ALLCATCHLOOP
        LDA #$08
        STA <EINDEX
        LDX #ECONTEXT8
        JSR >ALLCATCHLOOP
        LDA #$09
        STA <EINDEX
        LDX #ECONTEXT9
        JSR >ALLCATCHLOOP
        LDA #$0A
        STA <EINDEX
        LDX #ECONTEXT10
        JSR >ALLCATCHLOOP
        LDA #$0B
        STA <EINDEX
        LDX #ECONTEXT11
        JSR >ALLCATCHLOOP
        LDA #$0C
        STA <EINDEX
        LDX #ECONTEXT12
        JSR >ALLCATCHLOOP
        LDA #$0D
        STA <EINDEX
        LDX #ECONTEXT13
        JSR >ALLCATCHLOOP
        LDA #$0E
        STA <EINDEX
        LDX #ECONTEXT14
        JSR >ALLCATCHLOOP
        LDA #$0F
        STA <EINDEX
        RTS
ALLCATCHLOOP:
        LDA 11,X
        BEQ ALLCATCHSKIP
        JSR >ALLCATCHLOADCTX
        JSR >CATCHONE
        JSR >ALLCATCHSAVECTX
ALLCATCHSKIP:
        RTS
ALLSTEP:
        LDA #$00
        STA <EINDEX
        LDX #ECONTEXT0
        JSR >ALLSTEPLOOP
        LDA #$01
        STA <EINDEX
        LDX #ECONTEXT1
        JSR >ALLSTEPLOOP
        LDA #$02
        STA <EINDEX
        LDX #ECONTEXT2
        JSR >ALLSTEPLOOP
        LDA #$03
        STA <EINDEX
        LDX #ECONTEXT3
        JSR >ALLSTEPLOOP
        LDA #$04
        STA <EINDEX
        LDX #ECONTEXT4
        JSR >ALLSTEPLOOP
        LDA #$05
        STA <EINDEX
        LDX #ECONTEXT5
        JSR >ALLSTEPLOOP
        LDA #$06
        STA <EINDEX
        LDX #ECONTEXT6
        JSR >ALLSTEPLOOP
        LDA #$07
        STA <EINDEX
        LDX #ECONTEXT7
        JSR >ALLSTEPLOOP
        LDA #$08
        STA <EINDEX
        LDX #ECONTEXT8
        JSR >ALLSTEPLOOP
        LDA #$09
        STA <EINDEX
        LDX #ECONTEXT9
        JSR >ALLSTEPLOOP
        LDA #$0A
        STA <EINDEX
        LDX #ECONTEXT10
        JSR >ALLSTEPLOOP
        LDA #$0B
        STA <EINDEX
        LDX #ECONTEXT11
        JSR >ALLSTEPLOOP
        LDA #$0C
        STA <EINDEX
        LDX #ECONTEXT12
        JSR >ALLSTEPLOOP
        LDA #$0D
        STA <EINDEX
        LDX #ECONTEXT13
        JSR >ALLSTEPLOOP
        LDA #$0E
        STA <EINDEX
        LDX #ECONTEXT14
        JSR >ALLSTEPLOOP
        LDA #$0F
        STA <EINDEX
        RTS
ALLSTEPLOOP:
        LDA 3,X
        BEQ ALLSTEPLIVE
        CMPA #$FF
        BEQ ALLSTEPDEAD
        DECA
        STA 3,X
        BRA ALLSTEPSKIP
ALLSTEPDEAD:
        LDA 7,X
        BEQ ALLSTEPSKIP
ALLSTEPLIVE:
        JSR >ALLSTEPLOADCTX
        JSR >BXADV
        JSR >ESTEP
        JSR >ALLSTEPSAVECTX
ALLSTEPSKIP:
        RTS
ALLHIT:
        TST <LASACTIVE
        BNE ALLHITGO
        RTS
ALLHITGO:
        LDA #$00
        STA <EINDEX
        LDX #ECONTEXT0
        JSR >ALLHITLOOP
        LDA #$01
        STA <EINDEX
        LDX #ECONTEXT1
        JSR >ALLHITLOOP
        LDA #$02
        STA <EINDEX
        LDX #ECONTEXT2
        JSR >ALLHITLOOP
        LDA #$03
        STA <EINDEX
        LDX #ECONTEXT3
        JSR >ALLHITLOOP
        LDA #$04
        STA <EINDEX
        LDX #ECONTEXT4
        JSR >ALLHITLOOP
        LDA #$05
        STA <EINDEX
        LDX #ECONTEXT5
        JSR >ALLHITLOOP
        LDA #$06
        STA <EINDEX
        LDX #ECONTEXT6
        JSR >ALLHITLOOP
        LDA #$07
        STA <EINDEX
        LDX #ECONTEXT7
        JSR >ALLHITLOOP
        LDA #$08
        STA <EINDEX
        LDX #ECONTEXT8
        JSR >ALLHITLOOP
        LDA #$09
        STA <EINDEX
        LDX #ECONTEXT9
        JSR >ALLHITLOOP
        LDA #$0A
        STA <EINDEX
        LDX #ECONTEXT10
        JSR >ALLHITLOOP
        LDA #$0B
        STA <EINDEX
        LDX #ECONTEXT11
        JSR >ALLHITLOOP
        LDA #$0C
        STA <EINDEX
        LDX #ECONTEXT12
        JSR >ALLHITLOOP
        LDA #$0D
        STA <EINDEX
        LDX #ECONTEXT13
        JSR >ALLHITLOOP
        LDA #$0E
        STA <EINDEX
        LDX #ECONTEXT14
        JSR >ALLHITLOOP
        LDA #$0F
        STA <EINDEX
        RTS
ALLHITLOOP:
        LDA 3,X
        BEQ ALLHITLIVE
        BRA ALLHITSKIP
ALLHITLIVE:
        TST <LASACTIVE
        BEQ ALLHITSKIP
        LDA <LASY
        SUBA 2,X
        CMPA #$07
        BHS ALLHITSKIP
        JSR >ALLHITLOADCTX
        JSR >HITONE
        JSR >ALLHITSAVECTX
ALLHITSKIP:
        RTS
ALLDRAW:
        LDA #$00
        STA <EINDEX
        LDX #ECONTEXT0
        JSR >ALLDRAWLOOP
        LDA #$01
        STA <EINDEX
        LDX #ECONTEXT1
        JSR >ALLDRAWLOOP
        LDA #$02
        STA <EINDEX
        LDX #ECONTEXT2
        JSR >ALLDRAWLOOP
        LDA #$03
        STA <EINDEX
        LDX #ECONTEXT3
        JSR >ALLDRAWLOOP
        LDA #$04
        STA <EINDEX
        LDX #ECONTEXT4
        JSR >ALLDRAWLOOP
        LDA #$05
        STA <EINDEX
        LDX #ECONTEXT5
        JSR >ALLDRAWLOOP
        LDA #$06
        STA <EINDEX
        LDX #ECONTEXT6
        JSR >ALLDRAWLOOP
        LDA #$07
        STA <EINDEX
        LDX #ECONTEXT7
        JSR >ALLDRAWLOOP
        LDA #$08
        STA <EINDEX
        LDX #ECONTEXT8
        JSR >ALLDRAWLOOP
        LDA #$09
        STA <EINDEX
        LDX #ECONTEXT9
        JSR >ALLDRAWLOOP
        LDA #$0A
        STA <EINDEX
        LDX #ECONTEXT10
        JSR >ALLDRAWLOOP
        LDA #$0B
        STA <EINDEX
        LDX #ECONTEXT11
        JSR >ALLDRAWLOOP
        LDA #$0C
        STA <EINDEX
        LDX #ECONTEXT12
        JSR >ALLDRAWLOOP
        LDA #$0D
        STA <EINDEX
        LDX #ECONTEXT13
        JSR >ALLDRAWLOOP
        LDA #$0E
        STA <EINDEX
        LDX #ECONTEXT14
        JSR >ALLDRAWLOOP
        LDA #$0F
        STA <EINDEX
        RTS
ALLDRAWLOOP:
        LDA 3,X
        BEQ ALLDRAWLIVE
        LDA 11,X
        BEQ ALLDRAWSKIP
ALLDRAWLIVE:
        LDA 11,X
        BNE ALLDRAWLOAD
        LDD ,X
        SUBD <CAM
        JSR >VISIBLE
        BEQ ALLDRAWSKIP
ALLDRAWLOAD:
        JSR >ALLDRAWLOADCTX
        JSR >FDRAW
        JSR >EDRAW
ALLDRAWSKIP:
        RTS
ALLBURST:
        LDA #$00
        STA <EINDEX
        LDX #ECONTEXT0
        JSR >ALLBURSTLOOP
        LDA #$01
        STA <EINDEX
        LDX #ECONTEXT1
        JSR >ALLBURSTLOOP
        LDA #$02
        STA <EINDEX
        LDX #ECONTEXT2
        JSR >ALLBURSTLOOP
        LDA #$03
        STA <EINDEX
        LDX #ECONTEXT3
        JSR >ALLBURSTLOOP
        LDA #$04
        STA <EINDEX
        LDX #ECONTEXT4
        JSR >ALLBURSTLOOP
        LDA #$05
        STA <EINDEX
        LDX #ECONTEXT5
        JSR >ALLBURSTLOOP
        LDA #$06
        STA <EINDEX
        LDX #ECONTEXT6
        JSR >ALLBURSTLOOP
        LDA #$07
        STA <EINDEX
        LDX #ECONTEXT7
        JSR >ALLBURSTLOOP
        LDA #$08
        STA <EINDEX
        LDX #ECONTEXT8
        JSR >ALLBURSTLOOP
        LDA #$09
        STA <EINDEX
        LDX #ECONTEXT9
        JSR >ALLBURSTLOOP
        LDA #$0A
        STA <EINDEX
        LDX #ECONTEXT10
        JSR >ALLBURSTLOOP
        LDA #$0B
        STA <EINDEX
        LDX #ECONTEXT11
        JSR >ALLBURSTLOOP
        LDA #$0C
        STA <EINDEX
        LDX #ECONTEXT12
        JSR >ALLBURSTLOOP
        LDA #$0D
        STA <EINDEX
        LDX #ECONTEXT13
        JSR >ALLBURSTLOOP
        LDA #$0E
        STA <EINDEX
        LDX #ECONTEXT14
        JSR >ALLBURSTLOOP
        LDA #$0F
        STA <EINDEX
        RTS
ALLBURSTLOOP:
        LDA 7,X
        BEQ ALLBURSTSKIP
        LDD 8,X
        SUBD <CAM
        ADDD #$0040
        ANDA #$07
        CMPD #$0180
        BHS ALLBURSTSKIP
        JSR >ALLBURSTLOADCTX
        JSR >BXDRAW
ALLBURSTSKIP:
        RTS
ALLRADAR:
        LDA #$00
        STA <EINDEX
        LDX #ECONTEXT0
        JSR >ALLRADARLOOP
        LDA #$01
        STA <EINDEX
        LDX #ECONTEXT1
        JSR >ALLRADARLOOP
        LDA #$02
        STA <EINDEX
        LDX #ECONTEXT2
        JSR >ALLRADARLOOP
        LDA #$03
        STA <EINDEX
        LDX #ECONTEXT3
        JSR >ALLRADARLOOP
        LDA #$04
        STA <EINDEX
        LDX #ECONTEXT4
        JSR >ALLRADARLOOP
        LDA #$05
        STA <EINDEX
        LDX #ECONTEXT5
        JSR >ALLRADARLOOP
        LDA #$06
        STA <EINDEX
        LDX #ECONTEXT6
        JSR >ALLRADARLOOP
        LDA #$07
        STA <EINDEX
        LDX #ECONTEXT7
        JSR >ALLRADARLOOP
        LDA #$08
        STA <EINDEX
        LDX #ECONTEXT8
        JSR >ALLRADARLOOP
        LDA #$09
        STA <EINDEX
        LDX #ECONTEXT9
        JSR >ALLRADARLOOP
        LDA #$0A
        STA <EINDEX
        LDX #ECONTEXT10
        JSR >ALLRADARLOOP
        LDA #$0B
        STA <EINDEX
        LDX #ECONTEXT11
        JSR >ALLRADARLOOP
        LDA #$0C
        STA <EINDEX
        LDX #ECONTEXT12
        JSR >ALLRADARLOOP
        LDA #$0D
        STA <EINDEX
        LDX #ECONTEXT13
        JSR >ALLRADARLOOP
        LDA #$0E
        STA <EINDEX
        LDX #ECONTEXT14
        JSR >ALLRADARLOOP
        LDA #$0F
        STA <EINDEX
        RTS
ALLRADARLOOP:
        LDA 3,X
        BEQ ALLRADARLIVE
        LDA 11,X
        BEQ ALLRADARSKIP
ALLRADARLIVE:
        JSR >ALLRADARLOADCTX
        JSR >RADOBJECT
ALLRADARSKIP:
        RTS
CATCHONE:
        TST <CARRY
        BNE CATCHEND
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
        TST <EMUT
        BEQ RNENEMY
        LDD <EX
        ADDD #$0014
        ANDA #$07
        JSR >RPOINT
RNENEMY:
        RTS
OVALLOC:
        CLR <OVRAW
OVALLOC0:
        STX <BXCELL
        LDA ,X
        CMPA #$70
        BHS OVYES
        CMPA #$0D
        BLO OVNEW
        CMPA #$20
        BLO OVYES
OVNEW:
        LDB <BXCOUNT
        CMPB #$23
        BLO OVSPACE
        INC <OVMISS
        CLRA
        RTS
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
        BEQ OVCOPY
        LDA <BXCODE
        STA ,X
        BRA OVYES
OVCOPY:
        JSR >BXCOPY
OVYES:
        LDA #$01
        RTS
OVTILE:
        STY <OVY
        LDA 0,Y
        BNE OVHAVE
        LDA 4,Y
        BNE OVHAVE
        LDA 8,Y
        BNE OVHAVE
        LDA 12,Y
        BNE OVHAVE
        LDA 16,Y
        BNE OVHAVE
        LDA 20,Y
        BNE OVHAVE
        LDA 24,Y
        BNE OVHAVE
        LDA 28,Y
        BNE OVHAVE
        LDA 32,Y
        BNE OVHAVE
        LDA 36,Y
        BNE OVHAVE
        LDA 40,Y
        BNE OVHAVE
        LDA 44,Y
        BNE OVHAVE
        LDA 48,Y
        BNE OVHAVE
        LDA 52,Y
        BNE OVHAVE
        LDA 56,Y
        BNE OVHAVE
        LDA 60,Y
        BNE OVHAVE
        RTS
OVHAVE:
        LDA ,X
        CMPA #$20
        BNE OVNORMAL
        LDA #$01
        STA <OVRAW
        JSR >OVALLOC0
        BEQ OVRETURN
        JMP >OVFULL
OVNORMAL:
        JSR >OVALLOC
        BNE OVWRITE
OVRETURN:
        RTS
OVWRITE:
        LDX <BXCELL
        LDY <OVY
        LDA 0,Y
        BEQ OVSKIPROW0
        COMA
        LDB #$FF
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW0:
        LDA 4,Y
        BEQ OVSKIPROW1
        COMA
        LDB #$FE
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW1:
        LDA 8,Y
        BEQ OVSKIPROW2
        COMA
        LDB #$FD
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW2:
        LDA 12,Y
        BEQ OVSKIPROW3
        COMA
        LDB #$FC
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW3:
        LDA 16,Y
        BEQ OVSKIPROW4
        COMA
        LDB #$FB
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW4:
        LDA 20,Y
        BEQ OVSKIPROW5
        COMA
        LDB #$FA
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW5:
        LDA 24,Y
        BEQ OVSKIPROW6
        COMA
        LDB #$F9
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW6:
        LDA 28,Y
        BEQ OVSKIPROW7
        COMA
        LDB #$F8
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW7:
        LDA 32,Y
        BEQ OVSKIPROW8
        COMA
        LDB #$F7
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW8:
        LDA 36,Y
        BEQ OVSKIPROW9
        COMA
        LDB #$F6
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW9:
        LDA 40,Y
        BEQ OVSKIPROW10
        COMA
        LDB #$F5
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW10:
        LDA 44,Y
        BEQ OVSKIPROW11
        COMA
        LDB #$F4
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW11:
        LDA 48,Y
        BEQ OVSKIPROW12
        COMA
        LDB #$F3
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW12:
        LDA 52,Y
        BEQ OVSKIPROW13
        COMA
        LDB #$F2
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW13:
        LDA 56,Y
        BEQ OVSKIPROW14
        COMA
        LDB #$F1
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW14:
        LDA 60,Y
        BEQ OVSKIPROW15
        COMA
        LDB #$F0
        STB $E600
        ANDA $2400,X
        STA $2400,X
OVSKIPROW15:
        RTS
OVFULL:
        LDX <BXCELL
        LDY <OVY
        LDA 0,Y
        COMA
        LDB #$FF
        STB $E600
        STA $2400,X
        LDA 4,Y
        COMA
        LDB #$FE
        STB $E600
        STA $2400,X
        LDA 8,Y
        COMA
        LDB #$FD
        STB $E600
        STA $2400,X
        LDA 12,Y
        COMA
        LDB #$FC
        STB $E600
        STA $2400,X
        LDA 16,Y
        COMA
        LDB #$FB
        STB $E600
        STA $2400,X
        LDA 20,Y
        COMA
        LDB #$FA
        STB $E600
        STA $2400,X
        LDA 24,Y
        COMA
        LDB #$F9
        STB $E600
        STA $2400,X
        LDA 28,Y
        COMA
        LDB #$F8
        STB $E600
        STA $2400,X
        LDA 32,Y
        COMA
        LDB #$F7
        STB $E600
        STA $2400,X
        LDA 36,Y
        COMA
        LDB #$F6
        STB $E600
        STA $2400,X
        LDA 40,Y
        COMA
        LDB #$F5
        STB $E600
        STA $2400,X
        LDA 44,Y
        COMA
        LDB #$F4
        STB $E600
        STA $2400,X
        LDA 48,Y
        COMA
        LDB #$F3
        STB $E600
        STA $2400,X
        LDA 52,Y
        COMA
        LDB #$F2
        STB $E600
        STA $2400,X
        LDA 56,Y
        COMA
        LDB #$F1
        STB $E600
        STA $2400,X
        LDA 60,Y
        COMA
        LDB #$F0
        STB $E600
        STA $2400,X
        RTS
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
        JSR >SHOTCLEAR
        JSR >LIFEHUD
        LDA #$20
        STA <SHOTCOOL
        RTS
LIFEHUD:
        LDX #$BE00
        LDB <LIVES
        LDA #$20
        CMPB #$01
        BLO LHUD0
        LDA #$A0
LHUD0:
        STA ,X+
        LDA #$20
        CMPB #$02
        BLO LHUD1
        LDA #$A0
LHUD1:
        STA ,X+
        LDA #$20
        CMPB #$03
        BLO LHUD2
        LDA #$A0
LHUD2:
        STA ,X+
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
        LDB #$0F
DMLOOP:
        PSHS B,X
        LDA 3,X
        BNE DMNEXT
        LDA 2,X
        SUBA <YP
        ADDA #$06
        CMPA #$0C
        BHS DMNEXT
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
        JMP >PLAYERHIT
DMNEXT:
        PULS B,X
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
        LDA <CARRY
        BEQ PHNOC
        JSR >HLOSE
        CLR <CARRY
PHNOC:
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
SHOTCLEAR:
        LDX #SHOTS
        LDB #$18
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
SSLOOP:
        JSR >SHOTPTR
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
        JSR >PLAYERHIT
        JSR >SHOTPTR
SSEXPIRE:
        CLRA
        STA 5,X
SSNEXT:
        INC <SHOTIDX
        LDA <SHOTIDX
        CMPA #$04
        BLO SSLOOP
        JSR >SHOTFIRE
        RTS
SHOTFIRE:
        TST <DEATH
        BNE SFEND
        LDA <PHASE
        ANDA #$07
        BNE SFEND
        LDA <FIREIDX
        STA <EINDEX
        INC <FIREIDX
        LDA <FIREIDX
        CMPA #$0F
        BLO SFINDEX
        CLR <FIREIDX
SFINDEX:
        JSR >ECTXPTR
        LDA 3,X
        BNE SFEND
        LDD ,X
        ADDD #$0004
        ANDA #$07
        STD <SHOTX
        SUBD <CAM
        ANDA #$07
        CMPD #$0100
        BHS SFEND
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
        CLR <SHOTIDX
SFSLOT:
        JSR >SHOTPTR
        LDA 5,X
        BEQ SFMAKE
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
SHOTDRAW:
        CLR <SHOTIDX
SDLOOP:
        JSR >SHOTPTR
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
        JSR >BXPIX
SDNEXT:
        INC <SHOTIDX
        LDA <SHOTIDX
        CMPA #$04
        BLO SDLOOP
        RTS
WAVECHECK:
        TST <LIVES
        BEQ WCEND
        LDX #ECONTEXT0
        LDB #$0F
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
        LDA <WAVETIME
        CMPA #$40
        BLO WCEND
        CLR <WAVETIME
        INC <WAVE
        JSR >ENEMYINIT
        JSR >SHOTCLEAR
WCEND:
        RTS
EART:
        FCB $3E,$00,$6B,$00,$6B,$00,$3E,$00,$2A,$00,$49,$00,$88,$80,$1F,$00,$35,$80,$35,$80,$1F,$00,$15,$00,$24,$80,$44,$40,$0F,$80,$1A,$C0,$1A,$C0,$0F,$80,$0A,$80,$12,$40,$22,$20,$07,$C0,$0D,$60,$0D,$60,$07,$C0,$05,$40,$09,$20,$11,$10,$03,$E0,$06,$B0,$06,$B0,$03,$E0,$02,$A0,$04,$90,$08,$88,$01,$F0,$03,$58,$03,$58,$01,$F0,$01,$50,$02,$48,$04,$44,$00,$F8,$01,$AC,$01,$AC,$00,$F8,$00,$A8,$01,$24,$02,$22,$00,$7C,$00,$D6,$00,$D6,$00,$7C,$00,$54,$00,$92,$01,$11
MART:
        FCB $3E,$00,$63,$00,$63,$00,$3E,$00,$2A,$00,$49,$00,$88,$80,$1F,$00,$31,$80,$31,$80,$1F,$00,$15,$00,$24,$80,$44,$40,$0F,$80,$18,$C0,$18,$C0,$0F,$80,$0A,$80,$12,$40,$22,$20,$07,$C0,$0C,$60,$0C,$60,$07,$C0,$05,$40,$09,$20,$11,$10,$03,$E0,$06,$30,$06,$30,$03,$E0,$02,$A0,$04,$90,$08,$88,$01,$F0,$03,$18,$03,$18,$01,$F0,$01,$50,$02,$48,$04,$44,$00,$F8,$01,$8C,$01,$8C,$00,$F8,$00,$A8,$01,$24,$02,$22,$00,$7C,$00,$C6,$00,$C6,$00,$7C,$00,$54,$00,$92,$01,$11
BXFRAMES:
        FCB $FE,$FE,$FF,$FE,$00,$FE,$01,$FE,$02,$FE,$FD,$FF,$FE,$FF,$00,$FF,$02,$FF,$03,$FF,$FD,$00,$FE,$00,$00,$00,$02,$00,$03,$00,$FE,$01,$FF,$01,$00,$01,$01,$01,$02,$01,$FE,$02,$00,$02,$02,$02,$FD,$03,$00,$03,$03,$03,$FC,$04,$00,$04,$04,$04,$FD,$FD,$FE,$FD,$00,$FD,$01,$FD,$03,$FD,$FB,$FE,$FD,$FE,$00,$FE,$03,$FE,$04,$FE,$FB,$00,$FD,$00,$00,$00,$03,$00,$04,$00,$FD,$01,$FE,$01,$00,$01,$01,$01,$03,$01,$FD,$03,$00,$03,$03,$03,$FB,$04,$00,$04,$04,$04,$FA,$06,$00,$06,$06,$06,$FC,$FC,$FD,$FC,$00,$FC,$01,$FC,$04,$FC,$F9,$FD,$FC,$FD,$00,$FD,$04,$FD,$05,$FD,$F9,$00,$FC,$00,$00,$00,$04,$00,$05,$00,$FC,$01,$FD,$01,$00,$01,$01,$01,$04,$01,$FC,$04,$00,$04,$04,$04,$F9,$05,$00,$05,$05,$05,$F8,$08,$00,$08,$08,$08,$FB,$FB,$FC,$FB,$00,$FB,$01,$FB,$05,$FB,$F7,$FC,$FB,$FC,$00,$FC,$05,$FC,$06,$FC,$F7,$00,$FB,$00,$00,$00,$05,$00,$06,$00,$FB,$01,$FC,$01,$00,$01,$01,$01,$05,$01,$FB,$05,$00,$05,$05,$05,$F7,$06,$00,$06,$06,$06,$F6,$0A,$00,$0A,$0A,$0A,$F9,$F9,$FA,$F9,$00,$F9,$01,$F9,$07,$F9,$F3,$FA,$F9,$FA,$00,$FA,$07,$FA,$08,$FA,$F3,$00,$F9,$00,$00,$00,$07,$00,$08,$00,$F9,$01,$FA,$01,$00,$01,$01,$01,$07,$01,$F9,$07,$00,$07,$07,$07,$F3,$08,$00,$08,$08,$08,$F2,$0E,$00,$0E,$0E,$0E,$F7,$F7,$F8,$F7,$00,$F7,$01,$F7,$09,$F7,$EF,$F8,$F7,$F8,$00,$F8,$09,$F8,$0A,$F8,$EF,$00,$F7,$00,$00,$00,$09,$00,$0A,$00,$F7,$01,$F8,$01,$00,$01,$01,$01,$09,$01,$F7,$09,$00,$09,$09,$09,$EF,$0A,$00,$0A,$0A,$0A,$EE,$12,$00,$12,$12,$12,$F5,$F5,$F6,$F5,$00,$F5,$01,$F5,$0B,$F5,$EB,$F6,$F5,$F6,$00,$F6,$0B,$F6,$0C,$F6,$EB,$00,$F5,$00,$00,$00,$0B,$00,$0C,$00,$F5,$01,$F6,$01,$00,$01,$01,$01,$0B,$01,$F5,$0B,$00,$0B,$0B,$0B,$EB,$0C,$00,$0C,$0C,$0C,$EA,$16,$00,$16,$16,$16,$F3,$F3,$F4,$F3,$00,$F3,$01,$F3,$0D,$F3,$E7,$F4,$F3,$F4,$00,$F4,$0D,$F4,$0E,$F4,$E7,$00,$F3,$00,$00,$00,$0D,$00,$0E,$00,$F3,$01,$F4,$01,$00,$01,$01,$01,$0D,$01,$F3,$0D,$00,$0D,$0D,$0D,$E7,$0E,$00,$0E,$0E,$0E,$E6,$1A,$00,$1A,$1A,$1A,$F1,$F1,$F2,$F1,$00,$F1,$01,$F1,$0F,$F1,$E3,$F2,$F1,$F2,$00,$F2,$0F,$F2,$10,$F2,$E3,$00,$F1,$00,$00,$00,$0F,$00,$10,$00,$F1,$01,$F2,$01,$00,$01,$01,$01,$0F,$01,$F1,$0F,$00,$0F,$0F,$0F,$E3,$10,$00,$10,$10,$10,$E2,$1E,$00,$1E,$1E,$1E,$EF,$EF,$F0,$EF,$00,$EF,$01,$EF,$11,$EF,$DF,$F0,$EF,$F0,$00,$F0,$11,$F0,$12,$F0,$DF,$00,$EF,$00,$00,$00,$11,$00,$12,$00,$EF,$01,$F0,$01,$00,$01,$01,$01,$11,$01,$EF,$11,$00,$11,$11,$11,$DF,$12,$00,$12,$12,$12,$DE,$22,$00,$22,$22,$22,$ED,$ED,$EE,$ED,$00,$ED,$01,$ED,$13,$ED,$DB,$EE,$ED,$EE,$00,$EE,$13,$EE,$14,$EE,$DB,$00,$ED,$00,$00,$00,$13,$00,$14,$00,$ED,$01,$EE,$01,$00,$01,$01,$01,$13,$01,$ED,$13,$00,$13,$13,$13,$DB,$14,$00,$14,$14,$14,$DA,$26,$00,$26,$26,$26,$EB,$EB,$EC,$EB,$00,$EB,$01,$EB,$15,$EB,$D7,$EC,$EB,$EC,$00,$EC,$15,$EC,$16,$EC,$D7,$00,$EB,$00,$00,$00,$15,$00,$16,$00,$EB,$01,$EC,$01,$00,$01,$01,$01,$15,$01,$EB,$15,$00,$15,$15,$15,$D7,$16,$00,$16,$16,$16,$D6,$2A,$00,$2A,$2A,$2A,$E9,$E9,$EA,$E9,$00,$E9,$01,$E9,$17,$E9,$D3,$EA,$E9,$EA,$00,$EA,$17,$EA,$18,$EA,$D3,$00,$E9,$00,$00,$00,$17,$00,$18,$00,$E9,$01,$EA,$01,$00,$01,$01,$01,$17,$01,$E9,$17,$00,$17,$17,$17,$D3,$18,$00,$18,$18,$18,$D2,$2E,$00,$2E,$2E,$2E,$E7,$E7,$E8,$E7,$00,$E7,$01,$E7,$19,$E7,$CF,$E8,$E7,$E8,$00,$E8,$19,$E8,$1A,$E8,$CF,$00,$E7,$00,$00,$00,$19,$00,$1A,$00,$E7,$01,$E8,$01,$00,$01,$01,$01,$19,$01,$E7,$19,$00,$19,$19,$19,$CF,$1A,$00,$1A,$1A,$1A,$CE,$32,$00,$32,$32,$32,$E5,$E5,$E6,$E5,$00,$E5,$01,$E5,$1B,$E5,$CB,$E6,$E5,$E6,$00,$E6,$1B,$E6,$1C,$E6,$CB,$00,$E5,$00,$00,$00,$1B,$00,$1C,$00,$E5,$01,$E6,$01,$00,$01,$01,$01,$1B,$01,$E5,$1B,$00,$1B,$1B,$1B,$CB,$1C,$00,$1C,$1C,$1C,$CA,$36,$00,$36,$36,$36
DELAY:
        LDY #$0200
WAIT:
        LEAY -1,Y
        BNE WAIT
        RTS
HULL_L:
        FCB $00,$18,$00,$00,$3C,$00,$00,$7E,$00,$1F,$FC,$00,$FF,$FE,$00,$01,$F8,$00
HULL_R:
        FCB $00,$18,$00,$00,$3C,$00,$00,$7E,$00,$00,$3F,$F8,$00,$7F,$FF,$00,$1F,$80
IDLE_L:
        FCB $00,$00,$00,$00,$01,$00,$00,$01,$80,$00,$01,$40,$00,$01,$80,$00,$01,$00,$00,$00,$00,$00,$00,$80,$00,$01,$00,$00,$01,$C0,$00,$01,$00,$00,$00,$80,$00,$00,$00,$00,$01,$00,$00,$01,$40,$00,$01,$80,$00,$01,$40,$00,$01,$00,$00,$00,$00,$00,$00,$80,$00,$01,$80,$00,$01,$00,$00,$01,$80,$00,$00,$80
THRUST_L:
        FCB $00,$00,$00,$00,$01,$90,$00,$01,$68,$00,$01,$DB,$00,$01,$64,$00,$01,$90,$00,$00,$00,$00,$01,$60,$00,$01,$D4,$00,$01,$AD,$00,$01,$58,$00,$01,$20,$00,$00,$00,$00,$01,$80,$00,$01,$6A,$00,$01,$D5,$00,$01,$B0,$00,$01,$50,$00,$00,$00,$00,$01,$50,$00,$01,$A8,$00,$01,$EB,$00,$01,$64,$00,$01,$80
IDLE_R:
        FCB $00,$00,$00,$00,$80,$00,$01,$80,$00,$02,$80,$00,$01,$80,$00,$00,$80,$00,$00,$00,$00,$01,$00,$00,$00,$80,$00,$03,$80,$00,$00,$80,$00,$01,$00,$00,$00,$00,$00,$00,$80,$00,$02,$80,$00,$01,$80,$00,$02,$80,$00,$00,$80,$00,$00,$00,$00,$01,$00,$00,$01,$80,$00,$00,$80,$00,$01,$80,$00,$01,$00,$00
THRUST_R:
        FCB $00,$00,$00,$09,$80,$00,$16,$80,$00,$DB,$80,$00,$26,$80,$00,$09,$80,$00,$00,$00,$00,$06,$80,$00,$2B,$80,$00,$B5,$80,$00,$1A,$80,$00,$04,$80,$00,$00,$00,$00,$01,$80,$00,$56,$80,$00,$AB,$80,$00,$0D,$80,$00,$0A,$80,$00,$00,$00,$00,$0A,$80,$00,$15,$80,$00,$D7,$80,$00,$26,$80,$00,$01,$80,$00
SHIPFRAMES:
        FCB $00,$18,$00,$00,$00,$3D,$00,$00,$00,$7F,$80,$00,$1F,$FD,$40,$00,$FF,$FF,$80,$00,$01,$F9,$00,$00,$00,$0C,$00,$00,$00,$1E,$80,$00,$00,$3F,$C0,$00,$0F,$FE,$A0,$00,$7F,$FF,$C0,$00,$00,$FC,$80,$00,$00,$06,$00,$00,$00,$0F,$40,$00,$00,$1F,$E0,$00,$07,$FF,$50,$00,$3F,$FF,$E0,$00,$00,$7E,$40,$00,$00,$03,$00,$00,$00,$07,$A0,$00,$00,$0F,$F0,$00,$03,$FF,$A8,$00,$1F,$FF,$F0,$00,$00,$3F,$20,$00,$00,$01,$80,$00,$00,$03,$D0,$00,$00,$07,$F8,$00,$01,$FF,$D4,$00,$0F,$FF,$F8,$00,$00,$1F,$90,$00,$00,$00,$C0,$00,$00,$01,$E8,$00,$00,$03,$FC,$00,$00,$FF,$EA,$00,$07,$FF,$FC,$00,$00,$0F,$C8,$00,$00,$00,$60,$00,$00,$00,$F4,$00,$00,$01,$FE,$00,$00,$7F,$F5,$00,$03,$FF,$FE,$00,$00,$07,$E4,$00,$00,$00,$30,$00,$00,$00,$7A,$00,$00,$00,$FF,$00,$00,$3F,$FA,$80,$01,$FF,$FF,$00,$00,$03,$F2,$00,$00,$18,$00,$00,$00,$3C,$80,$00,$00,$7F,$00,$00,$1F,$FD,$C0,$00,$FF,$FF,$00,$00,$01,$F8,$80,$00,$00,$0C,$00,$00,$00,$1E,$40,$00,$00,$3F,$80,$00,$0F,$FE,$E0,$00,$7F,$FF,$80,$00,$00,$FC,$40,$00,$00,$06,$00,$00,$00,$0F,$20,$00,$00,$1F,$C0,$00,$07,$FF,$70,$00,$3F,$FF,$C0,$00,$00,$7E,$20,$00,$00,$03,$00,$00,$00,$07,$90,$00,$00,$0F,$E0,$00,$03,$FF,$B8,$00,$1F,$FF,$E0,$00,$00,$3F,$10,$00,$00,$01,$80,$00,$00,$03,$C8,$00,$00,$07,$F0,$00,$01,$FF,$DC,$00,$0F,$FF,$F0,$00,$00,$1F,$88,$00,$00,$00,$C0,$00,$00,$01,$E4,$00,$00,$03,$F8,$00,$00,$FF,$EE,$00,$07,$FF,$F8,$00,$00,$0F,$C4,$00,$00,$00,$60,$00,$00,$00,$F2,$00,$00,$01,$FC,$00,$00,$7F,$F7,$00,$03,$FF,$FC,$00,$00,$07,$E2,$00,$00,$00,$30,$00,$00,$00,$79,$00,$00,$00,$FE,$00,$00,$3F,$FB,$80,$01,$FF,$FE,$00,$00,$03,$F1,$00,$00,$18,$00,$00,$00,$3D,$00,$00,$00,$7F,$40,$00,$1F,$FD,$80,$00,$FF,$FF,$40,$00,$01,$F9,$00,$00,$00,$0C,$00,$00,$00,$1E,$80,$00,$00,$3F,$A0,$00,$0F,$FE,$C0,$00,$7F,$FF,$A0,$00,$00,$FC,$80,$00,$00,$06,$00,$00,$00,$0F,$40,$00,$00,$1F,$D0,$00,$07,$FF,$60,$00,$3F,$FF,$D0,$00,$00,$7E,$40,$00,$00,$03,$00,$00,$00,$07,$A0,$00,$00,$0F,$E8,$00,$03,$FF,$B0,$00,$1F,$FF,$E8,$00,$00,$3F,$20,$00,$00,$01,$80,$00,$00,$03,$D0,$00,$00,$07,$F4,$00,$01,$FF,$D8,$00,$0F,$FF,$F4,$00,$00,$1F,$90,$00,$00,$00,$C0,$00,$00,$01,$E8,$00,$00,$03,$FA,$00,$00,$FF,$EC,$00,$07,$FF,$FA,$00,$00,$0F,$C8,$00,$00,$00,$60,$00,$00,$00,$F4,$00,$00,$01,$FD,$00,$00,$7F,$F6,$00,$03,$FF,$FD,$00,$00,$07,$E4,$00,$00,$00,$30,$00,$00,$00,$7A,$00,$00,$00,$FE,$80,$00,$3F,$FB,$00,$01,$FF,$FE,$80,$00,$03,$F2,$00,$00,$18,$00,$00,$00,$3C,$80,$00,$00,$7F,$80,$00,$1F,$FD,$00,$00,$FF,$FF,$80,$00,$01,$F8,$80,$00,$00,$0C,$00,$00,$00,$1E,$40,$00,$00,$3F,$C0,$00,$0F,$FE,$80,$00,$7F,$FF,$C0,$00,$00,$FC,$40,$00,$00,$06,$00,$00,$00,$0F,$20,$00,$00,$1F,$E0,$00,$07,$FF,$40,$00,$3F,$FF,$E0,$00,$00,$7E,$20,$00,$00,$03,$00,$00,$00,$07,$90,$00,$00,$0F,$F0,$00,$03,$FF,$A0,$00,$1F,$FF,$F0,$00,$00,$3F,$10,$00,$00,$01,$80,$00,$00,$03,$C8,$00,$00,$07,$F8,$00,$01,$FF,$D0,$00,$0F,$FF,$F8,$00,$00,$1F,$88,$00,$00,$00,$C0,$00,$00,$01,$E4,$00,$00,$03,$FC,$00,$00,$FF,$E8,$00,$07,$FF,$FC,$00,$00,$0F,$C4,$00,$00,$00,$60,$00,$00,$00,$F2,$00,$00,$01,$FE,$00,$00,$7F,$F4,$00,$03,$FF,$FE,$00,$00,$07,$E2,$00,$00,$00,$30,$00,$00,$00,$79,$00,$00,$00,$FF,$00,$00,$3F,$FA,$00,$01,$FF,$FF,$00,$00,$03,$F1,$00,$00,$18,$00,$00,$00,$3D,$90,$00,$00,$7F,$68,$00,$1F,$FD,$DB,$00,$FF,$FF,$64,$00,$01,$F9,$90,$00,$00,$0C,$00,$00,$00,$1E,$C8,$00,$00,$3F,$B4,$00,$0F,$FE,$ED,$80,$7F,$FF,$B2,$00,$00,$FC,$C8,$00,$00,$06,$00,$00,$00,$0F,$64,$00,$00,$1F,$DA,$00,$07,$FF,$76,$C0,$3F,$FF,$D9,$00,$00,$7E,$64,$00,$00,$03,$00,$00,$00,$07,$B2,$00,$00,$0F,$ED,$00,$03,$FF,$BB,$60,$1F,$FF,$EC,$80,$00,$3F,$32,$00,$00,$01,$80,$00,$00,$03,$D9,$00,$00,$07,$F6,$80,$01,$FF,$DD,$B0,$0F,$FF,$F6,$40,$00,$1F,$99,$00,$00,$00,$C0,$00,$00,$01,$EC,$80,$00,$03,$FB,$40,$00,$FF,$EE,$D8,$07,$FF,$FB,$20,$00,$0F,$CC,$80,$00,$00,$60,$00,$00,$00,$F6,$40,$00,$01,$FD,$A0,$00,$7F,$F7,$6C,$03,$FF,$FD,$90,$00,$07,$E6,$40,$00,$00,$30,$00,$00,$00,$7B,$20,$00,$00,$FE,$D0,$00,$3F,$FB,$B6,$01,$FF,$FE,$C8,$00,$03,$F3,$20,$00,$18,$00,$00,$00,$3D,$60,$00,$00,$7F,$D4,$00,$1F,$FD,$AD,$00,$FF,$FF,$58,$00,$01,$F9,$20,$00,$00,$0C,$00,$00,$00,$1E,$B0,$00,$00,$3F,$EA,$00,$0F,$FE,$D6,$80,$7F,$FF,$AC,$00,$00,$FC,$90,$00,$00,$06,$00,$00,$00,$0F,$58,$00,$00,$1F,$F5,$00,$07,$FF,$6B,$40,$3F,$FF,$D6,$00,$00,$7E,$48,$00,$00,$03,$00,$00,$00,$07,$AC,$00,$00,$0F,$FA,$80,$03,$FF,$B5,$A0,$1F,$FF,$EB,$00,$00,$3F,$24,$00,$00,$01,$80,$00,$00,$03,$D6,$00,$00,$07,$FD,$40,$01,$FF,$DA,$D0,$0F,$FF,$F5,$80,$00,$1F,$92,$00,$00,$00,$C0,$00,$00,$01,$EB,$00,$00,$03,$FE,$A0,$00,$FF,$ED,$68,$07,$FF,$FA,$C0,$00,$0F,$C9,$00,$00,$00,$60,$00,$00,$00,$F5,$80,$00,$01,$FF,$50,$00,$7F,$F6,$B4,$03,$FF,$FD,$60,$00,$07,$E4,$80,$00,$00,$30,$00,$00,$00,$7A,$C0,$00,$00,$FF,$A8,$00,$3F,$FB,$5A,$01,$FF,$FE,$B0,$00,$03,$F2,$40,$00,$18,$00,$00,$00,$3D,$80,$00,$00,$7F,$6A,$00,$1F,$FD,$D5,$00,$FF,$FF,$B0,$00,$01,$F9,$50,$00,$00,$0C,$00,$00,$00,$1E,$C0,$00,$00,$3F,$B5,$00,$0F,$FE,$EA,$80,$7F,$FF,$D8,$00,$00,$FC,$A8,$00,$00,$06,$00,$00,$00,$0F,$60,$00,$00,$1F,$DA,$80,$07,$FF,$75,$40,$3F,$FF,$EC,$00,$00,$7E,$54,$00,$00,$03,$00,$00,$00,$07,$B0,$00,$00,$0F,$ED,$40,$03,$FF,$BA,$A0,$1F,$FF,$F6,$00,$00,$3F,$2A,$00,$00,$01,$80,$00,$00,$03,$D8,$00,$00,$07,$F6,$A0,$01,$FF,$DD,$50,$0F,$FF,$FB,$00,$00,$1F,$95,$00,$00,$00,$C0,$00,$00,$01,$EC,$00,$00,$03,$FB,$50,$00,$FF,$EE,$A8,$07,$FF,$FD,$80,$00,$0F,$CA,$80,$00,$00,$60,$00,$00,$00,$F6,$00,$00,$01,$FD,$A8,$00,$7F,$F7,$54,$03,$FF,$FE,$C0,$00,$07,$E5,$40,$00,$00,$30,$00,$00,$00,$7B,$00,$00,$00,$FE,$D4,$00,$3F,$FB,$AA,$01,$FF,$FF,$60,$00,$03,$F2,$A0,$00,$18,$00,$00,$00,$3D,$50,$00,$00,$7F,$A8,$00,$1F,$FD,$EB,$00,$FF,$FF,$64,$00,$01,$F9,$80,$00,$00,$0C,$00,$00,$00,$1E,$A8,$00,$00,$3F,$D4,$00,$0F,$FE,$F5,$80,$7F,$FF,$B2,$00,$00,$FC,$C0,$00,$00,$06,$00,$00,$00,$0F,$54,$00,$00,$1F,$EA,$00,$07,$FF,$7A,$C0,$3F,$FF,$D9,$00,$00,$7E,$60,$00,$00,$03,$00,$00,$00,$07,$AA,$00,$00,$0F,$F5,$00,$03,$FF,$BD,$60,$1F,$FF,$EC,$80,$00,$3F,$30,$00,$00,$01,$80,$00,$00,$03,$D5,$00,$00,$07,$FA,$80,$01,$FF,$DE,$B0,$0F,$FF,$F6,$40,$00,$1F,$98,$00,$00,$00,$C0,$00,$00,$01,$EA,$80,$00,$03,$FD,$40,$00,$FF,$EF,$58,$07,$FF,$FB,$20,$00,$0F,$CC,$00,$00,$00,$60,$00,$00,$00,$F5,$40,$00,$01,$FE,$A0,$00,$7F,$F7,$AC,$03,$FF,$FD,$90,$00,$07,$E6,$00,$00,$00,$30,$00,$00,$00,$7A,$A0,$00,$00,$FF,$50,$00,$3F,$FB,$D6,$01,$FF,$FE,$C8,$00,$03,$F3,$00,$00,$18,$00,$00,$00,$BC,$00,$00,$01,$FE,$00,$00,$02,$BF,$F8,$00,$01,$FF,$FF,$00,$00,$9F,$80,$00,$00,$0C,$00,$00,$00,$5E,$00,$00,$00,$FF,$00,$00,$01,$5F,$FC,$00,$00,$FF,$FF,$80,$00,$4F,$C0,$00,$00,$06,$00,$00,$00,$2F,$00,$00,$00,$7F,$80,$00,$00,$AF,$FE,$00,$00,$7F,$FF,$C0,$00,$27,$E0,$00,$00,$03,$00,$00,$00,$17,$80,$00,$00,$3F,$C0,$00,$00,$57,$FF,$00,$00,$3F,$FF,$E0,$00,$13,$F0,$00,$00,$01,$80,$00,$00,$0B,$C0,$00,$00,$1F,$E0,$00,$00,$2B,$FF,$80,$00,$1F,$FF,$F0,$00,$09,$F8,$00,$00,$00,$C0,$00,$00,$05,$E0,$00,$00,$0F,$F0,$00,$00,$15,$FF,$C0,$00,$0F,$FF,$F8,$00,$04,$FC,$00,$00,$00,$60,$00,$00,$02,$F0,$00,$00,$07,$F8,$00,$00,$0A,$FF,$E0,$00,$07,$FF,$FC,$00,$02,$7E,$00,$00,$00,$30,$00,$00,$01,$78,$00,$00,$03,$FC,$00,$00,$05,$7F,$F0,$00,$03,$FF,$FE,$00,$01,$3F,$00,$00,$18,$00,$00,$01,$3C,$00,$00,$00,$FE,$00,$00,$03,$BF,$F8,$00,$00,$FF,$FF,$00,$01,$1F,$80,$00,$00,$0C,$00,$00,$00,$9E,$00,$00,$00,$7F,$00,$00,$01,$DF,$FC,$00,$00,$7F,$FF,$80,$00,$8F,$C0,$00,$00,$06,$00,$00,$00,$4F,$00,$00,$00,$3F,$80,$00,$00,$EF,$FE,$00,$00,$3F,$FF,$C0,$00,$47,$E0,$00,$00,$03,$00,$00,$00,$27,$80,$00,$00,$1F,$C0,$00,$00,$77,$FF,$00,$00,$1F,$FF,$E0,$00,$23,$F0,$00,$00,$01,$80,$00,$00,$13,$C0,$00,$00,$0F,$E0,$00,$00,$3B,$FF,$80,$00,$0F,$FF,$F0,$00,$11,$F8,$00,$00,$00,$C0,$00,$00,$09,$E0,$00,$00,$07,$F0,$00,$00,$1D,$FF,$C0,$00,$07,$FF,$F8,$00,$08,$FC,$00,$00,$00,$60,$00,$00,$04,$F0,$00,$00,$03,$F8,$00,$00,$0E,$FF,$E0,$00,$03,$FF,$FC,$00,$04,$7E,$00,$00,$00,$30,$00,$00,$02,$78,$00,$00,$01,$FC,$00,$00,$07,$7F,$F0,$00,$01,$FF,$FE,$00,$02,$3F,$00,$00,$18,$00,$00,$00,$BC,$00,$00,$02,$FE,$00,$00,$01,$BF,$F8,$00,$02,$FF,$FF,$00,$00,$9F,$80,$00,$00,$0C,$00,$00,$00,$5E,$00,$00,$01,$7F,$00,$00,$00,$DF,$FC,$00,$01,$7F,$FF,$80,$00,$4F,$C0,$00,$00,$06,$00,$00,$00,$2F,$00,$00,$00,$BF,$80,$00,$00,$6F,$FE,$00,$00,$BF,$FF,$C0,$00,$27,$E0,$00,$00,$03,$00,$00,$00,$17,$80,$00,$00,$5F,$C0,$00,$00,$37,$FF,$00,$00,$5F,$FF,$E0,$00,$13,$F0,$00,$00,$01,$80,$00,$00,$0B,$C0,$00,$00,$2F,$E0,$00,$00,$1B,$FF,$80,$00,$2F,$FF,$F0,$00,$09,$F8,$00,$00,$00,$C0,$00,$00,$05,$E0,$00,$00,$17,$F0,$00,$00,$0D,$FF,$C0,$00,$17,$FF,$F8,$00,$04,$FC,$00,$00,$00,$60,$00,$00,$02,$F0,$00,$00,$0B,$F8,$00,$00,$06,$FF,$E0,$00,$0B,$FF,$FC,$00,$02,$7E,$00,$00,$00,$30,$00,$00,$01,$78,$00,$00,$05,$FC,$00,$00,$03,$7F,$F0,$00,$05,$FF,$FE,$00,$01,$3F,$00,$00,$18,$00,$00,$01,$3C,$00,$00,$01,$FE,$00,$00,$00,$BF,$F8,$00,$01,$FF,$FF,$00,$01,$1F,$80,$00,$00,$0C,$00,$00,$00,$9E,$00,$00,$00,$FF,$00,$00,$00,$5F,$FC,$00,$00,$FF,$FF,$80,$00,$8F,$C0,$00,$00,$06,$00,$00,$00,$4F,$00,$00,$00,$7F,$80,$00,$00,$2F,$FE,$00,$00,$7F,$FF,$C0,$00,$47,$E0,$00,$00,$03,$00,$00,$00,$27,$80,$00,$00,$3F,$C0,$00,$00,$17,$FF,$00,$00,$3F,$FF,$E0,$00,$23,$F0,$00,$00,$01,$80,$00,$00,$13,$C0,$00,$00,$1F,$E0,$00,$00,$0B,$FF,$80,$00,$1F,$FF,$F0,$00,$11,$F8,$00,$00,$00,$C0,$00,$00,$09,$E0,$00,$00,$0F,$F0,$00,$00,$05,$FF,$C0,$00,$0F,$FF,$F8,$00,$08,$FC,$00,$00,$00,$60,$00,$00,$04,$F0,$00,$00,$07,$F8,$00,$00,$02,$FF,$E0,$00,$07,$FF,$FC,$00,$04,$7E,$00,$00,$00,$30,$00,$00,$02,$78,$00,$00,$03,$FC,$00,$00,$01,$7F,$F0,$00,$03,$FF,$FE,$00,$02,$3F,$00,$00,$18,$00,$00,$09,$BC,$00,$00,$16,$FE,$00,$00,$DB,$BF,$F8,$00,$26,$FF,$FF,$00,$09,$9F,$80,$00,$00,$0C,$00,$00,$04,$DE,$00,$00,$0B,$7F,$00,$00,$6D,$DF,$FC,$00,$13,$7F,$FF,$80,$04,$CF,$C0,$00,$00,$06,$00,$00,$02,$6F,$00,$00,$05,$BF,$80,$00,$36,$EF,$FE,$00,$09,$BF,$FF,$C0,$02,$67,$E0,$00,$00,$03,$00,$00,$01,$37,$80,$00,$02,$DF,$C0,$00,$1B,$77,$FF,$00,$04,$DF,$FF,$E0,$01,$33,$F0,$00,$00,$01,$80,$00,$00,$9B,$C0,$00,$01,$6F,$E0,$00,$0D,$BB,$FF,$80,$02,$6F,$FF,$F0,$00,$99,$F8,$00,$00,$00,$C0,$00,$00,$4D,$E0,$00,$00,$B7,$F0,$00,$06,$DD,$FF,$C0,$01,$37,$FF,$F8,$00,$4C,$FC,$00,$00,$00,$60,$00,$00,$26,$F0,$00,$00,$5B,$F8,$00,$03,$6E,$FF,$E0,$00,$9B,$FF,$FC,$00,$26,$7E,$00,$00,$00,$30,$00,$00,$13,$78,$00,$00,$2D,$FC,$00,$01,$B7,$7F,$F0,$00,$4D,$FF,$FE,$00,$13,$3F,$00,$00,$18,$00,$00,$06,$BC,$00,$00,$2B,$FE,$00,$00,$B5,$BF,$F8,$00,$1A,$FF,$FF,$00,$04,$9F,$80,$00,$00,$0C,$00,$00,$03,$5E,$00,$00,$15,$FF,$00,$00,$5A,$DF,$FC,$00,$0D,$7F,$FF,$80,$02,$4F,$C0,$00,$00,$06,$00,$00,$01,$AF,$00,$00,$0A,$FF,$80,$00,$2D,$6F,$FE,$00,$06,$BF,$FF,$C0,$01,$27,$E0,$00,$00,$03,$00,$00,$00,$D7,$80,$00,$05,$7F,$C0,$00,$16,$B7,$FF,$00,$03,$5F,$FF,$E0,$00,$93,$F0,$00,$00,$01,$80,$00,$00,$6B,$C0,$00,$02,$BF,$E0,$00,$0B,$5B,$FF,$80,$01,$AF,$FF,$F0,$00,$49,$F8,$00,$00,$00,$C0,$00,$00,$35,$E0,$00,$01,$5F,$F0,$00,$05,$AD,$FF,$C0,$00,$D7,$FF,$F8,$00,$24,$FC,$00,$00,$00,$60,$00,$00,$1A,$F0,$00,$00,$AF,$F8,$00,$02,$D6,$FF,$E0,$00,$6B,$FF,$FC,$00,$12,$7E,$00,$00,$00,$30,$00,$00,$0D,$78,$00,$00,$57,$FC,$00,$01,$6B,$7F,$F0,$00,$35,$FF,$FE,$00,$09,$3F,$00,$00,$18,$00,$00,$01,$BC,$00,$00,$56,$FE,$00,$00,$AB,$BF,$F8,$00,$0D,$FF,$FF,$00,$0A,$9F,$80,$00,$00,$0C,$00,$00,$00,$DE,$00,$00,$2B,$7F,$00,$00,$55,$DF,$FC,$00,$06,$FF,$FF,$80,$05,$4F,$C0,$00,$00,$06,$00,$00,$00,$6F,$00,$00,$15,$BF,$80,$00,$2A,$EF,$FE,$00,$03,$7F,$FF,$C0,$02,$A7,$E0,$00,$00,$03,$00,$00,$00,$37,$80,$00,$0A,$DF,$C0,$00,$15,$77,$FF,$00,$01,$BF,$FF,$E0,$01,$53,$F0,$00,$00,$01,$80,$00,$00,$1B,$C0,$00,$05,$6F,$E0,$00,$0A,$BB,$FF,$80,$00,$DF,$FF,$F0,$00,$A9,$F8,$00,$00,$00,$C0,$00,$00,$0D,$E0,$00,$02,$B7,$F0,$00,$05,$5D,$FF,$C0,$00,$6F,$FF,$F8,$00,$54,$FC,$00,$00,$00,$60,$00,$00,$06,$F0,$00,$01,$5B,$F8,$00,$02,$AE,$FF,$E0,$00,$37,$FF,$FC,$00,$2A,$7E,$00,$00,$00,$30,$00,$00,$03,$78,$00,$00,$AD,$FC,$00,$01,$57,$7F,$F0,$00,$1B,$FF,$FE,$00,$15,$3F,$00,$00,$18,$00,$00,$0A,$BC,$00,$00,$15,$FE,$00,$00,$D7,$BF,$F8,$00,$26,$FF,$FF,$00,$01,$9F,$80,$00,$00,$0C,$00,$00,$05,$5E,$00,$00,$0A,$FF,$00,$00,$6B,$DF,$FC,$00,$13,$7F,$FF,$80,$00,$CF,$C0,$00,$00,$06,$00,$00,$02,$AF,$00,$00,$05,$7F,$80,$00,$35,$EF,$FE,$00,$09,$BF,$FF,$C0,$00,$67,$E0,$00,$00,$03,$00,$00,$01,$57,$80,$00,$02,$BF,$C0,$00,$1A,$F7,$FF,$00,$04,$DF,$FF,$E0,$00,$33,$F0,$00,$00,$01,$80,$00,$00,$AB,$C0,$00,$01,$5F,$E0,$00,$0D,$7B,$FF,$80,$02,$6F,$FF,$F0,$00,$19,$F8,$00,$00,$00,$C0,$00,$00,$55,$E0,$00,$00,$AF,$F0,$00,$06,$BD,$FF,$C0,$01,$37,$FF,$F8,$00,$0C,$FC,$00,$00,$00,$60,$00,$00,$2A,$F0,$00,$00,$57,$F8,$00,$03,$5E,$FF,$E0,$00,$9B,$FF,$FC,$00,$06,$7E,$00,$00,$00,$30,$00,$00,$15,$78,$00,$00,$2B,$FC,$00,$01,$AF,$7F,$F0,$00,$4D,$FF,$FE,$00,$03,$3F,$00
TERRMAP0:
        FCB $20,$20,$20,$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$42,$43,$44,$29,$2A,$45,$46,$47,$48,$49,$4A,$3D,$3E,$4B,$4C,$4D,$4E,$4F,$50,$51,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$22,$23,$24,$25,$26,$53,$54,$55,$56,$57,$58,$4D,$4E,$4F,$50,$51,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
TERRMAP1:
        FCB $2D,$2E,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$39,$3A,$6B,$6C,$6D,$6E,$6F,$70,$71,$71,$72,$73,$74,$75,$76,$77,$2D,$2E,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$20,$20,$20,$20,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$39,$3A,$6B,$6C,$6D,$6E,$6F,$70,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$72,$73,$74,$75,$76,$77
WORLDBLOCKS:
        FCB $4C,$08,$10,$18,$20,$28,$30,$60,$68,$72,$77,$7F,$07,$0F,$17,$1F,$27,$2F,$5F,$67,$72,$72,$72,$72,$72,$77,$7F,$07,$0F,$17,$1F,$27,$2F,$5F,$67,$72,$72,$72,$72,$72,$72,$79,$4D,$09,$11,$19,$21,$29,$31,$61,$69,$72,$72,$72,$72,$74,$7C,$04,$0C,$14,$1C,$24,$2C,$5C,$64,$72,$72,$72,$72,$72,$72,$75,$7D,$51,$59,$61,$69,$72,$72,$72,$72,$74,$7C,$04,$0C,$14,$1C,$24,$2C,$5C,$64,$72,$78,$4C,$54,$5C,$64,$72,$72,$72,$72,$72,$72,$77,$7F,$53,$5B,$63,$6B,$79,$4D,$55,$5D,$65,$72,$77,$7F,$53,$5B,$63,$6B,$72,$72,$72,$72,$72,$76,$7E,$06,$0E,$16,$1E,$26,$2E,$5E,$66,$72,$72,$72,$72,$72,$72,$76,$7E,$52,$5A,$62,$6A,$72,$77,$7F,$53,$5B,$63,$6B,$72,$78,$4C,$54,$5C,$64,$72,$72,$72,$72,$72,$72,$75,$7D,$05,$0D,$15,$1D,$25,$2D,$5D,$65,$72,$73,$7B,$03,$0B,$13,$1B,$23,$2B,$33,$63,$6B,$72,$72,$72,$72,$79,$4D,$55,$5D,$65,$75,$7D,$05,$0D,$15,$1D,$25,$2D,$5D,$65,$72,$72,$72,$72,$72,$72,$7A,$4E,$56,$5E,$66,$72,$72,$72,$7A,$4E,$56,$5E,$66,$72,$74,$7C,$04,$0C,$14,$1C,$24,$2C,$5C,$64,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$72,$78,$4C,$08,$10,$18,$20,$28,$30,$60,$68,$72,$77,$7F,$07,$0F,$17,$1F,$27,$2F,$5F,$67,$72,$72,$72,$72,$72,$77,$7F,$07,$0F,$17,$1F,$27
PATROLHEIGHT:
        FCB $C4,$BC,$B4,$B0,$B7,$B8,$B7,$BF,$C6,$C8,$C8,$C5,$BD,$B5,$B0,$B6,$B9,$B6,$BE,$C6,$C8,$C8,$C8,$C8,$C8,$C8,$C5,$BD,$B5,$B0,$B6,$B9,$B6,$BE,$C6,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C3,$BB,$B3,$B1,$B8,$B7,$B8,$C0,$C7,$C8,$C8,$C8,$C8,$C8,$C7,$C0,$B8,$B1,$B3,$BA,$B6,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BF,$BA,$C0,$C7,$C8,$C8,$C8,$C8,$C8,$C7,$C0,$B8,$B1,$B3,$BA,$B6,$BB,$C3,$C8,$C8,$C4,$BC,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C5,$BD,$BA,$C2,$C7,$C8,$C3,$BB,$BC,$C4,$C8,$C8,$C5,$BD,$BA,$C2,$C7,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BE,$B6,$B0,$B5,$B9,$B6,$BD,$C5,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BE,$BA,$C1,$C7,$C8,$C8,$C5,$BD,$BA,$C2,$C7,$C8,$C8,$C4,$BC,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C6,$BF,$B7,$B0,$B4,$BA,$B6,$BC,$C4,$C8,$C8,$C7,$C1,$B9,$B1,$B2,$B9,$B6,$BA,$C2,$C7,$C8,$C8,$C8,$C8,$C8,$C3,$BB,$BC,$C4,$C8,$C6,$BF,$B7,$B0,$B4,$BA,$B6,$BC,$C4,$C8,$C8,$C8,$C8,$C8,$C8,$C7,$C2,$BA,$BD,$C5,$C8,$C8,$C8,$C7,$C2,$BA,$BD,$C5,$C8,$C8,$C7,$C0,$B8,$B1,$B3,$BA,$B6,$BB,$C3,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8,$C8
TPTR0:
        FDB TWORLD0_0
        FDB TWORLD0_1
        FDB TWORLD0_2
        FDB TWORLD0_3
        FDB TWORLD0_4
        FDB TWORLD0_5
        FDB TWORLD0_6
        FDB TWORLD0_7
TWORLD0_0:
        FCB $20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44
TWORLD0_1:
        FCB $20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29
TWORLD0_2:
        FCB $20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A
TWORLD0_3:
        FCB $20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45
TWORLD0_4:
        FCB $21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46
TWORLD0_5:
        FCB $22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$53,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$23,$57,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47
TWORLD0_6:
        FCB $23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$54,$50,$20,$20,$20,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$24,$58,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$26,$2E,$36,$3E,$2A,$3E,$52,$20,$20,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48
TWORLD0_7:
        FCB $24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$20,$25,$2D,$35,$3D,$29,$3D,$51,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$55,$51,$20,$20,$20,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$2A,$32,$3A,$42,$48,$4E,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$56,$52,$20,$20,$20,$20,$23,$57,$20,$20,$20,$20,$20,$24,$58,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$27,$2F,$37,$3F,$45,$4B,$20,$20,$20,$20,$20,$20,$20,$20,$25,$4D,$20,$20,$20,$21,$29,$31,$39,$41,$47,$4D,$20,$20,$20,$20,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$20,$26,$4E,$20,$20,$20,$20,$20,$28,$30,$38,$40,$46,$4C,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$24,$2C,$34,$3C,$44,$4A,$50,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49,$4F,$20,$20,$20,$20,$20,$20,$20,$20,$23,$2B,$33,$3B,$43,$49
TPTR1:
        FDB TWORLD1_0
        FDB TWORLD1_1
        FDB TWORLD1_2
        FDB TWORLD1_3
        FDB TWORLD1_4
        FDB TWORLD1_5
        FDB TWORLD1_6
        FDB TWORLD1_7
TWORLD1_0:
        FCB $2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$68,$6E,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$2D,$5F,$63,$39,$71,$71,$71,$71,$71,$71,$71,$77,$5E,$62,$6A,$70,$71,$2E,$60,$64,$3A,$71,$71,$77,$5E,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$69,$6F,$71,$71,$77,$5E,$62,$6A,$70,$71,$71,$2D,$5F,$63,$39,$71,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$2E,$60,$64,$3A,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$72,$59,$61,$65,$6B,$71,$71,$71,$72,$59,$61,$65,$6B,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20
TWORLD1_1:
        FCB $2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$69,$6F,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$2E,$60,$64,$3A,$71,$71,$71,$71,$71,$71,$71,$2D,$5F,$63,$39,$71,$72,$59,$61,$65,$6B,$71,$71,$2D,$5F,$63,$39,$71,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$71,$77,$5E,$62,$6A,$70,$71,$71,$2D,$5F,$63,$39,$71,$71,$71,$2E,$60,$64,$3A,$71,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$72,$59,$61,$65,$6B,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$66,$6C,$71,$71,$71,$73,$5A,$20,$66,$6C,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20
TWORLD1_2:
        FCB $59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$71,$77,$5E,$62,$6A,$70,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$72,$59,$61,$65,$6B,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$64,$3A,$71,$73,$5A,$20,$66,$6C,$71,$71,$2E,$60,$64,$3A,$71,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$71,$2D,$5F,$63,$39,$71,$71,$71,$2E,$60,$64,$3A,$71,$71,$72,$59,$61,$65,$6B,$71,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$73,$5A,$20,$66,$6C,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$67,$6D,$71,$71,$71,$74,$5B,$20,$67,$6D,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20
TWORLD1_3:
        FCB $5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$71,$2D,$5F,$63,$39,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$73,$5A,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$72,$59,$61,$65,$6B,$71,$74,$5B,$20,$67,$6D,$71,$72,$59,$61,$65,$6B,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$64,$3A,$71,$71,$72,$59,$61,$65,$6B,$71,$71,$73,$5A,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$74,$5B,$20,$67,$6D,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$68,$6E,$71,$71,$71,$75,$5C,$20,$68,$6E,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20
TWORLD1_4:
        FCB $5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$64,$3A,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$74,$5B,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$66,$6C,$71,$75,$5C,$20,$68,$6E,$71,$73,$5A,$20,$66,$6C,$71,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$72,$59,$61,$65,$6B,$71,$71,$73,$5A,$20,$66,$6C,$71,$71,$74,$5B,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$75,$5C,$20,$68,$6E,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$69,$6F,$71,$71,$71,$76,$5D,$20,$69,$6F,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20
TWORLD1_5:
        FCB $5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$72,$59,$61,$65,$6B,$71,$71,$71,$71,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$75,$5C,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$67,$6D,$71,$76,$5D,$20,$69,$6F,$71,$74,$5B,$20,$67,$6D,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$66,$6C,$71,$71,$74,$5B,$20,$67,$6D,$71,$71,$75,$5C,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$76,$5D,$20,$69,$6F,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$77,$5E,$62,$6A,$70,$71,$71,$71,$77,$5E,$62,$6A,$70,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20
TWORLD1_6:
        FCB $5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$66,$6C,$71,$71,$71,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$76,$5D,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$68,$6E,$71,$77,$5E,$62,$6A,$70,$71,$75,$5C,$20,$68,$6E,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$67,$6D,$71,$71,$75,$5C,$20,$68,$6E,$71,$71,$76,$5D,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$2E,$60,$20,$20,$20,$20,$20,$68,$6E,$71,$71,$71,$71,$71,$77,$5E,$62,$6A,$70,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$2D,$5F,$63,$39,$71,$71,$71,$71,$2D,$5F,$63,$39,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20
TWORLD1_7:
        FCB $5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$71,$2D,$5F,$20,$20,$20,$20,$20,$67,$6D,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$67,$6D,$71,$71,$71,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$77,$5E,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$69,$6F,$71,$2D,$5F,$63,$39,$71,$71,$76,$5D,$20,$69,$6F,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$20,$20,$20,$20,$64,$3A,$71,$71,$71,$71,$71,$71,$71,$75,$5C,$20,$68,$6E,$71,$71,$76,$5D,$20,$69,$6F,$71,$71,$77,$5E,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$72,$59,$61,$20,$20,$20,$20,$20,$69,$6F,$71,$71,$71,$71,$71,$2D,$5F,$63,$39,$71,$74,$5B,$20,$20,$20,$20,$20,$63,$39,$71,$71,$71,$71,$71,$71,$71,$2E,$60,$64,$3A,$71,$71,$71,$71,$2E,$60,$64,$3A,$71,$71,$73,$5A,$20,$20,$20,$20,$20,$62,$6A,$70,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$77,$5E,$20,$20,$20,$20,$20,$66,$6C,$71,$71,$76,$5D,$20,$20,$20,$20,$20,$65,$6B,$71,$71,$71,$71,$71,$71,$76,$5D,$20,$20,$20,$20,$20
TERRGLYPHS:
        FCB $FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FC,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F8,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F0,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$E0,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$C1,$BE,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$83,$7D,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$07,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$0F,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$1F,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$3F,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FA,$FD,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EE,$F5,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BE,$DD,$EB,$F7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$7D,$BB,$D7,$EF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$77,$AF,$DF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$5F,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FA,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$F5,$EE,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$EB,$DD,$BE,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$D7,$BB,$7D,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$AF,$77,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$5F,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FA,$F7,$EF,$DF,$BF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$F5,$EE,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$EB,$DD,$BE,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$D7,$BB,$7D,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$AF,$77,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$5F,$EF,$F7,$FB,$FD,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FD,$FE,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$FB,$FC,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F7,$F8,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$EF,$F0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$DF,$E0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$BF,$C0,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$7F,$80,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$00,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$01,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$03,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$07,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$0F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$1F,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FF,$FE,$FD,$FB,$F7,$EF,$DF,$3F,$FF,$FF,$FF,$FF,$FF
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
RADBASE:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$41,$32,$8C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$81,$7C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$02,$81,$7C,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$83,$78,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$FB,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$20,$19,$C6,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$40,$A0,$1F,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$81,$7E,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$03,$F8,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$10,$28,$C7,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$04,$0A,$F1,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$F7,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$08,$94,$63,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$FF,$00
RADBUF:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
RADOLD:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
SHIPSHADOW:
        FCB $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
SHIPSHADOWEND:
BUFFER:
        FCB 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
TGRIDDELTA EQU $BFC0-TGRID0
        END START
