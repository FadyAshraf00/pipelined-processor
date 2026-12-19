; ==========================================================================
; Program 407: Hazard matrix 47
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=3EE  R4=134000  R5=3A450000  R6=900  R7=A666
;   SP=FFF  Flags(C N Z)=000  OUT(7): 77 0 0 3EE 134000 3A450000 A666
;   instructions executed: 263
; ==========================================================================
; Hazard matrix 47
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xB84B
        LDM  R2, 0x2625
        LDM  R3, 0xDFCF
        LDM  R4, 0xF503
        LDM  R5, 0x7174
        LDM  R7, 0x292C
        IADD R1, R6, 0x22
        IADD R3, R7, 0xF721
        LDD  R3, 0x5(R6)
        ADD  R5, R2, R5
        STD  R4, 0x2(R1)
        AND  R2, R4, R7
        MOV  R7, R1
        LDD  R5, 0x12(R6)
        NOT  R2
        STD  R2, 0xB00(R0)
        INC  R3
        IADD R5, R5, 0xE751
        AND  R5, R3, R5
        STD  R5, 0xB01(R0)
        MOV  R5, R6
        ADD  R4, R7, R4
        LDD  R3, 0xB(R6)
        NOP
        LDD  R2, 0xF(R5)
        STD  R2, 0xB02(R0)
        IN   R5
        LDD  R3, 0x0(R5)
        STD  R3, 0xB03(R0)
        INC  R3
        LDM  R5, 0xD5FB
        LDD  R7, 0x3(R6)
        LDD  R4, 0xF(R6)
        SWAP R1, R3
        STD  R1, 0xB04(R0)
        STD  R3, 0xB05(R0)
        LDM  R5, 0xB71
        IADD R3, R4, 0xF035
        AND  R3, R2, R5
        STD  R3, 0xB06(R0)
        IN   R7
        NOP
        ADD  R4, R7, R1
        STD  R4, 0xB07(R0)
        IN   R4
        IADD R7, R3, 0x7955
        SHR  R4, 0x10
        STD  R4, 0xB08(R0)
        ADD  R2, R6, R0
        LDD  R1, 0xA(R6)
        IADD R1, R3, 0x4874
        NOP
        STD  R5, 0x3(R2)
        PUSH R6
        POP  R7
        ADD  R5, R3, R4
        LDD  R3, 0x9(R7)
        STD  R3, 0xB09(R0)
        SWAP R2, R5
        MOV  R7, R5
        NOP
        MOV  R5, R1
        SUB  R7, R1, R2
        STD  R7, 0xB0A(R0)
        LDM  R0, 0x639
        LDD  R7, 0x1(R6)
        ADD  R1, R3, R0
        LDM  R0, 0
        ADD  R3, R4, R2
        ADD  R4, R7, R7
        STD  R1, 0x2A(R6)
        SWAP R5, R4
        SWAP R4, R5
        STD  R4, 0xB0B(R0)
        STD  R5, 0xB0C(R0)
        MOV  R7, R6
        SWAP R4, R7
        STD  R5, 0x2(R4)
        ADD  R4, R3, R2
        LDM  R5, 0xF89
        ADD  R5, R3, R5
        NOP
        PUSH R4
        POP  R7
        STD  R7, 0xB0D(R0)
        IADD R2, R6, 0x29
        ADD  R7, R7, R1
        LDD  R3, 0xA(R2)
        STD  R3, 0xB0E(R0)
        IADD R3, R4, 0x2024
        IADD R4, R2, 0x176
        NOP
        ADD  R1, R1, R5
        SHL  R3, 0x3
        STD  R3, 0xB0F(R0)
        SWAP R3, R5
        LDM  R3, 0xDA61
        LDM  R1, 0x5785
        ADD  R4, R4, R4
        ADD  R4, R5, R7
        STD  R4, 0xB10(R0)
        INC  R3
        SHL  R3, 0xA
        STD  R3, 0xB11(R0)
        PUSH R2
        MOV  R5, R2
        IADD R3, R3, 0x96CD
        POP  R4
        INT  0
        ADD  R7, R4, R3
        STD  R7, 0xB12(R0)
        AND  R4, R5, R3
        ADD  R7, R5, R5
        LDD  R3, 0x12(R6)
        LDD  R7, 0x1E(R6)
        INC  R4
        STD  R4, 0xB13(R0)
        ADD  R2, R6, R0
        LDD  R3, 0xC(R6)
        LDM  R4, 0x91D
        LDD  R7, 0x7(R6)
        LDD  R1, 0xB(R2)
        STD  R1, 0xB14(R0)
        INC  R7
        LDM  R5, 0x8324
        MOV  R5, R7
        STD  R5, 0xB15(R0)
        ADD  R7, R2, R2
        NOP
        IADD R5, R1, 0xA
        PUSH R7
        POP  R4
        STD  R4, 0xB16(R0)
        INC  R3
        NOP
        IADD R4, R1, 0x24E9
        LDD  R7, 0xC(R6)
        MOV  R1, R3
        STD  R1, 0xB17(R0)
        LDD  R7, 0xA89(R0)
        MOV  R2, R7
        STD  R2, 0xB18(R0)
        AND  R3, R5, R4
        IADD R1, R4, 0xFD33
        LDM  R1, 0x834
        IADD R2, R5, 0x7D3F
        NOT  R3
        STD  R3, 0xB19(R0)
        SUB  R4, R2, R2
        MOV  R1, R2
        MOV  R4, R5
        MOV  R2, R1
        LDM  R7, 0x0
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB1A(R0)
        LDM  R4, 0x939
        LDD  R2, 0xC(R4)
        STD  R2, 0xB1B(R0)
        SWAP R4, R7
        MOV  R7, R2
        ADD  R5, R3, R7
        IADD R5, R7, 0x1E8
        OUT  R4
        MOV  R7, R1
        IADD R4, R7, 0x96E3
        STD  R4, 0xB1C(R0)
        SUB  R3, R7, R2
        LDD  R2, 0x1A(R6)
        ADD  R4, R3, R1
        STD  R4, 0xB1D(R0)
        SUB  R3, R2, R7
        NOP
        JZ   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB1E(R0)
        SWAP R2, R4
        MOV  R2, R5
        MOV  R5, R3
        SHR  R4, 0x1B
        STD  R4, 0xB1F(R0)
        IADD R3, R6, 0x15
        IADD R4, R4, 0x9B39
        LDM  R2, 0x8E42
        LDD  R2, 0x8(R3)
        STD  R2, 0xB20(R0)
        MOV  R7, R6
        IADD R3, R1, 0xF0F1
        STD  R5, 0x6(R7)
        NOT  R1
        ADD  R5, R7, R3
        SWAP R1, R3
        STD  R3, 0xB21(R0)
        STD  R1, 0xB22(R0)
        IADD R4, R6, 0x3D
        IADD R2, R3, 0x7D53
        STD  R5, 0xE(R4)
        MOV  R3, R1
        NOP
        LDM  R2, 0x8F7C
        LDD  R7, 0x1(R6)
        SWAP R3, R2
        STD  R2, 0xB23(R0)
        STD  R3, 0xB24(R0)
        AND  R2, R1, R1
        INT  0
        SUB  R5, R5, R2
        STD  R5, 0xB25(R0)
        PUSH R2
        MOV  R7, R3
        POP  R4
        LDM  R3, 0x4219
        IADD R7, R4, 0x382C
        STD  R7, 0xB26(R0)
        LDD  R0, 0xA91(R0)
        LDM  R5, 0x423C
        IADD R2, R2, 0xCC0B
        ADD  R3, R0, R4
        LDM  R0, 0
        IADD R4, R7, 0x42B7
        LDD  R5, 0xD(R6)
        LDD  R1, 0x9(R6)
        INC  R3
        STD  R3, 0xB27(R0)
        SHL  R2, 0x10
        NOP
        SWAP R5, R2
        STD  R5, 0xB28(R0)
        STD  R2, 0xB29(R0)
        IN   R4
        LDM  R3, 0xB37A
        NOP
        LDM  R3, 0x3EE
        SHL  R4, 0x9
        STD  R4, 0xB2A(R0)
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
0x00000911
0x71C37E22
0x00000917
0x8F8181CB
0x00000903
0x2D790A33
0x00000940
0x349A7349
0x00000902
0x6BD6AE0C
0x00000928
0x3C976600
0x00000932
0x4AFB4E75
0x00000906
0x18453D32
0x00000933
0xCEA3411F
0x0000091C
0xEE253005
0x00000927
0x0AC7F8F5
0x00000924
0x9E4B6A31
0x00000937
0xC123D5A1
0x00000925
0xC60631CC
0x00000929
0xDB6F224C
0x0000093C
0xFE16BC71
