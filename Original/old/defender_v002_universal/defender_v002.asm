; Defender graphics test V0.02; direct Pegasus hardware, based on supplied SI source.
        ORG $B000
        SETDP $B0
        JMP >START
XP:
        FCB $64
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
        LDA #$64
        STA <XP
        LDA #$64
        STA <YP
        LDA #$00
        STA <FACE
        LDA #$00
        STA <PHASE
        LDA #$00
        STA <OLDVALID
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
        STA $E3FF
        INCB
        CMPB #$10
        BNE BLANK
MAIN:
        JSR >READKEYS
        JSR >MOVE
        JSR >RENDER
        INC <PHASE
        JSR >DELAY
        BRA MAIN
READKEYS:
        CLRB
        LDA #$BF
        STA $E600
        LDA #$0A
        STA $E602
        LDA $E602
        BITA #$20
        BNE K0
        ORB #$01
K0:
        LDA #$7F
        STA $E600
        LDA #$0A
        STA $E602
        LDA $E602
        BITA #$20
        BNE K1
        ORB #$02
K1:
        LDA #$F7
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$80
        BNE K2
        ORB #$04
K2:
        LDA #$DF
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$80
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
        ORB #$10
K4:
        LDA #$DF
        STA $E600
        LDA #$02
        STA $E602
        LDA $E602
        BITA #$20
        BNE K5
        ORB #$10
K5:
        STB <KEYS
        RTS
MOVE:
        LDA <KEYS
        BITA #$01
        BEQ MV0
        LDA #$00
        STA <FACE
        LDA <XP
        CMPA #$09
        BEQ MV0
        DEC <XP
MV0:
        LDA <KEYS
        BITA #$02
        BEQ MV1
        LDA #$01
        STA <FACE
        LDA <XP
        CMPA #$DF
        BEQ MV1
        INC <XP
MV1:
        LDA <KEYS
        BITA #$04
        BEQ MV2
        LDA <YP
        CMPA #$00
        BEQ MV2
        DEC <YP
MV2:
        LDA <KEYS
        BITA #$08
        BEQ MV3
        LDA <YP
        CMPA #$E0
        BEQ MV3
        INC <YP
MV3:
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
        TST <OLDVALID
        BEQ NOOLD
        LDX <OLD
        LDA #$20
        JSR >FILL8
NOOLD:
        LDX #BUFFER
        STX <BUFFPTR
        LDA #$01
        STA <COLCNT
UPLOAD:
        LDA <COLCNT
        STA $BFFF
        LDY <BUFFPTR
        CLRB
UPROW:
        TFR B,A
        COMA
        STA $E600
        LDA ,Y
        COMA
        STA $E3FF
        LEAY 4,Y
        INCB
        CMPB #$10
        BNE UPROW
        LDX <BUFFPTR
        LEAX 1,X
        LDA <COLCNT
        CMPA #$04
        BNE UPNEXT
        LEAX 60,X
UPNEXT:
        STX <BUFFPTR
        INC <COLCNT
        LDA <COLCNT
        CMPA #$09
        BNE UPLOAD
        LDA #$20
        STA $BFFF
        LDA #$FF
        STA $E600
        LDX <NEW
        STX <OLD
        LDA #$01
        STA <OLDVALID
        STA ,X
        INCA
        STA 1,X
        INCA
        STA 2,X
        INCA
        STA 3,X
        INCA
        STA 32,X
        INCA
        STA 33,X
        INCA
        STA 34,X
        INCA
        STA 35,X
        RTS
FILL8:
        STA ,X
        STA 1,X
        STA 2,X
        STA 3,X
        STA 32,X
        STA 33,X
        STA 34,X
        STA 35,X
        RTS
DELAY:
        LDY #$0800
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
BUFFER:
        FCB 0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
        END START
