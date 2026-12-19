; ==========================================================================
; Program 381: Hazard matrix 21
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=900  R2=FFFFB7D6  R3=1C71  R4=21BE  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(9): FFFFAF10 AC1B6E25 1C71 900 FFFFB7D6 1C71 21BE 0 0
;   instructions executed: 276
; ==========================================================================
; Hazard matrix 21
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xD05F
        LDM  R2, 0xF33F
        LDM  R3, 0xC6F9
        LDM  R4, 0x3846
        LDM  R5, 0xEDDE
        LDM  R7, 0x876
        SETC
        NOP
        MOV  R4, R7
        JZ   hz1
        LDM  R2, 0x77
hz1:
        STD  R2, 0xB00(R0)
        SHR  R4, 0xB
        ADD  R1, R3, R7
        ADD  R3, R7, R4
        STD  R3, 0xB01(R0)
        MOV  R2, R6
        LDD  R5, 0x9(R6)
        MOV  R5, R1
        STD  R1, 0xF(R2)
        SWAP R7, R3
        SWAP R4, R7
        STD  R4, 0xB02(R0)
        STD  R7, 0xB03(R0)
        IADD R3, R6, 0x0
        LDD  R4, 0x17(R6)
        LDD  R7, 0x5(R3)
        STD  R7, 0xB04(R0)
        LDM  R3, 0xAF10
        INT  0
        OUT  R3
        IADD R1, R3, 0xB1CD
        LDD  R5, 0xC(R6)
        MOV  R3, R5
        LDM  R7, 0x8242
        ADD  R2, R3, R1
        STD  R2, 0xB05(R0)
        LDD  R7, 0xA9B(R0)
        INT  1
        CMP  R7, R2
        LDM  R7, 0x0
        JC   hz2
        LDM  R7, 0x1
hz2:
        STD  R7, 0xB06(R0)
        SWAP R1, R7
        MOV  R3, R5
        LDD  R3, 0xF(R6)
        AND  R4, R1, R4
        STD  R4, 0xB07(R0)
        LDD  R2, 0xA9D(R0)
        MOV  R7, R4
        IADD R1, R2, 0x9737
        STD  R1, 0xB08(R0)
        SWAP R1, R4
        ADD  R5, R7, R1
        STD  R5, 0xB09(R0)
        MOV  R5, R7
        LDM  R4, 0x50BE
        IADD R3, R7, 0x1393
        SUB  R3, R5, R3
        STD  R3, 0xB0A(R0)
        IADD R7, R2, 0x2AB2
        CMP  R7, R5
        LDM  R5, 0x0
        JC   hz3
        LDM  R5, 0x1
hz3:
        STD  R5, 0xB0B(R0)
        LDM  R1, 0x1B9F
        SHL  R1, 0x1
        STD  R1, 0xB0C(R0)
        IADD R1, R7, 0xC50D
        LDD  R4, 0x5(R6)
        SHR  R1, 0x12
        STD  R1, 0xB0D(R0)
        LDD  R0, 0xA97(R0)
        ADD  R2, R0, R5
        LDM  R0, 0
        LDD  R1, 0x6(R6)
        IADD R3, R7, 0x916A
        NOP
        INC  R2
        STD  R2, 0xB0E(R0)
        SHL  R7, 0xC
        MOV  R1, R5
        INT  0
        LDM  R4, 0x0
        JC   hz4
        LDM  R4, 0x77
