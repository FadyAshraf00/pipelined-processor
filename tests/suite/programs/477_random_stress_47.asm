; ==========================================================================
; Program 477: Random stress 47
; Family: random   variant: -
; IN.PORT = D522721B
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFD4  R2=0  R3=DAA00000  R4=989BB780  R5=EA0EF1E7  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=110  OUT(10): 7D89 FFFF8276 900 0 0 FFFFFFD4 0 DAA00000 989BB780 EA0EF1E7
;   instructions executed: 700
; ==========================================================================
; Random stress 47
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF33A
        LDM  R2, 0x5E0E
        LDM  R3, 0xE9A5
        LDM  R4, 0xDB5A
        LDM  R5, 0x4880
        IADD R1, R3, 0xE200
        JN   rn1
        NOP
        LDD  R4, 0xA(R6)
        SWAP R1, R1
        IN   R1
rn1:
        IADD R3, R2, 0x1F7B
        JZ   rn2
        LDD  R4, 0x1E(R6)
        SUB  R1, R2, R1
rn2:
        IN   R4
        SETC
        CALL rs2
        JZ   rn3
        NOT  R4
        OUT  R3
        SETC
rn3:
        INT  1
        STD  R3, 0x1D(R6)
        PUSH R3
        POP  R4
        LDD  R5, 0x1F(R6)
        STD  R1, 0x2E(R6)
        NOT  R3
        ADD  R1, R1, R4
        SWAP R5, R2
        PUSH R2
        STD  R6, 0x3D(R6)
        OUT  R3
        SHR  R4, 0x1B
        POP  R5
        JMP  rn4
        IADD R5, R7, 0x5B33
        STD  R5, 0x0(R6)
        IN   R1
        LDD  R5, 0x3A(R6)
rn4:
        SHL  R1, 0x4
        INT  1
        MOV  R2, R4
        SHR  R3, 0x1E
        SHL  R5, 0xD
        NOP
        SETC
        PUSH R0
        SHL  R2, 0x11
        LDM  R4, 0xD877
        SHR  R5, 0x2
        POP  R1
        IADD R5, R6, 0x28
        LDM  R4, 0x35
        LDD  R4, 0x0(R5)
        JN   rn5
        CMP  R3, R2
        ADD  R1, R1, R5
rn5:
        INT  1
        PUSH R6
        POP  R2
        LDM  R7, 0x5
rn6:
        LDD  R1, 0xF(R6)
        ADD  R3, R3, R5
        SUB  R3, R0, R3
        MOV  R2, R5
        CALL rs3
        JC   rn8
        LDD  R3, 0x5(R6)
        SHR  R4, 0x11
rn8:
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        PUSH R2
        ADD  R3, R5, R3
        SHR  R2, 0x15
        NOP
        POP  R5
        LDD  R1, 0x35(R6)
        IADD R4, R6, 0x9
        LDD  R5, 0x6(R4)
        SHL  R5, 0x1E
        IADD R4, R7, 0xEC5D
        CALL rs2
        PUSH R7
        SUB  R1, R2, R6
        MOV  R5, R2
        OUT  R6
        POP  R5
        STD  R3, 0x22(R6)
        SHR  R3, 0x2
        JZ   rn9
        AND  R5, R7, R4
        AND  R4, R6, R4
        SHL  R2, 0x12
rn9:
        CALL rs3
        NOT  R4
        OUT  R5
        IADD R2, R6, 0x2E
        LDM  R1, 0xFFDC
        LDM  R5, 0xFFB5
        LDD  R4, 0x5(R2)
        JZ   rn10
        IN   R3
        LDD  R3, 0x37(R6)
        SHL  R5, 0x7
        SHL  R1, 0x14
rn10:
        AND  R3, R3, R7
        JZ   rn11
        IADD R4, R3, 0x45EC
        INC  R1
        ADD  R3, R4, R3
        IN   R5
rn11:
        CMP  R1, R0
        MOV  R2, R6
        INT  1
        CALL rs2
        IADD R4, R1, 0x12F4
        SHL  R5, 0x1D
        ADD  R3, R3, R1
        SUB  R4, R1, R4
        CMP  R4, R3
        ADD  R3, R3, R6
        CALL rs2
        JMP  rn12
        INC  R2
        OUT  R6
        OUT  R6
        OUT  R6
