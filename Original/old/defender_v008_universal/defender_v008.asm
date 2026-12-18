; Defender graphics test V0.08; direct Pegasus hardware, based on supplied SI source.
        ORG $B000
        SETDP $B0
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
        FCB $00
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
        FCB $00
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
        FCB $28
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
        FCB $00
ETY:
        FCB $00
START:
        LDA #$B0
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
        LDA #$00
        STA <CAM
        LDA #$FF
        STA <LASTCAM
        LDA #$00
        STA <LASACTIVE
        LDA #$00
        STA <CARRY
        LDA #$28
        STA <EX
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
        JSR >TERRINIT
MAIN:
        JSR >READKEYS
        JSR >MOVE
        JSR >PICKUP
        JSR >LASERASE
        JSR >EERASE
        JSR >ESTEP
        JSR >RENDER
        JSR >LASER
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
        SUBA #$02
        CMPA #$10
        BHS VSTORE0
        LDA #$10
VSTORE0:
        STA <YP
V0:
        LDA <KEYS
        BITA #$08
        BEQ V1
        LDA <YP
        ADDA #$02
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
        ADDA <CAM
        STA <CAM
        RTS
TERRINIT:
        LDX #TERRGLYPHS
        LDA #$21
        STA <TCODE
TINIT0:
        LDA <TCODE
        STA $BE00
        LDA ,X+
        TFR A,B
        ANDA #$0F
        INCA
        STA <TEND
        LSRB
        LSRB
        LSRB
        LSRB
        STB <TSTART
        ADDB <TEND
        STB <TEND
        CLRB
TINIT1:
        TFR B,A
        COMA
        STA $E600
        CLRA
        CMPB <TSTART
        BLO TINITPUT
        CMPB <TEND
        BHS TINITPUT
        LDA ,X+
TINITPUT:
        COMA
        STA $E200
        INCB
        CMPB #$10
        BNE TINIT1
        INC <TCODE
        LDA <TCODE
        CMPA #$78
        BNE TINIT0
        LDA #$20
        STA $BE00
        LDA #$FF
        STA $E600
        RTS
TERRDRAW:
        LDX #$BFC0
        LDY #TERRMAP0
        LDB <CAM
        ANDB #$7F
TDLOOP0:
        LDA B,Y
        STA ,X+
        ADDB #$08
        ANDB #$7F
        CMPX #$BFE0
        BNE TDLOOP0
        LDX #$BFE0
        LDY #TERRMAP1
        LDB <CAM
        ANDB #$7F
TDLOOP1:
        LDA B,Y
        STA ,X+
        ADDB #$08
        ANDB #$7F
        CMPX #$C000
        BNE TDLOOP1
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
        JSR >HUMANS
        JSR >EDRAW
        LDX #BUFFER
        LDB #$80
        CLRA
BUFCLR:
        STA ,X+
        DECB
        BNE BUFCLR
        LDY #BUFFER
        LDB <VSHIFT
        ASLB
        ASLB
        LEAY B,Y
        LDX #HULL_L
        TST <FACE
        BEQ HULL_OK
        LDX #HULL_R
HULL_OK:
        STX <PTR
        LDX #IDLE_L
        TST <FACE
        BEQ EXLEFT
        LDX #IDLE_R
EXLEFT:
        LDA <KEYS
        BITA #$10
        BEQ EXBASE
        LEAX 72,X
EXBASE:
        LDA <PHASE
        ANDA #$03
        LDB #$12
        MUL
        LEAX D,X
        STX <EXTPTR
        LDA #$06
        STA <ROWCNT
COMPOSE:
        LDX <PTR
        LDA ,X+
        STA <S0
        LDA ,X+
        STA <S1
        LDA ,X+
        STA <S2
        STX <PTR
        LDX <EXTPTR
        LDA ,X+
        ORA <S0
        STA <S0
        LDA ,X+
        ORA <S1
        STA <S1
        LDA ,X+
        ORA <S2
        STA <S2
        STX <EXTPTR
        CLR <S3
        LDB <SHIFT
        BEQ SHIFTOK
SHIFTL:
        LSR <S0
        ROR <S1
        ROR <S2
        ROR <S3
        DECB
        BNE SHIFTL
SHIFTOK:
        LDA <S0
        STA ,Y+
        LDA <S1
        STA ,Y+
        LDA <S2
        STA ,Y+
        LDA <S3
        STA ,Y+
        DEC <ROWCNT
        BNE COMPOSE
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
        TFR B,A
        COMA
        STA $E600
        LDA ,Y
        COMA
        STA $2400,X
        LEAY 4,Y
        INCB
        CMPB #$10
        BNE UPROW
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
        ADDA #$02
        BRA LASBOUND
