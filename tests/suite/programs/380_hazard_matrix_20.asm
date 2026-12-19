; ==========================================================================
; Program 380: Hazard matrix 20
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=9A0  R2=FFFFD2DA  R3=FFFFD2DA  R4=FFFFE50E  R5=FFFFE50E  R6=900  R7=8BA6
;   SP=FFF  Flags(C N Z)=010  OUT(7): 1E9E5 9A0 FFFFD2DA FFFFD2DA FFFFE50E FFFFE50E 8BA6
;   instructions executed: 275
; ==========================================================================
; Hazard matrix 20
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x8A11
        LDM  R2, 0x9581
        LDM  R3, 0x2235
        LDM  R4, 0xD7B0
        LDM  R5, 0xE927
        LDM  R7, 0x9F42
        IN   R4
        MOV  R7, R1
        IADD R1, R3, 0x4F16
        STD  R3, 0xD(R4)
        IADD R7, R3, 0x7622
        ADD  R4, R5, R3
        NOP
        SHR  R7, 0x5
        STD  R7, 0xB00(R0)
        IN   R4
        IADD R7, R7, 0x3AB2
        IADD R5, R7, 0xB6D3
        NOP
        SHL  R4, 0xF
        STD  R4, 0xB01(R0)
        LDM  R7, 0xA9E0
        NOP
        NOP
        LDM  R5, 0x35FA
        ADD  R5, R2, R7
        STD  R5, 0xB02(R0)
        LDM  R4, 0xFEF7
        AND  R7, R3, R4
        STD  R7, 0xB03(R0)
        SWAP R4, R2
        NOT  R2
        STD  R2, 0xB04(R0)
        SHL  R2, 0xB
        IADD R3, R7, 0x3E8D
        LDD  R4, 0xA(R6)
        LDM  R3, 0x995A
        IADD R3, R2, 0xD55C
        STD  R3, 0xB05(R0)
        IADD R3, R4, 0x2AD7
        NOP
        LDM  R7, 0xA39D
        SHL  R3, 0x4
        STD  R3, 0xB06(R0)
        MOV  R5, R6
        LDD  R7, 0x10(R6)
        ADD  R1, R1, R7
        NOP
        LDD  R3, 0x5(R5)
        STD  R3, 0xB07(R0)
        IADD R7, R6, 0x27
        LDM  R4, 0xACD0
        LDM  R4, 0x2F8B
        ADD  R2, R4, R4
        LDD  R2, 0x5(R7)
        STD  R2, 0xB08(R0)
        IN   R1
        MOV  R5, R3
        STD  R1, 0x2B(R6)
        SHR  R4, 0x1E
        MOV  R1, R4
        STD  R1, 0xB09(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0A(R0)
        STD  R4, 0xB0B(R0)
        SHL  R2, 0x6
        SHR  R2, 0x5
        STD  R2, 0xB0C(R0)
        LDM  R1, 0xA752
        CALL hz_add
        STD  R5, 0xB0D(R0)
        MOV  R3, R4
        CMP  R3, R4
        LDM  R4, 0x0
        JN   hz1
        LDM  R4, 0x1
hz1:
        STD  R4, 0xB0E(R0)
        ADD  R7, R1, R4
        ADD  R5, R3, R4
        NOP
        IADD R4, R2, 0x3AC0
        PUSH R7
        POP  R4
        STD  R4, 0xB0F(R0)
        SUB  R7, R5, R2
        MOV  R5, R1
        ADD  R3, R2, R7
        STD  R3, 0xB10(R0)
        IN   R3
        ADD  R5, R5, R4
        MOV  R1, R4
        STD  R5, 0xA(R3)
        LDM  R3, 0x1
        MOV  R1, R3
        SETC
        LDM  R1, 0xA71A
        LDM  R2, 0x0
        JN   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB11(R0)
        LDM  R0, 0x86B
        MOV  R2, R4
        ADD  R5, R0, R1
        LDM  R0, 0
        MOV  R7, R3
        AND  R3, R7, R5
        STD  R3, 0xB12(R0)
        ADD  R5, R6, R0
        LDD  R3, 0x12(R6)
        IADD R3, R7, 0x7CB2
        LDD  R7, 0x7(R5)
        STD  R7, 0xB13(R0)
        LDM  R5, 0x4DA9
        MOV  R3, R2
        MOV  R2, R5
        STD  R2, 0xB14(R0)
        PUSH R6
        NOP
        MOV  R3, R1
        POP  R7
        NOP
        MOV  R5, R4
        LDM  R4, 0x4726
        LDD  R4, 0xC(R7)
        STD  R4, 0xB15(R0)
        NOT  R7
        LDM  R2, 0x5FEF
        IADD R2, R4, 0x4DE0
        LDD  R3, 0xB(R6)
        SWAP R7, R4
        STD  R4, 0xB16(R0)
        STD  R7, 0xB17(R0)
        INC  R5
        SHR  R5, 0x1C
        STD  R5, 0xB18(R0)
        AND  R1, R7, R4
        NOP
        SWAP R1, R7
        STD  R7, 0xB19(R0)
        STD  R1, 0xB1A(R0)
        SWAP R7, R5
        ADD  R2, R4, R2
        LDD  R3, 0x10(R6)
        MOV  R3, R2
        AND  R4, R3, R7
        STD  R4, 0xB1B(R0)
        SHL  R4, 0xC
        MOV  R7, R2
        ADD  R1, R7, R1
        LDM  R2, 0x6E3F
        PUSH R4
        POP  R1
        STD  R1, 0xB1C(R0)
        SWAP R1, R3
        ADD  R1, R7, R7
        LDD  R4, 0x7(R6)
        ADD  R2, R3, R2
        STD  R2, 0xB1D(R0)
        MOV  R7, R6
        LDD  R1, 0x17(R6)
        MOV  R1, R2
        STD  R2, 0x5(R7)
        SHL  R7, 0xD
        LDM  R3, 0x1303
        LDD  R1, 0x1C(R6)
        SHL  R7, 0x13
        STD  R7, 0xB1E(R0)
        CMP  R4, R5
        LDM  R4, 0x0
        JZ   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB1F(R0)
        NOT  R3
        IADD R7, R7, 0x5210
        LDD  R5, 0xB(R6)
        ADD  R1, R4, R2
        NOT  R3
        STD  R3, 0xB20(R0)
        PUSH R2
        IADD R7, R7, 0x3996
        POP  R5
        ADD  R1, R4, R3
        LDD  R2, 0x1B(R6)
        MOV  R1, R7
        STD  R5, 0x3B(R6)
        ADD  R2, R7, R5
        MOV  R1, R3
        OUT  R2
        PUSH R3
        NOP
        LDM  R3, 0x1F51
        POP  R1
        IADD R4, R3, 0xBE6E
        AND  R2, R1, R5
        STD  R2, 0xB21(R0)
        LDM  R4, 0x8000
        LDM  R3, 0xC8BB
        ADD  R1, R4, R3
        NOP
        JC   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB22(R0)
        LDD  R1, 0xA9A(R0)
        LDD  R2, 0xC(R1)
        STD  R2, 0xB23(R0)
        MOV  R1, R3
        LDD  R4, 0xD(R6)
        ADD  R4, R1, R7
        STD  R4, 0xB24(R0)
        AND  R3, R7, R5
        INT  1
        LDM  R4, 0x0
        JZ   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB25(R0)
        PUSH R6
        NOP
        NOP
        POP  R3
        IADD R1, R7, 0xF1E6
        LDM  R2, 0x2D24
        STD  R1, 0x2(R3)
        INC  R2
        ADD  R3, R3, R7
        NOT  R2
        STD  R2, 0xB26(R0)
        IN   R1
        LDM  R5, 0x7812
        MOV  R4, R2
        NOP
        MOV  R5, R1
        STD  R5, 0xB27(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB28(R0)
        STD  R4, 0xB29(R0)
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
0x00000912
0x11967B05
0x0000091A
0x37D5B23B
0x00000928
0x5F799DDF
0x00000909
0x74B4F8F5
0x00000911
0xB34B35D3
0x0000093C
0x166BC681
0x0000091D
0xB729ABC5
0x00000918
0x0D7D2BAE
0x0000090A
0x1100953A
0x00000905
0xC7812B25
0x0000092E
0xDB8D39EE
0x0000092B
0x291219AF
0x00000905
0xC0675466
0x0000093C
0x6DB302BD
0x00000900
0x55D24B6E
0x00000918
0x3EB2A577
