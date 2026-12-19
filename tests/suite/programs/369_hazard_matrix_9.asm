; ==========================================================================
; Program 369: Hazard matrix 9
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=119C1  R2=100DB  R3=673F  R4=119C1  R5=9B12  R6=900  R7=77
;   SP=FFF  Flags(C N Z)=100  OUT(6): 119C1 100DB 673F 119C1 9B12 77
;   instructions executed: 254
; ==========================================================================
; Hazard matrix 9
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xD26D
        LDM  R2, 0xE0A0
        LDM  R3, 0x92E2
        LDM  R4, 0xBC55
        LDM  R5, 0x4DE1
        LDM  R7, 0x6794
        IADD R2, R5, 0xF2DB
        LDM  R3, 0xB05B
        LDM  R3, 0x97F2
        LDM  R5, 0x8B46
        JZ   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB00(R0)
        ADD  R5, R2, R1
        LDM  R3, 0x99D5
        ADD  R7, R5, R1
        STD  R7, 0xB01(R0)
        IADD R3, R4, 0x52B1
        MOV  R5, R7
        INC  R3
        STD  R3, 0xB02(R0)
        SWAP R4, R3
        LDD  R4, 0xA(R6)
        MOV  R4, R1
        NOP
        STD  R3, 0x1C(R6)
        LDM  R1, 0x922
        LDM  R3, 0x631
        LDD  R3, 0x13(R6)
        LDD  R7, 0x8(R1)
        STD  R7, 0xB03(R0)
        INC  R2
        IADD R5, R5, 0x1C41
        NOP
        IADD R5, R7, 0xF2E0
        SHL  R2, 0x1A
        STD  R2, 0xB04(R0)
        ADD  R3, R6, R0
        STD  R7, 0x6(R3)
        ADD  R1, R5, R7
        NOP
        CMP  R5, R1
        LDM  R2, 0x0
        JC   hz2
        LDM  R2, 0x1
hz2:
        STD  R2, 0xB05(R0)
        IADD R1, R7, 0xAD30
        NOP
        LDM  R7, 0x0
        JZ   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB06(R0)
        IN   R5
        IADD R3, R1, 0xD989
        PUSH R5
        POP  R1
        STD  R1, 0xB07(R0)
        PUSH R4
        NOP
        IADD R7, R4, 0x5BA5
        POP  R2
        SWAP R5, R2
        STD  R5, 0xB08(R0)
        STD  R2, 0xB09(R0)
        IN   R3
        IADD R1, R4, 0x1FC8
        MOV  R5, R2
        LDM  R1, 0xB146
        STD  R7, 0xE(R3)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0A(R0)
        STD  R4, 0xB0B(R0)
        SHL  R1, 0x14
        ADD  R5, R2, R2
        SWAP R1, R2
        STD  R2, 0xB0C(R0)
        STD  R1, 0xB0D(R0)
        ADD  R3, R6, R0
        STD  R2, 0x5(R3)
        MOV  R1, R5
        IADD R3, R3, 0x95BB
        NOP
        ADD  R2, R7, R3
        MOV  R2, R1
        STD  R2, 0xB0E(R0)
        NOT  R5
        JZ   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB0F(R0)
        ADD  R7, R1, R5
        IADD R5, R5, 0xD2BF
        LDD  R3, 0x2(R6)
        CMP  R5, R7
        LDM  R1, 0x0
        JC   hz5
        LDM  R1, 0x1
