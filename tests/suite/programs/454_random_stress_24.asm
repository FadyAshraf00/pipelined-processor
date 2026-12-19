; ==========================================================================
; Program 454: Random stress 24
; Family: random   variant: -
; IN.PORT = 8584A3BB
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=1E9D9B44  R3=FFFFFFFA  R4=FFFFFF5  R5=13  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(12): 0 FFFFC1F3 0 A0F 6 58CB 900 0 1E9D9B44 FFFFFFFA FFFFFF5 13
;   instructions executed: 495
; ==========================================================================
; Random stress 24
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xAFCB
        LDM  R2, 0x8369
        LDM  R3, 0x49B
        LDM  R4, 0x93F6
        LDM  R5, 0xFE53
        CALL rs2
        IADD R1, R6, 0x26
        LDM  R3, 0x5E
        LDD  R1, 0xC(R1)
        SUB  R5, R5, R1
        IADD R3, R6, 0x22
        LDM  R1, 0xFFF2
        LDD  R1, 0x2(R3)
        SWAP R4, R4
        JN   rn1
        LDD  R2, 0x34(R6)
        MOV  R1, R1
        STD  R1, 0x8(R6)
rn1:
        PUSH R3
        SWAP R2, R4
        INC  R3
        POP  R3
        IADD R4, R6, 0x14
        LDM  R1, 0x31
        LDM  R3, 0xFFAF
        LDD  R3, 0xB(R4)
        IN   R1
        IN   R4
        IADD R2, R6, 0x14
        LDM  R3, 0x8
        LDM  R4, 0xFFBB
        LDD  R4, 0x9(R2)
        LDD  R1, 0x2A(R6)
        JZ   rn2
        SHR  R5, 0x14
        MOV  R2, R3
        LDD  R2, 0x1B(R6)
        NOT  R5
rn2:
        IN   R3
        LDM  R7, 0x3
rn3:
        JN   rn5
        SUB  R3, R4, R5
        STD  R3, 0xB(R6)
        MOV  R4, R5
        SHL  R2, 0xD
rn5:
        IADD R3, R6, 0x29
        STD  R1, 0x8(R3)
        INC  R3
        STD  R7, 0x38(R6)
        STD  R5, 0x12(R6)
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        JN   rn6
        SHR  R2, 0x8
        SUB  R2, R3, R2
        ADD  R3, R0, R5
        CMP  R6, R6
rn6:
        PUSH R4
        NOT  R3
        IADD R4, R4, 0x509B
        POP  R2
        NOP
        INT  0
        STD  R1, 0x38(R6)
        NOP
        JN   rn7
        ADD  R2, R2, R2
        LDM  R2, 0xC1F3
        NOT  R1
        AND  R3, R2, R7
rn7:
        IADD R3, R1, 0xDDB2
        OUT  R7
        PUSH R6
        SETC
        CMP  R4, R3
        POP  R3
        JZ   rn8
        OUT  R2
rn8:
        SHR  R5, 0x7
        STD  R3, 0x31(R6)
        INT  1
        JN   rn9
        LDD  R1, 0x28(R6)
        INC  R3
rn9:
        LDD  R5, 0x19(R6)
        SWAP R3, R2
        AND  R5, R3, R6
        JC   rn10
        SHL  R3, 0x19
rn10:
        STD  R6, 0xD(R6)
        ADD  R2, R6, R6
        INT  0
        INC  R5
        INC  R3
        IADD R1, R3, 0xFE1F
        SUB  R2, R3, R2
        NOT  R5
        IADD R3, R4, 0x6DFD
        IADD R3, R6, 0x28
        LDD  R4, 0xB(R3)
        JC   rn11
        IADD R2, R4, 0x2AF2
        OUT  R7
rn11:
        SUB  R5, R0, R5
        PUSH R5
        LDD  R4, 0x2D(R6)
        POP  R2
        IADD R1, R6, 0xD
        LDD  R4, 0xB(R1)
        PUSH R4
        POP  R3
        JN   rn12
        ADD  R2, R7, R6
rn12:
        PUSH R7
        POP  R3
        JC   rn13
        AND  R3, R6, R6
        ADD  R5, R5, R1
        OUT  R5
rn13:
        IADD R2, R6, 0x16
        LDM  R5, 0x6
        LDM  R1, 0xFFD8
        STD  R3, 0x2(R2)
        SUB  R4, R3, R3
        LDD  R1, 0x1(R6)
        PUSH R7
        ADD  R4, R4, R7
        OUT  R5
        POP  R2
        PUSH R7
        IN   R2
        STD  R3, 0xB(R6)
        POP  R2
        PUSH R5
        MOV  R5, R2
        INC  R3
        POP  R5
        CMP  R2, R0
        NOP
        SUB  R4, R5, R5
        STD  R2, 0x16(R6)
        NOP
        STD  R2, 0x3B(R6)
        LDD  R5, 0x12(R6)
        SUB  R4, R6, R2
        LDM  R5, 0x460D
        MOV  R2, R1
        IADD R1, R3, 0x4FCA
        IN   R4
        PUSH R1
        LDD  R1, 0x12(R6)
        POP  R5
        OUT  R5
        STD  R4, 0x16(R6)
        IADD R5, R6, 0x12
        STD  R3, 0xB(R5)
        OUT  R6
        LDM  R7, 0x2
