; ==========================================================================
; Program 384: Hazard matrix 24
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=FFFFC573  R5=77  R6=900  R7=FFFFC573
;   SP=FFF  Flags(C N Z)=001  OUT(6): 0 0 0 FFFFC573 77 FFFFC573
;   instructions executed: 292
; ==========================================================================
; Hazard matrix 24
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x4AE5
        LDM  R2, 0x764C
        LDM  R3, 0xBB91
        LDM  R4, 0xCEC4
        LDM  R5, 0x5C82
        LDM  R7, 0x3EC9
        LDM  R4, 0x91A
        NOP
        MOV  R1, R7
        LDD  R7, 0x6(R4)
        STD  R7, 0xB00(R0)
        SWAP R3, R4
        LDD  R1, 0x1B(R6)
        ADD  R3, R5, R1
        MOV  R1, R2
        AND  R3, R4, R5
        STD  R3, 0xB01(R0)
        LDM  R4, 0x4CAA
        IADD R3, R1, 0x3936
        ADD  R1, R5, R7
        SWAP R4, R5
        STD  R5, 0xB02(R0)
        STD  R4, 0xB03(R0)
        NOT  R3
        NOP
        MOV  R3, R5
        MOV  R2, R7
        JN   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB04(R0)
        LDM  R0, 0xA149
        IADD R1, R2, 0x5D39
        ADD  R3, R2, R1
        ADD  R7, R0, R3
        LDM  R0, 0
        MOV  R5, R4
        LDM  R1, 0x1695
        ADD  R2, R7, R4
        STD  R2, 0xB05(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB06(R0)
        STD  R4, 0xB07(R0)
        SHR  R4, 0x1E
        AND  R5, R3, R4
        STD  R5, 0xB08(R0)
        MOV  R7, R6
        SWAP R5, R7
        NOP
        IADD R2, R7, 0x7647
        LDD  R2, 0x2(R5)
        STD  R2, 0xB09(R0)
        SWAP R7, R1
        LDM  R4, 0xC827
        LDD  R5, 0x7(R6)
        MOV  R3, R7
        STD  R3, 0xB0A(R0)
        IN   R5
        PUSH R5
        POP  R7
        STD  R7, 0xB0B(R0)
        PUSH R2
        LDD  R5, 0xB(R6)
        POP  R3
        MOV  R7, R5
        LDM  R7, 0x36AD
        MOV  R4, R7
        CMP  R3, R2
        LDM  R7, 0x0
        JC   hz2
        LDM  R7, 0x1
hz2:
        STD  R7, 0xB0C(R0)
        LDD  R1, 0xA8A(R0)
        ADD  R2, R2, R3
        STD  R2, 0xD(R1)
        ADD  R7, R7, R1
        NOP
        MOV  R3, R7
        LDM  R1, 0x0
        JC   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB0D(R0)
        SHR  R7, 0x1
        LDM  R3, 0x39A2
        LDD  R5, 0x10(R6)
        MOV  R5, R3
        MOV  R2, R7
        STD  R2, 0xB0E(R0)
        IN   R7
        ADD  R2, R4, R2
        ADD  R2, R5, R5
        STD  R3, 0xE(R7)
        IN   R3
        LDD  R4, 0x1(R6)
        NOP
        LDD  R5, 0x7(R3)
        STD  R5, 0xB0F(R0)
        IN   R5
        INT  1
        SHR  R5, 0x1C
        STD  R5, 0xB10(R0)
        MOV  R3, R6
        LDD  R7, 0x1D(R6)
        LDD  R1, 0x5(R3)
        STD  R1, 0xB11(R0)
        SWAP R1, R2
        IADD R4, R2, 0xAE86
        STD  R1, 0x16(R6)
        LDM  R0, 0x38B2
        LDM  R1, 0x5F88
        ADD  R5, R7, R0
        LDM  R0, 0
        IADD R2, R1, 0x8A2B
        ADD  R1, R2, R1
        CMP  R1, R5
        LDM  R4, 0x0
        JN   hz4
        LDM  R4, 0x1
hz4:
        STD  R4, 0xB12(R0)
        SUB  R7, R5, R4
        MOV  R5, R4
        ADD  R2, R4, R1
        AND  R3, R7, R2
        STD  R3, 0xB13(R0)
        LDM  R5, 0x0
        MOV  R5, R5
        ADD  R1, R5, R5
        NOP
        LDM  R5, 0x0
        JZ   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB14(R0)
        SUB  R5, R1, R7
        AND  R4, R5, R7
        STD  R4, 0xB15(R0)
        LDD  R3, 0xA85(R0)
        LDM  R5, 0x14C
        LDM  R4, 0x7CF9
        SWAP R3, R1
        STD  R1, 0xB16(R0)
        STD  R3, 0xB17(R0)
        SHR  R2, 0x13
        INT  0
        AND  R1, R2, R5
        STD  R1, 0xB18(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB19(R0)
        STD  R4, 0xB1A(R0)
        SWAP R4, R3
        NOP
        SUB  R4, R5, R3
        STD  R4, 0xB1B(R0)
        IN   R1
        ADD  R2, R4, R1
        STD  R2, 0xB1C(R0)
        MOV  R3, R6
        SWAP R1, R3
        IADD R4, R5, 0x65C2
        STD  R2, 0xE(R1)
        INC  R5
        IADD R3, R4, 0x98D3
        SWAP R5, R1
        STD  R1, 0xB1D(R0)
        STD  R5, 0xB1E(R0)
        LDM  R5, 0x77B1
        SUB  R7, R1, R5
        STD  R7, 0xB1F(R0)
        LDM  R0, 0x6D60
        IADD R1, R5, 0x7D78
        ADD  R2, R0, R4
        LDM  R0, 0
        LDM  R7, 0x4939
        MOV  R1, R4
        LDD  R1, 0x1A(R6)
        PUSH R2
        POP  R5
        STD  R5, 0xB20(R0)
        LDM  R1, 0x1AC0
        MOV  R5, R1
        STD  R5, 0xB21(R0)
        SWAP R1, R3
        LDM  R7, 0xBED5
        PUSH R3
        POP  R1
        STD  R1, 0xB22(R0)
        LDM  R1, 0x1
        MOV  R7, R1
        NOT  R1
        JC   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB23(R0)
        SUB  R1, R5, R1
        MOV  R2, R4
        LDM  R4, 0x268C
        JZ   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB24(R0)
        LDM  R3, 0x91C
        LDD  R1, 0x0(R3)
        STD  R1, 0xB25(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB26(R0)
        LDM  R7, 0x0
        MOV  R5, R7
        AND  R5, R7, R5
        NOP
        MOV  R2, R3
        MOV  R3, R1
        LDM  R5, 0x0
        JC   hz8
        LDM  R5, 0x77
hz8:
        STD  R5, 0xB27(R0)
        SWAP R4, R7
        IADD R5, R3, 0xA3C1
        LDD  R2, 0xB(R6)
        LDM  R5, 0x4493
        SHR  R4, 0xF
        STD  R4, 0xB28(R0)
        IADD R4, R6, 0x1F
        LDD  R2, 0x11(R6)
        LDD  R7, 0x0(R4)
        STD  R7, 0xB29(R0)
        INC  R4
        LDM  R5, 0x0
        JC   hz9
        LDM  R5, 0x77
hz9:
        STD  R5, 0xB2A(R0)
        SWAP R5, R1
        INC  R5
        STD  R5, 0xB2B(R0)
        LDM  R1, 0x0
        LDM  R7, 0xD9A9
        SHL  R1, 0x1D
        LDM  R7, 0xC573
        MOV  R4, R7
        JC   hz10
        LDM  R5, 0x77
hz10:
        STD  R5, 0xB2C(R0)
        SWAP R2, R1
        AND  R3, R4, R2
        STD  R3, 0xB2D(R0)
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
0x0000090E
0x37ABC9D1
0x0000090B
0x3A35C744
0x00000926
0xC2A4F365
0x00000928
0x61F5CE90
0x00000919
0x64FBA661
0x00000925
0xE24FCC98
0x0000093A
0x40EE2848
0x00000925
0x5F170A93
0x0000092B
0x72E8389F
0x0000090D
0x21A5991A
0x00000938
0x0C6D1259
0x00000940
0x71DAE34B
0x0000091F
0x0098ABA0
0x0000091A
0xB94A4983
0x0000090C
0xFEF5F92B
0x00000939
0xFB195EC5