hz5:
        STD  R1, 0xB10(R0)
        LDM  R3, 0xFFFF
        LDM  R4, 0x6CB3
        ADD  R2, R3, R4
        NOP
        LDM  R2, 0xE0D
        NOP
        LDM  R5, 0x0
        JZ   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB11(R0)
        IN   R4
        STD  R3, 0xD(R4)
        IADD R1, R2, 0x70
        NOP
        PUSH R1
        POP  R7
        STD  R7, 0xB12(R0)
        LDM  R1, 0x9E9
        CALL hz_add
        STD  R5, 0xB13(R0)
        SWAP R2, R3
        LDD  R1, 0x16(R6)
        MOV  R7, R5
        ADD  R5, R1, R3
        STD  R5, 0xB14(R0)
        ADD  R1, R6, R0
        ADD  R5, R2, R2
        NOP
        LDD  R4, 0x7(R1)
        STD  R4, 0xB15(R0)
        SWAP R4, R3
        SHL  R3, 0x10
        STD  R3, 0xB16(R0)
        PUSH R4
        MOV  R5, R3
        LDD  R4, 0x10(R6)
        POP  R1
        IADD R3, R1, 0xACCF
        STD  R3, 0xB17(R0)
        SWAP R1, R3
        MOV  R2, R1
        STD  R2, 0xB18(R0)
        LDM  R3, 0xFFFF
        MOV  R2, R3
        INC  R3
        LDM  R1, 0x0
        JN   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB19(R0)
        IN   R2
        MOV  R3, R1
        LDM  R5, 0x7EAF
        STD  R1, 0x5(R2)
        LDM  R4, 0x0
        LDM  R4, 0xC4A1
        SHR  R4, 0x1D
        NOP
        MOV  R7, R2
        MOV  R7, R5
        JC   hz8
        LDM  R4, 0x77
hz8:
        STD  R4, 0xB1A(R0)
        PUSH R6
        POP  R1
        NOP
        LDD  R5, 0xD(R1)
        STD  R5, 0xB1B(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB1C(R0)
        STD  R4, 0xB1D(R0)
        LDD  R1, 0xA8E(R0)
        STD  R5, 0x6(R1)
        MOV  R3, R6
        SWAP R7, R3
        ADD  R4, R3, R1
        LDD  R2, 0x2(R7)
        STD  R2, 0xB1E(R0)
        LDM  R1, 0x6348
        LDM  R4, 0x557B
        IADD R4, R1, 0xD188
        STD  R4, 0xB1F(R0)
        ADD  R1, R5, R4
        SWAP R1, R7
        STD  R7, 0xB20(R0)
        STD  R1, 0xB21(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB22(R0)
        IN   R7
        LDD  R5, 0xF(R6)
        ADD  R5, R2, R2
        SUB  R2, R3, R7
        STD  R2, 0xB23(R0)
        ADD  R4, R6, R0
        LDD  R1, 0x0(R4)
        STD  R1, 0xB24(R0)
        LDD  R2, 0xA8E(R0)
        LDD  R7, 0x19(R6)
        ADD  R5, R1, R4
        NOP
        STD  R1, 0x2(R2)
        SWAP R7, R2
        CMP  R4, R7
        LDM  R5, 0x0
        JC   hz9
        LDM  R5, 0x1
hz9:
        STD  R5, 0xB25(R0)
        AND  R4, R1, R3
        NOP
        IADD R5, R3, 0x1C63
        MOV  R2, R3
        INC  R4
        STD  R4, 0xB26(R0)
        IADD R2, R7, 0xD595
        ADD  R1, R5, R3
        AND  R3, R3, R2
        STD  R3, 0xB27(R0)
        MOV  R7, R1
        MOV  R4, R1
        NOP
        SUB  R3, R7, R1
        STD  R3, 0xB28(R0)
        IADD R2, R4, 0xE71A
        LDM  R3, 0x673F
        LDM  R7, 0x0
        JN   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB29(R0)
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
0x00000905
0x78A5A294
0x00000901
0x855C9C62
0x0000091F
0xB2906E4D
0x00000911
0x0DEAEDAB
0x0000091C
0x456022A6
0x00000927
0x818608D6
0x00000933
0xBEE0E9B5
0x00000904
0x1261E41A
0x0000091C
0x5D3DABD2
0x00000915
0x34DBEF72
0x00000904
0x8D20B4A2
0x0000091F
0x690929DF
0x00000936
0x2F5E71DA
0x0000090F
0x49B3C07D
0x0000093E
0x3C4B2161
0x00000930
0xDA06DB01