rn12:
        INC  R1
        LDM  R7, 0x5
rn13:
        INT  1
        SWAP R3, R1
        SETC
        CALL rs1
        PUSH R4
        AND  R5, R1, R2
        NOT  R2
        STD  R0, 0x13(R6)
        POP  R2
        PUSH R2
        STD  R5, 0xD(R6)
        SHR  R4, 0x11
        POP  R4
        IADD R7, R7, -0x1
        JZ   rn14
        JMP  rn13
rn14:
        PUSH R0
        POP  R1
        INT  0
        AND  R4, R1, R6
        NOP
        SUB  R1, R3, R1
        STD  R3, 0x3F(R6)
        CALL rs3
        SUB  R4, R3, R7
        IADD R3, R6, 0x27
        LDD  R1, 0x5(R3)
        SWAP R1, R1
        ADD  R3, R1, R5
        INT  0
        LDD  R4, 0x1F(R6)
        IN   R4
        SWAP R1, R4
        JZ   rn15
        SETC
rn15:
        CALL rs3
        AND  R3, R7, R6
        INT  1
        IADD R5, R6, 0x2B
        LDM  R3, 0x3B
        LDM  R3, 0xFFEA
        STD  R0, 0x6(R5)
        ADD  R3, R3, R3
        OUT  R7
        NOT  R5
        STD  R4, 0x8(R6)
        INC  R2
        STD  R1, 0x12(R6)
        IN   R2
        IADD R2, R6, 0xB
        LDD  R4, 0xF(R2)
        CALL rs1
        LDM  R7, 0x1
rn16:
        JZ   rn18
        ADD  R1, R1, R5
        LDM  R2, 0x8986
        LDD  R4, 0xB(R6)
rn18:
        INC  R1
        SETC
        ADD  R4, R4, R4
        CALL rs3
        ADD  R2, R3, R5
        PUSH R4
        SWAP R3, R4
        POP  R3
        MOV  R5, R2
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        CALL rs1
        SUB  R5, R0, R2
        IADD R3, R3, 0xD1B3
        IADD R3, R6, 0x1B
        LDD  R5, 0x4(R3)
        SWAP R4, R2
        PUSH R2
        SWAP R4, R3
        SHL  R3, 0x10
        LDM  R1, 0x7F36
        POP  R2
        INT  0
        SWAP R2, R1
        CALL rs2
        SHL  R3, 0x2
        PUSH R7
        SETC
        POP  R2
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INT  0
        INT  0
        RET
rs2:
        JC   rn19
        MOV  R2, R4
rn19:
        SHR  R2, 0x6
        IADD R2, R6, 0x1A
        LDD  R4, 0x1(R2)
        RET
rs3:
        ADD  R3, R6, R5
        PUSH R7
        POP  R2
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
0x1254D226
0x34433F6B
0x617D8EBB
0x1C512CC5
0x98B74D66
0x38F49CB7
0x5FF90EB1
0xC12B8FA5
0xF14A28CD
0x3F682CB8
0xB182221D
0x1876E6CE
0xBC47E83D
0x7F79DE18
0xF9EBA984
0x91B1CDBD
0xB9850D20
0x8CD0FFC6
0x44F3BDFA
0x13D8730E
0xDA23B7D0
0xFFD40F35
0xD9307463
0x4C9B5555
0x17B89F0E
0x93C08B45
0x4FB5372F
0x989BB780
0xBD7996BE
0x71C3F413
0x139CD390
0xEA0EF1E7
0x21E8BFAF
0xE69D7B86
0xFDFC6CD6
0xE3A5750B
0x67218203
0xB6A04514
0x079ADC9D
0xF23C2B3B
0x86EE6C67
0x688BE712
0x6B33C254
0x0AB4E9B5
0x52566A21
0x2CD4BE6B
0x656B4287
0xAF4D1CEB
0xED16CADB
0x7BCBE0D1
0x9372B667
0x65474F80
0x91A68EC2
0x22CF442E
0x33A52BEB
0xDAACCCCA
0x5976F863
0xF87A9E06
0xA601E3DA
0xC736CF74
0xFDE02A9E
0x61039B3D
0xD24B750F
0x97567E07