rn14:
        IADD R1, R6, 0x16
        LDM  R4, 0x3A
        LDM  R3, 0xFFD3
        LDD  R3, 0x6(R1)
        INT  1
        PUSH R7
        POP  R5
        SETC
        SUB  R5, R3, R5
        LDD  R2, 0x27(R6)
        LDD  R3, 0x1F(R6)
        IADD R7, R7, -0x1
        JZ   rn15
        JMP  rn14
rn15:
        IADD R5, R5, 0xF8E2
        SUB  R2, R5, R2
        JN   rn16
        LDD  R1, 0x2B(R6)
        NOP
rn16:
        LDM  R7, 0x5
rn17:
        IADD R2, R4, 0xFD9B
        PUSH R3
        STD  R1, 0x21(R6)
        POP  R5
        IADD R4, R6, 0x30
        LDM  R1, 0x45
        STD  R4, 0x4(R4)
        INT  1
        IADD R7, R7, -0x1
        JZ   rn18
        JMP  rn17
rn18:
        JC   rn19
        OUT  R4
rn19:
        ADD  R3, R1, R7
        SWAP R1, R5
        MOV  R2, R2
        STD  R4, 0x4(R6)
        INC  R2
        CMP  R5, R5
        JZ   rn20
        NOT  R1
rn20:
        PUSH R2
        MOV  R2, R4
        NOP
        LDD  R2, 0x26(R6)
        POP  R4
        SHL  R3, 0x18
        IADD R1, R6, 0x2D
        LDM  R3, 0x4E
        LDM  R4, 0xFFAE
        LDD  R1, 0x6(R1)
        SETC
        SETC
        CALL rs3
        IADD R3, R6, 0x23
        LDM  R1, 0x5B
        LDM  R1, 0xFFD1
        LDD  R5, 0xF(R3)
        STD  R0, 0x2A(R6)
        SETC
        CALL rs2
        PUSH R6
        SETC
        POP  R5
        SUB  R3, R3, R1
        JZ   rn21
        SUB  R3, R6, R3
        INC  R5
rn21:
        JN   rn22
        AND  R3, R0, R7
        IN   R5
rn22:
        LDM  R7, 0x2
rn23:
        NOT  R3
        LDM  R1, 0x39C9
        PUSH R0
        POP  R3
        SHR  R1, 0x12
        IADD R2, R6, 0x2D
        LDM  R5, 0x13
        LDM  R3, 0xFFFA
        LDD  R2, 0x0(R2)
        IADD R7, R7, -0x1
        JZ   rn24
        JMP  rn23
rn24:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        PUSH R2
        LDD  R4, 0x1E(R6)
        POP  R4
        IADD R3, R6, 0x20
        LDM  R4, 0xFFD7
        LDM  R4, 0x4E
        LDD  R4, 0x8(R3)
        LDD  R1, 0x21(R6)
        RET
rs2:
        INC  R1
        SHR  R4, 0x4
        JZ   rn25
        STD  R2, 0x36(R6)
        ADD  R2, R5, R1
        MOV  R1, R3
        LDD  R1, 0x29(R6)
rn25:
        RET
rs3:
        INC  R2
        PUSH R5
        NOP
        ADD  R4, R4, R4
        POP  R1
        INT  1
        LDD  R2, 0x5(R6)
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
0x24BA714F
0x4CB7325D
0xDA4EEA88
0x525EB36F
0x086B7A44
0x35ECE980
0x06314D99
0x09547A93
0x2E9572E8
0x7D469816
0xE118AD0A
0x19F3303E
0xDA72ABCE
0x14C69559
0x0C9A29F9
0x8F4EE688
0xC55D25C6
0x171AB490
0xB8EB9046
0x0E42488E
0x93022C60
0x8C5EA411
0x9F76BDB8
0x938E64B4
0xA5510FF7
0x269C3284
0x96A35D97
0xFE20FF5F
0x23A68C13
0xEBF816DD
0x5BE4892D
0x3E4B5929
0x516D6F3D
0xF7742159
0x043C71EB
0x80BAE5D4
0xCFF9AED9
0x20722D52
0x5D24A7A1
0x9490E3E2
0x40CF62B6
0xD102E2BA
0x260570BC
0xF19E2B14
0x226F1C51
0x1E9D9B44
0x1FF43F3D
0xB325507E
0x4B07BC65
0xE683FAB1
0x55AEA80A
0xA0CB2582
0x3856EC79
0xC75ABF3C
0x0C71BA78
0x243491EC
0x1FDC2E3E
0x8B567080
0x5806513B
0x995B519B
0x4340E8DD
0x976AED23
0xDFD33986
0x44D51F20
