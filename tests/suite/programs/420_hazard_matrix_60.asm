; ==========================================================================
; Program 420: Hazard matrix 60
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFF8E3C  R2=FFFFFBCF  R3=FFFFFBCF  R4=E03  R5=FFFF8A0B  R6=900  R7=FFFF9553
;   SP=FFF  Flags(C N Z)=110  OUT(7): D4C6585D FFFF8E3C FFFFFBCF FFFFFBCF E03 FFFF8A0B FFFF9553
;   instructions executed: 287
; ==========================================================================
; Hazard matrix 60
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x5B07
        LDM  R2, 0x2547
        LDM  R3, 0xADC3
        LDM  R4, 0x9085
        LDM  R5, 0xEBAA
        LDM  R7, 0xDD36
        LDM  R0, 0x9499
        ADD  R7, R0, R1
        LDM  R0, 0
        SWAP R7, R2
        STD  R2, 0xB00(R0)
        STD  R7, 0xB01(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB02(R0)
        STD  R4, 0xB03(R0)
        LDM  R7, 0xFFFF
        MOV  R2, R7
        ADD  R3, R7, R2
        LDM  R3, 0x0
        JZ   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB04(R0)
        MOV  R5, R6
        ADD  R7, R1, R4
        STD  R1, 0x2(R5)
        MOV  R1, R2
        INC  R1
        STD  R1, 0xB05(R0)
        ADD  R1, R3, R5
        IADD R5, R2, 0xFDC2
        ADD  R5, R1, R5
        STD  R5, 0xB06(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB07(R0)
        SUB  R1, R3, R5
        JN   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB08(R0)
        SUB  R3, R2, R5
        MOV  R4, R3
        LDM  R4, 0xA291
        LDM  R7, 0x0
        JC   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB09(R0)
        LDM  R1, 0x8000
        LDM  R2, 0x284
        SUB  R4, R1, R2
        LDM  R4, 0x2B8F
        MOV  R2, R5
        MOV  R7, R4
        LDM  R1, 0x0
        JC   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB0A(R0)
        ADD  R5, R2, R4
        ADD  R4, R5, R4
        STD  R4, 0xB0B(R0)
        LDM  R4, 0x0
        LDM  R7, 0x603F
        NOT  R4
        JN   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB0C(R0)
        SHL  R2, 0x1
        MOV  R1, R5
        INT  1
        LDM  R2, 0x0
        JC   hz6
        LDM  R2, 0x77
hz6:
        STD  R2, 0xB0D(R0)
        IN   R2
        LDD  R3, 0x13(R6)
        LDD  R5, 0x1(R6)
        NOP
        STD  R1, 0x8(R2)
        LDM  R1, 0xB9F3
        CALL hz_add
        STD  R5, 0xB0E(R0)
        SWAP R5, R3
        LDM  R4, 0x6F4E
        AND  R1, R5, R3
        STD  R1, 0xB0F(R0)
        LDD  R7, 0xA81(R0)
        LDD  R2, 0x10(R6)
        SWAP R4, R7
        STD  R4, 0xB10(R0)
        STD  R7, 0xB11(R0)
        SHR  R1, 0x1C
        MOV  R5, R3
        AND  R5, R1, R3
        STD  R5, 0xB12(R0)
        SHR  R7, 0xC
        ADD  R3, R3, R3
        AND  R1, R7, R4
        STD  R1, 0xB13(R0)
        IADD R3, R5, 0xC692
        LDM  R7, 0x3F1
        LDM  R2, 0x0
        JN   hz7
        LDM  R2, 0x77
hz7:
        STD  R2, 0xB14(R0)
        LDM  R1, 0x1AD5
        CALL hz_add
        STD  R5, 0xB15(R0)
        MOV  R3, R2
        ADD  R5, R4, R1
        PUSH R3
        POP  R2
        STD  R2, 0xB16(R0)
        SHL  R2, 0x1C
        MOV  R1, R5
        SWAP R4, R2
        STD  R4, 0xB17(R0)
        STD  R2, 0xB18(R0)
        LDM  R1, 0x8000
        LDM  R3, 0x331F
        ADD  R1, R1, R3
        NOP
        LDM  R1, 0x0
        JC   hz8
        LDM  R1, 0x77
hz8:
        STD  R1, 0xB19(R0)
        IADD R4, R2, 0xCD10
        LDD  R7, 0xD(R6)
        LDM  R1, 0x6E1B
        LDD  R5, 0x1A(R6)
        INC  R4
        STD  R4, 0xB1A(R0)
        SHL  R1, 0x13
        IADD R2, R7, 0xBE78
        NOP
        LDD  R5, 0x8(R6)
        AND  R5, R7, R1
        STD  R5, 0xB1B(R0)
        MOV  R7, R4
        NOP
        IADD R2, R7, 0xB5CA
        STD  R2, 0xB1C(R0)
        SWAP R4, R7
        MOV  R2, R5
        MOV  R3, R2
        MOV  R1, R3
        OUT  R7
        SWAP R4, R3
        SUB  R7, R4, R2
        STD  R7, 0xB1D(R0)
        LDM  R0, 0x6FC2
        LDM  R7, 0x55AA
        NOP
        ADD  R4, R0, R5
        LDM  R0, 0
        SWAP R4, R7
        STD  R7, 0xB1E(R0)
        STD  R4, 0xB1F(R0)
        PUSH R2
        POP  R1
        NOP
        ADD  R4, R4, R5
        IADD R2, R1, 0x650E
        STD  R2, 0xB20(R0)
        LDM  R4, 0x93A
        IADD R3, R5, 0x23C2
        STD  R5, 0xB(R4)
        ADD  R3, R6, R0
        LDD  R5, 0xD(R3)
        STD  R5, 0xB21(R0)
        SUB  R4, R2, R3
        LDM  R5, 0xE07
        MOV  R3, R2
        MOV  R5, R3
        LDM  R1, 0x0
        JN   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB22(R0)
        IN   R7
        LDM  R1, 0xA674
        LDM  R3, 0xBFAF
        IADD R1, R1, 0xF8
        STD  R2, 0xA(R7)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB23(R0)
        STD  R4, 0xB24(R0)
        NOT  R1
        MOV  R4, R2
        ADD  R4, R3, R1
        STD  R4, 0xB25(R0)
        SWAP R7, R2
        ADD  R5, R4, R5
        ADD  R5, R5, R7
        NOP
        PUSH R2
        POP  R3
        STD  R3, 0xB26(R0)
        CMP  R4, R5
        LDM  R2, 0x5463
        JC   hz10
        LDM  R4, 0x77
hz10:
        STD  R4, 0xB27(R0)
        SUB  R4, R1, R2
        NOP
        LDM  R2, 0xA385
        MOV  R2, R4
        LDM  R7, 0x0
        JN   hz11
        LDM  R7, 0x77
hz11:
        STD  R7, 0xB28(R0)
        LDM  R1, 0x9123
        LDD  R7, 0xE(R6)
        LDD  R4, 0xB(R6)
        ADD  R7, R2, R4
        ADD  R7, R2, R1
        STD  R7, 0xB29(R0)
        LDM  R1, 0x8F34
        CALL hz_add
        STD  R5, 0xB2A(R0)
        NOT  R2
        NOP
        MOV  R3, R7
        MOV  R5, R3
        AND  R3, R2, R7
        STD  R3, 0xB2B(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB2C(R0)
        STD  R4, 0xB2D(R0)
        LDM  R1, 0x8E3C
        CALL hz_add
        STD  R5, 0xB2E(R0)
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
0xD4C68B4C
0x0000090D
0xEBC6D41E
0x00000913
0x93B10A19
0x0000093F
0x5D854B67
0x00000904
0xA48C0285
0x00000919
0xD7C4C437
0x0000091B
0x06C1B8AF
0x0000092D
0x3A92E98B
0x00000901
0x74B0C382
0x00000938
0x153D5F3C
0x00000917
0x2C24DD7C
0x00000922
0x2916F1F0
0x0000092F
0x959E26EC
0x00000932
0x1557671A
0x00000913
0x6BF6586A
0x0000090E
0xBAB3AE36
