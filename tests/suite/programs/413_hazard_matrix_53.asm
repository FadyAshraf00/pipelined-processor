; ==========================================================================
; Program 413: Hazard matrix 53
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFF9AF9  R2=6E5B  R3=FFFFEDED  R4=900  R5=FFFF9AF9  R6=900  R7=93C
;   SP=FFF  Flags(C N Z)=010  OUT(7): FFF FFFF9AF9 6E5B FFFFEDED 900 FFFF9AF9 93C
;   instructions executed: 310
; ==========================================================================
; Hazard matrix 53
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x60
        LDM  R2, 0x3C4
        LDM  R3, 0x638
        LDM  R4, 0xFF20
        LDM  R5, 0x78DC
        LDM  R7, 0x7121
        LDM  R1, 0x1B68
        STD  R1, 0x4(R6)
        SHR  R4, 0x14
        IADD R5, R3, 0xE055
        IADD R3, R3, 0xD583
        OUT  R4
        MOV  R2, R6
        SWAP R2, R4
        NOP
        LDM  R1, 0x4D66
        STD  R7, 0xE(R4)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB00(R0)
        STD  R4, 0xB01(R0)
        MOV  R4, R7
        MOV  R1, R7
        NOP
        ADD  R3, R1, R3
        ADD  R5, R5, R4
        STD  R5, 0xB02(R0)
        SHR  R4, 0xE
        MOV  R2, R3
        LDD  R1, 0x1C(R6)
        LDD  R1, 0xF(R6)
        SUB  R1, R5, R4
        STD  R1, 0xB03(R0)
        LDD  R3, 0xA90(R0)
        LDD  R1, 0x9(R3)
        STD  R1, 0xB04(R0)
        LDD  R1, 0xA91(R0)
        IADD R2, R5, 0xD136
        STD  R1, 0x2F(R6)
        IADD R1, R4, 0x3C59
        INT  0
        NOT  R1
        STD  R1, 0xB05(R0)
        MOV  R3, R7
        NOP
        NOP
        ADD  R7, R2, R2
        AND  R4, R3, R5
        STD  R4, 0xB06(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB07(R0)
        STD  R4, 0xB08(R0)
        LDM  R7, 0x0
        LDM  R4, 0xFC7
        ADD  R7, R7, R4
        MOV  R4, R2
        LDM  R4, 0x687A
        LDM  R5, 0x0
        JN   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB09(R0)
        SUB  R7, R3, R2
        IADD R3, R5, 0x509C
        LDM  R2, 0x9B0B
        NOT  R7
        STD  R7, 0xB0A(R0)
        SHL  R2, 0x1F
        INT  0
        JZ   hz2
        LDM  R3, 0x77
hz2:
        STD  R3, 0xB0B(R0)
        IN   R5
        LDM  R1, 0x930F
        STD  R2, 0x1(R5)
        ADD  R1, R4, R2
        PUSH R1
        POP  R3
        STD  R3, 0xB0C(R0)
        ADD  R1, R5, R4
        LDM  R5, 0xE7FB
        NOP
        NOP
        AND  R3, R1, R5
        STD  R3, 0xB0D(R0)
        LDM  R1, 0xE540
        CALL hz_add
        STD  R5, 0xB0E(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0F(R0)
        MOV  R2, R3
        SWAP R4, R2
        STD  R4, 0xB10(R0)
        STD  R2, 0xB11(R0)
        PUSH R5
        LDM  R4, 0x35E3
        MOV  R3, R5
        POP  R7
        ADD  R5, R2, R2
        IADD R3, R5, 0x9AF6
        NOT  R7
        STD  R7, 0xB12(R0)
        PUSH R1
        ADD  R7, R1, R1
        MOV  R7, R4
        POP  R5
        NOP
        LDM  R4, 0x284C
        PUSH R5
        POP  R4
        STD  R4, 0xB13(R0)
        SUB  R3, R4, R1
        CMP  R3, R7
        LDM  R2, 0x0
        JC   hz3
        LDM  R2, 0x1
hz3:
        STD  R2, 0xB14(R0)
        ADD  R1, R6, R0
        LDM  R7, 0xFF2F
        IADD R4, R2, 0x2AA7
        LDD  R3, 0x19(R6)
        LDD  R5, 0x0(R1)
        STD  R5, 0xB15(R0)
        IN   R2
        LDD  R3, 0x16(R6)
        LDM  R1, 0x2AD6
        IADD R5, R2, 0x7290
        STD  R5, 0xB16(R0)
        MOV  R3, R6
        STD  R7, 0x8(R3)
        LDM  R1, 0x8000
        MOV  R3, R1
        SHR  R1, 0xB
        MOV  R4, R2
        LDM  R3, 0xFC0
        MOV  R3, R2
        INT  1
        JC   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB17(R0)
        IADD R4, R2, 0xB628
        MOV  R2, R3
        CMP  R4, R2
        LDM  R1, 0x0
        JN   hz5
        LDM  R1, 0x1
hz5:
        STD  R1, 0xB18(R0)
        NOT  R1
        LDM  R1, 0x5070
        MOV  R1, R4
        MOV  R3, R4
        JN   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB19(R0)
        SWAP R3, R7
        SUB  R4, R3, R2
        STD  R4, 0xB1A(R0)
        SWAP R5, R7
        IADD R1, R1, 0x72A3
        SUB  R4, R5, R4
        STD  R4, 0xB1B(R0)
        INC  R4
        LDD  R3, 0x8(R6)
        ADD  R5, R5, R3
        NOP
        SUB  R2, R2, R4
        STD  R2, 0xB1C(R0)
        PUSH R2
        LDM  R5, 0xC393
        POP  R1
        NOP
        IADD R7, R5, 0x4BEF
        LDM  R4, 0x50C5
        SHR  R1, 0x2
        STD  R1, 0xB1D(R0)
        IN   R4
        LDD  R7, 0xD(R6)
        NOP
        CMP  R7, R4
        LDM  R2, 0x0
        JZ   hz7
        LDM  R2, 0x1
hz7:
        STD  R2, 0xB1E(R0)
        LDM  R0, 0x2DB6
        ADD  R3, R4, R0
        LDM  R0, 0
        ADD  R5, R5, R1
        IADD R1, R2, 0x7C80
        CMP  R5, R3
        LDM  R7, 0x0
        JC   hz8
        LDM  R7, 0x1
hz8:
        STD  R7, 0xB1F(R0)
        SHL  R7, 0x1D
        ADD  R4, R2, R2
        CMP  R2, R7
        LDM  R4, 0x0
        JC   hz9
        LDM  R4, 0x1
hz9:
        STD  R4, 0xB20(R0)
        IN   R2
        IADD R5, R2, 0x9A69
        STD  R5, 0xB21(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB22(R0)
        STD  R4, 0xB23(R0)
        MOV  R1, R2
        IADD R3, R4, 0xEFC6
        ADD  R4, R3, R1
        STD  R4, 0xB24(R0)
        MOV  R1, R6
        LDD  R5, 0x1A(R6)
        ADD  R5, R3, R2
        ADD  R7, R2, R7
        LDD  R2, 0x2(R1)
        STD  R2, 0xB25(R0)
        LDD  R1, 0xA87(R0)
        LDM  R3, 0xEDED
        LDM  R7, 0xF225
        ADD  R5, R3, R5
        ADD  R7, R1, R7
        STD  R7, 0xB26(R0)
        LDD  R4, 0xA90(R0)
        LDD  R5, 0x1F(R6)
        LDD  R2, 0x1B(R6)
        LDD  R1, 0xE(R4)
        STD  R1, 0xB27(R0)
        ADD  R1, R2, R4
        NOP
        MOV  R7, R2
        LDM  R2, 0x6E5B
        SWAP R1, R7
        STD  R7, 0xB28(R0)
        STD  R1, 0xB29(R0)
        ADD  R4, R6, R0
        NOP
        STD  R7, 0x0(R4)
        IADD R1, R3, 0xAD0C
        ADD  R5, R1, R5
        STD  R5, 0xB2A(R0)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        OUT  R7
        HLT

hz_add: ADD  R5, R1, R2
        RET
hz_ld:  LDD  R7, 0x5(R6)
        RET
hz_nest: PUSH R1
        LDM  R1, 0x1234
        CALL hz_add
        POP  R1
        MOV  R4, R5
        RET

; ---- hardware interrupt handler (M[1]): counts in M[EF0], leaves no trace
; (every handler saves R0 and zeroes it: the program may be between a
;  write to R0 and the LDM R0, 0 that restores the zero base)
.ORG 600
hw_isr: PUSH R0
        LDM  R0, 0
        PUSH R1
        LDD  R1, 0xEF0(R0)
        INC  R1
        STD  R1, 0xEF0(R0)
        POP  R1
        POP  R0
        RTI
; ---- INT 0 handler: counts in M[EF1], changes flags (RTI restores them)
.ORG 640
int0_isr: PUSH R0
        LDM  R0, 0
        PUSH R2
        LDD  R2, 0xEF1(R0)
        IADD R2, R2, 0x1
        STD  R2, 0xEF1(R0)
        CMP  R2, R2
        POP  R2
        POP  R0
        RTI
; ---- INT 1 handler: counts in M[EF2], sets N and C (RTI restores them)
.ORG 680
int1_isr: PUSH R0
        LDM  R0, 0
        PUSH R3
        PUSH R4
        LDD  R3, 0xEF2(R0)
        INC  R3
        STD  R3, 0xEF2(R0)
        LDM  R4, 0xFFFF
        ADD  R4, R4, R4
        POP  R4
        POP  R3
        POP  R0
        RTI

; ---- data
.ORG A80
0x00000919
0xBA252E27
0x00000918
0xBC9BEFEB
0x00000930
0xB41BCA3E
0x00000921
0x55533FA6
0x00000915
0x641747BE
0x00000924
0xAD1AFB29
0x00000909
0x6D9CEDF2
0x00000935
0xC2064B1C
0x0000093C
0x477D06DB
0x00000903
0xCBBC4F72
0x0000093C
0xA3B2F15A
0x0000090F
0x5E5187D4
0x0000090E
0xF0FBC341
0x00000931
0x6AA7A78B
0x00000911
0xD29453EB
0x00000932
0x0DAF5B18