LASLEFT:
        SUBA #$02
LASBOUND:
        CMPA #$1C
        BHI LASEND
        STA <LASCOL
        BRA LASDRAW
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
        JSR >EHIT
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
        LDX #BUFFER
        LDB #$40
        CLRA
LBUFCLR:
        STA ,X+
        DECB
        BNE LBUFCLR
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
        BNE PICKDONE
        LDA <YP
        CMPA #$EC
        BLO PICKDONE
        LDA <XP
        ADDA <CAM
        ADDA #$07
        SUBA #$71
        ADDA #$08
        CMPA #$10
        BLS PICK1
        SUBA #$40
        CMPA #$10
        BHI PICKDONE
        LDA <YP
        CMPA #$F2
        BLO PICKDONE
        LDA #$02
        BRA PICKSET
PICK1:
        LDA #$01
PICKSET:
        JSR >HAVAILABLE
        BEQ PICKDONE
        STA <CARRY
PICKDONE:
        RTS
HUMANS:
        LDA #$01
        STA <HID
        LDA #$0D
        STA <HCODE
        LDA #$70
        STA <HX
        LDA #$08
        STA <HYOFF
        JSR >HUMONE
        LDA #$02
        STA <HID
        LDA #$0F
        STA <HCODE
        LDA #$B0
        STA <HX
        LDA #$20
        STA <HYOFF
        JSR >HUMONE
        RTS
HUMONE:
        LDA <HID
        JSR >HAVAILABLE
        BNE HUMVISIBLE
        RTS
HUMVISIBLE:
        LDA <HX
        SUBA <CAM
        STA <HX
        LDX #BUFFER
        LDB #$40
        CLRA
HCLR:
        STA ,X+
        DECB
        BNE HCLR
        LDY #BUFFER
        LDB <HYOFF
        LEAY B,Y
        LDB <HX
        ANDB #$07
        JSR >HUMARTDRAW
        LDX #$BFE0
        LDB <HX
        LSRB
        LSRB
        LSRB
        ABX
        STX <CELL
        LDY #BUFFER
        LDA <HCODE
        STA <COLCNT
        JSR >UPLOADONE
        LDX <CELL
        LEAX 1,X
        CMPX #$C000
        BNE HWRAP
        LDX #$BFE0
HWRAP:
        LDY #BUFFER
        LEAY 1,Y
        INC <COLCNT
        JSR >UPLOADONE
HUMDONE:
        RTS
HUMARTDRAW:
        LDX #HUMART
ART8:
        TFR B,A
        ANDB #$07
        STB <HSHIFT
        LSRA
        LSRA
        LSRA
        LEAY A,Y
        LDA #$08
        STA <HROW
HARTROW:
        LDA ,X+
        CLRB
        PSHS A
        LDA <HSHIFT
        STA <SCAN
        PULS A
        TST <SCAN
        BEQ HARTPUT
HARTSHIFT:
        LSRA
        RORB
        DEC <SCAN
        BNE HARTSHIFT
HARTPUT:
        STD ,Y
        LEAY 4,Y
        DEC <HROW
        BNE HARTROW
        RTS
HUMART:
        FCB $C0,$40,$60,$E0,$E0,$C0,$C0,$C0
HAVAILABLE:
        CMPA <CARRY
        BEQ HAVNO
        CMPA <EABDUCT
        BEQ HAVNO
        CMPA #$01
        BNE HAV2
        TST <H1LOST
        BNE HAVNO
        BRA HAVYES
HAV2:
        TST <H2LOST
        BNE HAVNO
HAVYES:
        CMPA #$00
        RTS
HAVNO:
        CLRA
        RTS
ESTEP:
        TST <EWAIT
        BEQ EFLY
        CLR <EABDUCT
        DEC <EWAIT
        BNE ESTEND
        LDA #$30
        STA <EY
        CLR <ETARGET
ESTEND:
        RTS
EFLY:
        TST <EABDUCT
        BEQ ESELECT
        JMP >ELIFT
ESELECT:
        LDA <ETARGET
        BEQ ENEWT
        JSR >HAVAILABLE
        BNE ETSET
ENEWT:
        LDA #$01
        JSR >HAVAILABLE
        BNE ETSET
        LDA #$02
        JSR >HAVAILABLE
        BNE ETSET
        CLR <ETARGET
        LDA <PHASE
        BITA #$01
        BNE ESTEND
        INC <EX
        RTS
