; ==========================================================================
; Program 382: Hazard matrix 22
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2E08  R2=0  R3=0  R4=1234  R5=1234  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(6): 2E08 0 0 1234 1234 0
;   instructions executed: 291
; ==========================================================================
; Hazard matrix 22
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF98E
        LDM  R2, 0xCD07
        LDM  R3, 0xCAEB
        LDM  R4, 0x271D
        LDM  R5, 0x46AC
        LDM  R7, 0xE19A
        MOV  R2, R6
        LDD  R1, 0x1(R6)
        NOP
        LDD  R4, 0x1F(R6)
        LDD  R5, 0x7(R2)
        STD  R5, 0xB00(R0)
        SWAP R4, R5
        ADD  R2, R2, R5
        IADD R2, R1, 0x3B70
        PUSH R4
        POP  R2
        STD  R2, 0xB01(R0)
        LDM  R7, 0x832
        INT  1
        SHR  R7, 0x9
        STD  R7, 0xB02(R0)
        SUB  R2, R4, R5
        LDD  R3, 0x11(R6)
        MOV  R4, R7
        SHL  R2, 0x9
        STD  R2, 0xB03(R0)
        IN   R4
        LDD  R5, 0xC(R6)
        STD  R3, 0xD(R4)
        IADD R5, R1, 0x4B5D
        SWAP R1, R5
        STD  R1, 0xB04(R0)
        STD  R5, 0xB05(R0)
        AND  R4, R3, R2
        INC  R4
        STD  R4, 0xB06(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB07(R0)
        STD  R4, 0xB08(R0)
        LDM  R0, 0x4E4C
        ADD  R2, R7, R3
        NOP
        ADD  R4, R2, R0
        LDM  R0, 0
        IADD R3, R2, 0xAB0D
        MOV  R7, R5
        PUSH R4
        POP  R5
        STD  R5, 0xB09(R0)
        SWAP R7, R1
        ADD  R3, R7, R1
        STD  R3, 0xB0A(R0)
        PUSH R4
        POP  R5
        NOP
        ADD  R1, R5, R4
        STD  R1, 0xB0B(R0)
        LDD  R5, 0xA9F(R0)
        ADD  R3, R1, R5
        STD  R3, 0xB0C(R0)
        LDD  R2, 0xA82(R0)
        ADD  R4, R5, R3
        LDM  R4, 0xD8EB
        STD  R5, 0xA(R2)
        ADD  R7, R6, R0
        MOV  R5, R1
        LDD  R5, 0x1A(R6)
        LDD  R4, 0x17(R6)
        LDD  R4, 0x9(R7)
        STD  R4, 0xB0D(R0)
        PUSH R5
        MOV  R5, R3
        LDD  R2, 0x14(R6)
        POP  R1
        IADD R2, R7, 0x4B59
        LDM  R4, 0x4FF1
        STD  R1, 0x3C(R6)
        MOV  R3, R6
        STD  R5, 0x2(R3)
        ADD  R4, R1, R3
        MOV  R2, R1
        SUB  R5, R3, R4
        STD  R5, 0xB0E(R0)
        MOV  R4, R6
        SWAP R7, R4
        LDM  R3, 0xC894
        NOP
        STD  R2, 0x1(R7)
        INC  R2
        ADD  R7, R7, R4
        IADD R5, R3, 0x5468
        IADD R5, R4, 0x57F1
        CMP  R1, R2
        LDM  R4, 0x0
        JC   hz1
        LDM  R4, 0x1
hz1:
        STD  R4, 0xB0F(R0)
        MOV  R4, R6
        MOV  R7, R5
        LDD  R3, 0x18(R6)
        LDD  R2, 0x6(R4)
        STD  R2, 0xB10(R0)
        AND  R5, R3, R3
        ADD  R4, R2, R5
        STD  R4, 0xB11(R0)
        LDM  R2, 0xFFFF
        MOV  R5, R2
        IADD R1, R2, 0x1E2A
        MOV  R3, R1
        MOV  R2, R4
        MOV  R3, R2
        JN   hz2
        LDM  R5, 0x77
hz2:
        STD  R5, 0xB12(R0)
        NOT  R4
        STD  R4, 0x1(R6)
        LDD  R0, 0xA85(R0)
        MOV  R3, R2
        ADD  R7, R4, R3
        ADD  R1, R0, R2
        LDM  R0, 0
        ADD  R3, R2, R5
        NOP
        MOV  R3, R4
        SUB  R7, R7, R1
        STD  R7, 0xB13(R0)
        IN   R5
        LDD  R2, 0x1F(R6)
        MOV  R2, R7
        STD  R2, 0x9(R5)
        PUSH R4
        ADD  R7, R1, R7
        NOP
        POP  R5
        MOV  R1, R2
        PUSH R5
        POP  R2
        STD  R2, 0xB14(R0)
        SHR  R3, 0x1B
        LDM  R5, 0x2A87
        SWAP R2, R3
        STD  R2, 0xB15(R0)
        STD  R3, 0xB16(R0)
        LDD  R4, 0xA8A(R0)
        LDD  R7, 0x8(R6)
        LDD  R5, 0xD(R4)
        STD  R5, 0xB17(R0)
        LDD  R1, 0xA9A(R0)
        NOP
        LDD  R3, 0x16(R6)
        LDD  R3, 0x14(R6)
        LDD  R2, 0x1(R1)
        STD  R2, 0xB18(R0)
        IN   R4
        LDM  R5, 0x7290
        STD  R2, 0x4(R4)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB19(R0)
        STD  R4, 0xB1A(R0)
        AND  R1, R5, R3
        SWAP R1, R4
        STD  R4, 0xB1B(R0)
        STD  R1, 0xB1C(R0)
        LDM  R5, 0x7FFF
        LDM  R2, 0xABF5
        SHL  R5, 0x13
        NOP
        LDM  R4, 0x1D0
        LDM  R2, 0x0
        JZ   hz3
        LDM  R2, 0x77
hz3:
        STD  R2, 0xB1D(R0)
        IADD R1, R2, 0x9180
        LDM  R3, 0x5564
        JN   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB1E(R0)
        CMP  R1, R7
        MOV  R7, R5
        NOP
        LDM  R2, 0x7832
        LDM  R3, 0x0
        JC   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB1F(R0)
        IADD R7, R3, 0xC114
        LDM  R7, 0x3F34
        NOP
        MOV  R2, R1
        LDM  R4, 0x0
        JZ   hz6
        LDM  R4, 0x77
hz6:
        STD  R4, 0xB20(R0)
        IN   R1
        MOV  R7, R4
        PUSH R1
        POP  R2
        STD  R2, 0xB21(R0)
        INC  R4
        LDD  R3, 0x12(R6)
        AND  R7, R1, R4
        STD  R7, 0xB22(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB23(R0)
        IN   R2
        ADD  R3, R3, R3
        LDD  R4, 0x10(R6)
        STD  R3, 0x3(R2)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB24(R0)
        STD  R4, 0xB25(R0)
        SWAP R3, R5
        ADD  R2, R7, R7
        SUB  R1, R3, R5
        STD  R1, 0xB26(R0)
        ADD  R4, R1, R3
        CMP  R3, R4
        LDM  R3, 0x0
        JZ   hz7
        LDM  R3, 0x1
hz7:
        STD  R3, 0xB27(R0)
        SHR  R1, 0x4
        SWAP R4, R1
        STD  R4, 0xB28(R0)
        STD  R1, 0xB29(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB2A(R0)
        STD  R4, 0xB2B(R0)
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
0x0000093A
0xA31BC4AA
0x00000903
0x4B7E82E2
0x0000090D
0xEF482543
0x00000921
0x4DF24F47
0x00000911
0xB1C87A56
0x0000093F
0xE0689CBF
0x00000926
0xD8CF9E67
0x00000935
0xD2D66672
0x00000911
0xB1B75F1C
0x00000902
0x873AEAFF
0x00000935
0xB9268316
0x00000927
0xDD85715E
0x00000917
0xE87F6844
0x00000935
0xA8017D19
0x0000093C
0xC9FD8653
0x00000933
0x9836E071