hz4:
        STD  R4, 0xB0F(R0)
        SUB  R2, R7, R7
        STD  R2, 0x23(R6)
        SHL  R7, 0x14
        NOP
        MOV  R5, R1
        JC   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB10(R0)
        IADD R1, R5, 0xC1DD
        LDM  R5, 0xDD23
        ADD  R4, R7, R4
        IADD R7, R5, 0xAA1F
        ADD  R7, R2, R1
        STD  R7, 0xB11(R0)
        LDM  R3, 0x932
        MOV  R5, R7
        LDD  R7, 0x14(R6)
        ADD  R4, R1, R4
        LDD  R1, 0x6(R3)
        STD  R1, 0xB12(R0)
        LDD  R1, 0xA9F(R0)
        OUT  R1
        IADD R2, R5, 0x3C6F
        LDM  R3, 0xD703
        STD  R2, 0x3E(R6)
        SHR  R3, 0x1B
        JC   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB13(R0)
        IADD R1, R4, 0x8D08
        NOP
        ADD  R2, R2, R2
        NOP
        ADD  R2, R7, R1
        STD  R2, 0xB14(R0)
        PUSH R3
        IADD R1, R3, 0x2B52
        IADD R7, R4, 0xA9A9
        POP  R2
        IADD R7, R5, 0x9423
        SHR  R2, 0xB
        STD  R2, 0xB15(R0)
        INC  R1
        MOV  R5, R4
        SWAP R3, R1
        STD  R3, 0xB16(R0)
        STD  R1, 0xB17(R0)
        SUB  R5, R1, R4
        LDD  R4, 0x12(R6)
        NOP
        SUB  R3, R2, R5
        STD  R3, 0xB18(R0)
        NOT  R3
        IADD R7, R3, 0x674A
        STD  R7, 0xB19(R0)
        SHR  R1, 0x5
        LDM  R2, 0xA548
        SWAP R2, R1
        STD  R2, 0xB1A(R0)
        STD  R1, 0xB1B(R0)
        SETC
        NOP
        JZ   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB1C(R0)
        PUSH R1
        IADD R2, R1, 0x2682
        POP  R7
        NOP
        MOV  R3, R1
        IADD R5, R1, 0x63D
        AND  R3, R4, R7
        STD  R3, 0xB1D(R0)
        NOT  R5
        NOP
        IADD R2, R4, 0xAED6
        AND  R3, R1, R5
        STD  R3, 0xB1E(R0)
        NOT  R7
        JZ   hz8
        LDM  R4, 0x77
hz8:
        STD  R4, 0xB1F(R0)
        LDD  R3, 0xA8D(R0)
        SUB  R4, R3, R5
        STD  R4, 0xB20(R0)
        INC  R3
        MOV  R1, R7
        ADD  R5, R1, R3
        STD  R5, 0xB21(R0)
        PUSH R6
        LDM  R4, 0x8F78
        POP  R7
        STD  R1, 0x1(R7)
        SUB  R1, R2, R4
        ADD  R2, R7, R2
        MOV  R5, R1
        STD  R5, 0xB22(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB23(R0)
        ADD  R5, R1, R4
        LDM  R7, 0x26A8
        ADD  R1, R7, R2
        SHR  R5, 0x7
        STD  R5, 0xB24(R0)
        LDM  R5, 0x21BE
        INT  1
        SUB  R3, R5, R7
        STD  R3, 0xB25(R0)
        SWAP R3, R4
        INT  0
        SWAP R4, R5
        STD  R5, 0xB26(R0)
        STD  R4, 0xB27(R0)
        IADD R3, R2, 0x649B
        OUT  R3
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB28(R0)
        PUSH R6
        POP  R1
        LDD  R5, 0xE(R1)
        STD  R5, 0xB29(R0)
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
0x00000936
0x0B089179
0x0000092A
0x2165A9D3
0x0000092E
0x3BD57D7C
0x0000090F
0x9AFC689D
0x00000905
0x824BF8DD
0x00000901
0x84C0FA74
0x0000093B
0x89F336BF
0x00000940
0x71E0CA4C
0x00000932
0xA63C2B41
0x00000917
0xEB3E737E
0x0000090C
0xFD31D0DE
0x0000091B
0x643B6353
0x0000093D
0x7BD8CD5D
0x00000923
0xB41C840A
0x0000093E
0x663687A0
0x0000090A
0xAC1B6E25