ETSET:
        STA <ETARGET
        CMPA #$01
        BNE ET2
        LDA #$6D
        LDB #$EB
        BRA ETPOS
ET2:
        LDA #$AD
        LDB #$F1
ETPOS:
        STA <ETX
        STB <ETY
        SUBA <EX
        BEQ EDESC
        PSHS A
        LDA <PHASE
        BITA #$01
        BNE ENOMOVE
        PULS A
        CMPA #$80
        BHS EXLEFTSTEP
        INC <EX
        BRA ECRUISE
EXLEFTSTEP:
        DEC <EX
        BRA ECRUISE
ENOMOVE:
        PULS A
ECRUISE:
        LDA <PHASE
        BITA #$03
        BNE EEND
        LDA #$B4
        BRA EVSTEP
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
EGRAB:
        LDA <ETARGET
        STA <EABDUCT
        RTS
ELIFT:
        LDA <PHASE
        BITA #$01
        BNE ELEND
        DEC <EY
        LDA <EY
        CMPA #$18
        BHI ELEND
        LDA <EABDUCT
        CMPA #$01
        BNE ELOST2
        INC <H1LOST
        BRA EESC
ELOST2:
        INC <H2LOST
EESC:
        CLR <EABDUCT
        CLR <ETARGET
        LDA #$40
        STA <EWAIT
ELEND:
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
        LDA <EX
        SUBA <CAM
        STA <ESX
        LDX #BUFFER
        LDB #$80
        CLRA
ECLR:
        STA ,X+
        DECB
        BNE ECLR
        LDY #BUFFER
        LDB <EY
        ANDB #$0F
        ASLB
        ASLB
        LEAY B,Y
        LDB <ESX
        ANDB #$07
        LDX #EART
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
        JSR >UPLOADONE
        INC <COLCNT
        LDX <EROW
        JSR >ENEXT
        LDY #BUFFER+1
        JSR >UPLOADONE
        INC <COLCNT
        LDX <EOLD
        CMPX #$BFE0
        BHS EDEND
        LEAX 32,X
        STX <EROW
        LDX <EROW
        LDY #BUFFER+64
        JSR >UPLOADONE
        INC <COLCNT
        LDX <EROW
        JSR >ENEXT
        LDY #BUFFER+65
        JSR >UPLOADONE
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
        ASLA
        ASLA
        ASLA
        PSHS A
        LDA <ESX
        SUBA ,S+
        ADDA #$08
        CMPA #$28
        BHS EHEND
        LDA #$40
        STA <EWAIT
        CLR <ETARGET
        CLR <LASACTIVE
EHEND:
        RTS
EARTDRAW:
        STB <HSHIFT
        LDA #$07
        STA <HROW
EAROW:
        LDA ,X+
        LDB ,X+
        PSHS A
        LDA <HSHIFT
        STA <SCAN
        PULS A
        TST <SCAN
        BEQ EAPUT
EASHIFT:
        LSRA
        RORB
        DEC <SCAN
        BNE EASHIFT
EAPUT:
        STD ,Y
        LEAY 4,Y
        DEC <HROW
        BNE EAROW
        RTS
EART:
        FCB $3E,$00,$6B,$00,$6B,$00,$3E,$00,$2A,$00,$49,$00,$88,$80
DELAY:
        LDY #$0400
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
TERRMAP0:
        FCB $20,$20,$20,$20,$21,$22,$23,$24,$25,$26,$27,$28,$29,$2A,$2B,$2C,$2D,$2E,$2F,$30,$31,$32,$33,$34,$35,$36,$37,$38,$39,$3A,$3B,$3C,$3D,$3E,$3F,$40,$41,$42,$43,$44,$29,$2A,$45,$46,$47,$48,$49,$4A,$3D,$3E,$4B,$4C,$4D,$4E,$4F,$50,$51,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$21,$22,$23,$24,$25,$26,$53,$54,$55,$56,$57,$58,$4D,$4E,$4F,$50,$51,$52,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
TERRMAP1:
        FCB $2D,$2E,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$39,$3A,$6B,$6C,$6D,$6E,$6F,$70,$71,$71,$72,$73,$74,$75,$76,$77,$2D,$2E,$59,$5A,$5B,$5C,$5D,$5E,$5F,$60,$61,$20,$20,$20,$20,$62,$63,$64,$65,$66,$67,$68,$69,$6A,$39,$3A,$6B,$6C,$6D,$6E,$6F,$70,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$71,$72,$73,$74,$75,$76,$77
