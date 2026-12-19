; ==========================================================================
; Program 385: Hazard matrix 25
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=7D4B  R2=CAC40000  R3=9A0  R4=C48  R5=7389  R6=900  R7=535E
;   SP=FFF  Flags(C N Z)=010  OUT(9): 32A3 BA55BCD4 1E7C 7D4B CAC40000 9A0 C48 7389 535E
;   instructions executed: 295
; ==========================================================================
; Hazard matrix 25
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xDDA1
        LDM  R2, 0x3DA0
        LDM  R3, 0x6855
        LDM  R4, 0xFB43
        LDM  R5, 0xF9A3
        LDM  R7, 0x4BE4
        ADD  R7, R4, R4
        LDM  R1, 0x32A3
        NOP
        LDM  R5, 0xE668
        STD  R7, 0x2D(R6)
        LDM  R0, 0x9965
        ADD  R4, R7, R0
        LDM  R0, 0
        SUB  R2, R4, R7
        STD  R2, 0xB00(R0)
        AND  R4, R1, R1
        LDM  R1, 0xC8F6
        PUSH R4
        POP  R3
        STD  R3, 0xB01(R0)
        SWAP R4, R7
        MOV  R1, R2
        IADD R5, R2, 0x33E9
        OUT  R7
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB02(R0)
        LDD  R0, 0xA9F(R0)
        ADD  R5, R1, R0
        LDM  R0, 0
        NOP
        LDM  R1, 0x6D19
        LDD  R1, 0x17(R6)
        OUT  R5
        IN   R5
        LDM  R4, 0xA54F
        MOV  R3, R2
        LDD  R3, 0xD(R5)
        STD  R3, 0xB03(R0)
        IADD R4, R2, 0x56A1
        NOT  R4
        STD  R4, 0xB04(R0)
        LDD  R4, 0xA95(R0)
        MOV  R1, R7
        LDD  R2, 0x1(R6)
        NOP
        CMP  R4, R1
        LDM  R7, 0x0
        JZ   hz1
        LDM  R7, 0x1
hz1:
        STD  R7, 0xB05(R0)
        SWAP R1, R3
        ADD  R7, R1, R2
        CMP  R2, R3
        LDM  R5, 0x0
        JC   hz2
        LDM  R5, 0x1
