; ==========================================================================
; Program 423: Hazard matrix 63
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=90F  R3=90F  R4=FFFFA461  R5=0  R6=900  R7=90F
;   SP=FFF  Flags(C N Z)=001  OUT(7): FFFFEDCB 0 90F 90F FFFFA461 0 90F
;   instructions executed: 278
; ==========================================================================
; Hazard matrix 63
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xB903
        LDM  R2, 0x3828
        LDM  R3, 0xBA1D
        LDM  R4, 0xB73F
        LDM  R5, 0x3232
        LDM  R7, 0xAA21
        MOV  R5, R3
        IADD R7, R3, 0xC350
        LDM  R4, 0x2117
        NOP
        NOT  R5
        STD  R5, 0xB00(R0)
        PUSH R6
        NOP
        IADD R7, R4, 0xB1B1
        POP  R3
        ADD  R2, R1, R4
        MOV  R5, R4
        LDD  R2, 0x3(R3)
        STD  R2, 0xB01(R0)
        LDM  R1, 0x1
        MOV  R7, R1
        SHL  R1, 0x1A
        MOV  R2, R5
        NOP
        JZ   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB02(R0)
        MOV  R2, R6
        SWAP R2, R3
        NOP
        ADD  R1, R2, R2
        STD  R7, 0x0(R3)
        MOV  R5, R4
        LDM  R1, 0x9DA6
        SUB  R3, R5, R7
        STD  R3, 0xB03(R0)
        LDM  R2, 0xF103
        SUB  R3, R5, R2
        STD  R3, 0xB04(R0)
        LDM  R1, 0x92E
        MOV  R4, R2
        STD  R4, 0x5(R1)
        ADD  R5, R6, R0
        ADD  R3, R1, R7
        LDD  R7, 0xC(R6)
        ADD  R7, R1, R7
        STD  R2, 0x4(R5)
        SHL  R2, 0x19
        LDM  R5, 0x0
        JN   hz2
        LDM  R5, 0x77
hz2:
        STD  R5, 0xB05(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB06(R0)
        STD  R4, 0xB07(R0)
        INC  R4
        NOP
        SUB  R3, R4, R3
        STD  R3, 0xB08(R0)
        LDM  R7, 0x923
        STD  R2, 0x0(R7)
        INC  R5
        MOV  R2, R7
        LDM  R3, 0xFB92
        IADD R2, R7, 0x5EB0
        SWAP R3, R5
        STD  R3, 0xB09(R0)
        STD  R5, 0xB0A(R0)
        ADD  R5, R6, R0
        ADD  R2, R3, R1
        LDD  R7, 0x9(R5)
        STD  R7, 0xB0B(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0C(R0)
        STD  R4, 0xB0D(R0)
        LDM  R1, 0xD45
        CALL hz_add
        STD  R5, 0xB0E(R0)
        LDM  R4, 0x0
        LDM  R5, 0x88EB
        AND  R7, R4, R5
        NOP
        JN   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB0F(R0)
        IADD R3, R7, 0xF80C
        LDM  R2, 0x0
        JC   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB10(R0)
        MOV  R7, R2
        INT  1
        SWAP R1, R7
        STD  R1, 0xB11(R0)
        STD  R7, 0xB12(R0)
        MOV  R1, R6
        STD  R3, 0xB(R1)
        MOV  R3, R5
        IADD R2, R4, 0x3764
        LDM  R1, 0x84A3
        SWAP R2, R3
        STD  R2, 0xB13(R0)
        STD  R3, 0xB14(R0)
        IN   R4
        ADD  R2, R7, R3
        SUB  R5, R1, R4
        STD  R5, 0xB15(R0)
        INC  R2
        MOV  R3, R1
        NOP
        ADD  R7, R5, R3
        STD  R2, 0x12(R6)
        SHL  R3, 0x1C
        NOP
        NOP
        CMP  R3, R4
        LDM  R3, 0x0
        JZ   hz5
        LDM  R3, 0x1
hz5:
        STD  R3, 0xB16(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB17(R0)
        STD  R4, 0xB18(R0)
        INC  R4
        ADD  R2, R1, R1
        INC  R4
        STD  R4, 0xB19(R0)
        SWAP R3, R2
        LDD  R4, 0x1B(R6)
        NOP
        AND  R7, R3, R2
        STD  R7, 0xB1A(R0)
        NOT  R5
        LDM  R4, 0x639
        ADD  R4, R2, R3
        SUB  R1, R5, R1
        STD  R1, 0xB1B(R0)
        IADD R5, R6, 0x19
        LDD  R3, 0x1E(R6)
        LDD  R2, 0x6(R5)
        STD  R2, 0xB1C(R0)
        IN   R1
        ADD  R2, R2, R7
        ADD  R3, R2, R4
        STD  R2, 0xA(R1)
        SUB  R4, R2, R3
        NOP
        LDM  R4, 0xD635
        LDM  R1, 0xD94
        JZ   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB1D(R0)
        PUSH R1
        ADD  R5, R7, R7
        POP  R2
        NOP
        ADD  R3, R3, R4
        NOP
        SWAP R2, R5
        STD  R5, 0xB1E(R0)
        STD  R2, 0xB1F(R0)
        ADD  R5, R1, R1
        AND  R3, R1, R5
        STD  R3, 0xB20(R0)
        IN   R4
        INC  R4
        STD  R4, 0xB21(R0)
        LDD  R5, 0xA98(R0)
        LDD  R3, 0x13(R6)
        LDD  R1, 0xB(R6)
        NOP
        LDD  R2, 0x0(R5)
        STD  R2, 0xB22(R0)
        SWAP R5, R1
        INC  R1
        STD  R1, 0xB23(R0)
        AND  R5, R1, R7
        IADD R1, R7, 0xACF2
        LDD  R7, 0x1F(R6)
        ADD  R3, R1, R1
        MOV  R4, R5
        STD  R4, 0xB24(R0)
        LDD  R5, 0xA8D(R0)
        MOV  R4, R1
        SHL  R5, 0x2
        STD  R5, 0xB25(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB26(R0)
        STD  R4, 0xB27(R0)
        NOT  R5
        LDD  R4, 0xB(R6)
        NOP
        OUT  R5
        LDD  R3, 0xA8E(R0)
        LDM  R5, 0x2ECD
        STD  R1, 0x1(R3)
        AND  R4, R7, R2
        SUB  R2, R3, R4
        STD  R2, 0xB28(R0)
        PUSH R2
        POP  R7
        ADD  R1, R3, R2
        IADD R5, R1, 0x4F08
        SUB  R3, R1, R7
        STD  R3, 0xB29(R0)
        IADD R5, R4, 0xA461
        LDD  R1, 0x13(R6)
        SWAP R4, R5
        STD  R4, 0xB2A(R0)
        STD  R5, 0xB2B(R0)
        SUB  R5, R2, R3
        NOP
        SHL  R5, 0x1B
        STD  R5, 0xB2C(R0)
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
0x00000902
0xEFF1FD70
0x0000092C
0x1CF0574B
0x0000091B
0x9AD67D4D
0x0000090E
0x6868AC81
0x00000912
0xCF6C0581
0x00000930
0xC07221B6
0x0000091C
0x262E8FF6
0x0000090F
0xA65BCF7E
0x0000090B
0xECA3EB35
0x00000921
0x69F2C2F0
0x0000092F
0xB0E77B6D
0x00000931
0x8783C026
0x0000090D
0xCC2306C6
0x00000906
0xC8199DA1
0x00000922
0xFC47CEA9
0x00000937
0xF279D281
