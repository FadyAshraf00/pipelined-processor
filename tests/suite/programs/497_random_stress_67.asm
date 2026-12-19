; ==========================================================================
; Program 497: Random stress 67
; Family: random   variant: -
; IN.PORT = 480D0B98
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=905  R2=CA2F699A  R3=FFFFF700  R4=911  R5=480D0B98  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(6): 911 905 CA2F699A FFFFF700 911 480D0B98
;   instructions executed: 183
; ==========================================================================
; Random stress 67
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xDEC8
        LDM  R2, 0x8135
        LDM  R3, 0x75D3
        LDM  R4, 0x994B
        LDM  R5, 0xF3CC
        LDM  R2, 0xA42C
        INT  0
        MOV  R2, R3
        STD  R2, 0x2F(R6)
        SWAP R4, R3
        IADD R5, R6, 0x2F
        STD  R2, 0x9(R5)
        LDM  R3, 0xCE76
        JZ   rn1
        STD  R0, 0x1A(R6)
rn1:
        SHR  R4, 0x1F
        LDM  R7, 0x3
rn2:
        LDD  R5, 0x35(R6)
        PUSH R2
        SHR  R2, 0x1
        NOT  R3
        POP  R5
        AND  R4, R5, R7
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        CALL rs1
        SETC
        LDD  R3, 0x3D(R6)
        LDM  R7, 0x2
rn4:
        JMP  rn6
        IADD R3, R0, 0x4FA3
        NOT  R1
        NOP
rn6:
        STD  R5, 0x8(R6)
        SUB  R1, R7, R4
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        PUSH R4
        POP  R1
        SUB  R2, R6, R2
        SUB  R4, R3, R1
        IADD R2, R6, 0x29
        LDM  R3, 0xFFC7
        LDD  R3, 0x5(R2)
        PUSH R3
        LDD  R2, 0x21(R6)
        IN   R3
        POP  R5
        IADD R1, R6, 0x19
        LDM  R3, 0xFFD5
        LDD  R5, 0x2(R1)
        JN   rn7
        STD  R4, 0x36(R6)
        LDD  R3, 0x3A(R6)
        MOV  R1, R7
rn7:
        IADD R2, R5, 0xBA81
        PUSH R3
        INC  R1
        SHL  R2, 0xF
        LDD  R2, 0x24(R6)
        POP  R1
        INT  1
        PUSH R0
        SHL  R1, 0x12
        POP  R4
        CALL rs1
        PUSH R4
        POP  R2
        NOP
        IN   R4
        LDD  R2, 0x11(R6)
        NOT  R3
        IADD R1, R6, 0x0
        LDD  R4, 0x5(R1)
        AND  R1, R4, R1
        IADD R1, R6, 0x5
        LDD  R4, 0xE(R1)
        PUSH R7
        IN   R5
        SHL  R3, 0x1D
        POP  R3
        SETC
        NOT  R5
        CALL rs1
        NOP
        CMP  R6, R2
        INT  0
        SETC
        NOT  R5
        SETC
        AND  R4, R7, R5
        CALL rs1
        IADD R4, R6, 0x11
        STD  R6, 0x5(R4)
        OUT  R4
        JZ   rn8
        ADD  R3, R5, R6
rn8:
        SUB  R3, R5, R3
        CMP  R3, R3
        INT  0
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SETC
        STD  R2, 0xD(R6)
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
.ORG 900
0x4123346B
0xD5362421
0x3F33C126
0xC0A54F48
0x1DCA1057
0x86DED10D
0x3F542304
0x77AB8A4D
0xCD8D85C7
0x6EDDB195
0x4DDBF3BB
0x3A61AA4A
0xB2D66E76
0x6029ECD8
0x67887285
0x1340D8EE
0x77B14449
0xCA2F699A
0x0B34377E
0xD6989CFA
0xDAA2BE04
0x8B745EE2
0x9F0E7973
0x41D7778E
0x43C6A092
0xABEB4FAB
0x22683348
0xACFA6A03
0x19F0BBE6
0xDB95EAB8
0x261D3C32
0x265C92DE
0x95F349CD
0x1978DED2
0xE34732E0
0x332490FE
0x9FBC8849
0x29C96816
0xC9130505
0xEB879DB3
0x4403C93F
0x7D9C2797
0x3580984F
0xCC9ADE6C
0xB61810E7
0x35A7DAF4
0x8D97C11E
0x433B9547
0xA6EB9A09
0x2E28C7AB
0xDCA36A67
0x90F4132B
0x9C665773
0xF3C7FAE8
0xC2DADFCB
0x45BB05FA
0x86C7E2BE
0x8FAE4952
0x1FEA4F1C
0x85E9C535
0x76D01AF5
0x5FB69F17
0x707DB664
0x502C0E0D