TERRGLYPHS:
        FCB $F0,$01,$E1,$01,$02,$D2,$01,$02,$04,$C3,$01,$02,$04,$08,$B4,$01,$02,$04,$08,$10,$A5,$01,$02,$04,$08,$10,$20,$96,$01,$02,$04,$08,$10,$20,$40,$87,$01,$02,$04,$08,$10,$20,$40,$80,$77,$01,$02,$04,$08,$10,$20,$40,$80,$67,$01,$02,$04,$08,$10,$20,$40,$80,$57,$01,$02,$04,$08,$10,$20,$40,$80,$47,$01,$02,$04,$08,$10,$20,$40,$80,$37,$01,$02,$04,$08,$10,$20,$40,$80,$27,$01,$02,$04,$08,$10,$20,$40,$80,$26,$03,$04,$08,$10,$20,$40,$80,$25,$07,$08,$10,$20,$40,$80,$24,$0F,$10,$20,$40,$80,$23,$1F,$20,$40,$80,$22,$3E,$41,$80,$22,$7C,$82,$01,$23,$F8,$04,$02,$01,$24,$F0,$08,$04,$02,$01,$25,$E0,$10,$08,$04,$02,$01,$26,$C0,$20,$10,$08,$04,$02,$01,$27,$80,$40,$20,$10,$08,$04,$02,$01,$37,$80,$40,$20,$10,$08,$04,$02,$01,$47,$80,$40,$20,$10,$08,$04,$02,$01,$57,$80,$40,$20,$10,$08,$04,$02,$01,$67,$80,$40,$20,$10,$08,$04,$02,$01,$77,$80,$40,$20,$10,$08,$04,$02,$01,$86,$80,$40,$20,$10,$08,$05,$02,$95,$80,$40,$20,$11,$0A,$04,$A4,$80,$41,$22,$14,$08,$A4,$01,$82,$44,$28,$10,$95,$01,$02,$04,$88,$50,$20,$86,$01,$02,$04,$08,$10,$A0,$40,$66,$02,$05,$08,$10,$20,$40,$80,$65,$04,$0A,$11,$20,$40,$80,$64,$08,$14,$22,$41,$80,$64,$10,$28,$44,$82,$01,$65,$20,$50,$88,$04,$02,$01,$66,$40,$A0,$10,$08,$04,$02,$01,$87,$80,$40,$20,$10,$08,$04,$02,$01,$96,$80,$40,$20,$10,$08,$04,$02,$A5,$80,$40,$20,$10,$08,$04,$B4,$80,$40,$20,$10,$08,$C3,$80,$40,$20,$10,$D2,$80,$40,$20,$E1,$80,$40,$F0,$80,$A5,$02,$05,$08,$10,$20,$40,$A5,$04,$0A,$11,$20,$40,$80,$A4,$08,$14,$22,$41,$80,$A4,$10,$28,$44,$82,$01,$A5,$20,$50,$88,$04,$02,$01,$A5,$40,$A0,$10,$08,$04,$02,$17,$01,$02,$04,$08,$10,$20,$40,$80,$07,$01,$02,$04,$08,$10,$20,$40,$80,$06,$02,$04,$08,$10,$20,$40,$80,$05,$04,$08,$10,$20,$40,$80,$04,$08,$10,$20,$40,$80,$03,$10,$20,$40,$80,$02,$20,$40,$80,$01,$40,$80,$00,$80,$00,$01,$01,$02,$01,$02,$04,$02,$01,$03,$08,$04,$02,$01,$04,$10,$08,$04,$02,$01,$05,$20,$10,$08,$04,$02,$01,$06,$40,$20,$10,$08,$04,$02,$01,$07,$80,$40,$20,$10,$08,$04,$02,$01,$17,$80,$40,$20,$10,$08,$04,$02,$01,$46,$80,$40,$20,$10,$08,$04,$03,$55,$80,$40,$20,$10,$08,$07,$64,$80,$40,$20,$10,$0F,$73,$80,$40,$20,$1F,$82,$80,$40,$3F,$91,$80,$7F,$A0,$FF,$91,$01,$FE,$82,$01,$02,$FC,$73,$01,$02,$04,$F8,$64,$01,$02,$04,$08,$F0,$55,$01,$02,$04,$08,$10,$E0,$46,$01,$02,$04,$08,$10,$20,$C0
BUFFER:
        FCB 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
        END START