hz2:
        STD  R5, 0xB06(R0)
        SHR  R4, 0x1D
        LDM  R7, 0xBA07
        ADD  R3, R5, R5
        SHR  R4, 0x1F
        STD  R4, 0xB07(R0)
        IN   R4
        ADD  R3, R4, R5
        STD  R3, 0xB08(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB09(R0)
        ADD  R2, R5, R3
        SUB  R3, R2, R5
        STD  R3, 0xB0A(R0)
        LDM  R7, 0x1
        LDM  R2, 0x916E
        ADD  R3, R7, R2
        MOV  R4, R7
        MOV  R7, R3
        NOP
        INT  0
        JC   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB0B(R0)
        LDM  R5, 0x929
        ADD  R1, R7, R3
        NOP
        LDM  R2, 0xAD4C
        LDD  R1, 0xD(R5)
        STD  R1, 0xB0C(R0)
        LDD  R2, 0xA86(R0)
        IADD R1, R7, 0xDCE0
        ADD  R5, R4, R4
        LDD  R1, 0x6(R2)
        STD  R1, 0xB0D(R0)
        AND  R4, R7, R3
        LDD  R5, 0xD(R6)
        LDM  R2, 0x9675
        ADD  R3, R4, R5
        STD  R3, 0xB0E(R0)
        ADD  R4, R5, R2
        ADD  R2, R5, R7
        LDM  R7, 0x8CC2
        IADD R1, R3, 0x1A5
        SWAP R4, R3
        STD  R3, 0xB0F(R0)
        STD  R4, 0xB10(R0)
        SUB  R3, R1, R1
        LDD  R1, 0x1D(R6)
        LDD  R4, 0xB(R6)
        IADD R2, R7, 0xE361
        AND  R5, R5, R3
        STD  R5, 0xB11(R0)
        IN   R2
        IADD R5, R3, 0xE962
        LDM  R4, 0x3C79
        PUSH R2
        POP  R7
        STD  R7, 0xB12(R0)
        PUSH R3
        NOP
        IADD R4, R5, 0x43BA
        POP  R2
        NOP
        MOV  R3, R7
        LDM  R7, 0x501E
        ADD  R1, R2, R5
        STD  R1, 0xB13(R0)
        LDM  R0, 0x131A
        ADD  R3, R0, R4
        LDM  R0, 0
        LDM  R1, 0x188E
        IADD R5, R5, 0x6480
        ADD  R2, R4, R1
        MOV  R4, R3
        STD  R4, 0xB14(R0)
        AND  R4, R5, R2
        MOV  R2, R1
        SHL  R4, 0x1A
        STD  R4, 0xB15(R0)
        PUSH R4
        ADD  R4, R1, R1
        MOV  R1, R5
        POP  R3
        LDM  R7, 0x55AC
        NOP
        MOV  R1, R3
        STD  R1, 0xB16(R0)
        IN   R5
        LDD  R2, 0xC(R6)
        STD  R3, 0xB(R5)
        LDM  R7, 0x6ADB
        ADD  R5, R3, R4
        SUB  R3, R1, R7
        STD  R3, 0xB17(R0)
        SHL  R5, 0x9
        NOP
        NOP
        AND  R2, R1, R5
        STD  R2, 0xB18(R0)
        MOV  R2, R4
        ADD  R4, R4, R5
        NOP
        IADD R4, R5, 0xF91
        SHR  R2, 0x2
        STD  R2, 0xB19(R0)
        LDM  R5, 0x900
        LDM  R1, 0x4511
        ADD  R3, R4, R2
        LDM  R7, 0xA318
        LDD  R3, 0x3(R5)
        STD  R3, 0xB1A(R0)
        LDM  R0, 0xC191
        ADD  R5, R0, R7
        LDM  R0, 0
        IADD R1, R4, 0x4BD5
        AND  R1, R5, R3
        STD  R1, 0xB1B(R0)
        IADD R5, R6, 0x3F
        MOV  R1, R7
        LDD  R1, 0x7(R5)
        STD  R1, 0xB1C(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB1D(R0)
        STD  R4, 0xB1E(R0)
        INC  R4
        OUT  R4
        INC  R3
        LDD  R1, 0x9(R6)
        LDD  R1, 0x2(R6)
        SWAP R4, R3
        STD  R4, 0xB1F(R0)
        STD  R3, 0xB20(R0)
        SHL  R1, 0xD
        NOP
        SUB  R3, R1, R3
        STD  R3, 0xB21(R0)
        PUSH R2
        NOP
        LDD  R2, 0xE(R6)
        POP  R1
        MOV  R2, R3
        SUB  R3, R5, R1
        STD  R3, 0xB22(R0)
        SUB  R3, R2, R1
        INT  0
        CMP  R3, R7
        LDM  R1, 0x0
        JC   hz4
        LDM  R1, 0x1
hz4:
        STD  R1, 0xB23(R0)
        LDD  R5, 0xA8C(R0)
        ADD  R3, R4, R3
        LDD  R1, 0x3(R5)
        STD  R1, 0xB24(R0)
        LDD  R1, 0xA82(R0)
        MOV  R3, R2
        IADD R5, R3, 0x83F2
        STD  R2, 0x5(R1)
        MOV  R1, R4
        MOV  R2, R5
        LDM  R7, 0x7389
        NOT  R1
        STD  R1, 0xB25(R0)
        LDM  R2, 0x3450
        INT  1
        AND  R3, R2, R3
        STD  R3, 0xB26(R0)
        SWAP R7, R5
        NOP
        ADD  R1, R7, R5
        STD  R1, 0xB27(R0)
        IADD R2, R7, 0x4D3B
        IADD R7, R1, 0xCAC5
        LDM  R7, 0x535E
        SHL  R2, 0x12
        STD  R2, 0xB28(R0)
        IN   R3
        LDM  R1, 0xCEDB
        LDM  R1, 0x7D4B
        STD  R4, 0x5(R3)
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
0x00000934
0x04A14A8A
0x0000092D
0x26DCB4AE
0x0000090C
0x61445E7D
0x00000927
0x196686A9
0x00000914
0x473FE3F0
0x0000093D
0xE822BDE5
0x00000921
0x465A4B76
0x00000916
0xDEDED3AA
0x0000091E
0xE7680133
0x00000913
0xEC5C59EA
0x0000093D
0xA9C66C16
0x0000092C
0x767BB739
0x00000909
0xDB7F6799
0x00000915
0xAE6D7269
0x0000092F
0x1641A106
0x00000904
0xBA56236F
