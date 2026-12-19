; ==========================================================================
; Program 447: Random stress 17
; Family: random   variant: -
; IN.PORT = 1929A92C
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=91E  R2=2544  R3=19  R4=0  R5=FFFFA78D  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(6): 900 91E 2544 19 0 FFFFA78D
;   instructions executed: 397
; ==========================================================================
; Random stress 17
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x3578
        LDM  R2, 0xC2B0
        LDM  R3, 0x7075
        LDM  R4, 0xF4F2
        LDM  R5, 0x1F50
        CALL rs1
        NOP
        LDM  R3, 0xB63F
        SWAP R1, R1
        IADD R3, R6, 0x2
        LDM  R1, 0xFFD6
        LDD  R1, 0x9(R3)
        INC  R5
        SHL  R3, 0x11
        SUB  R2, R1, R2
        PUSH R4
        SUB  R2, R0, R2
        IADD R2, R2, 0xF76
        POP  R3
        JC   rn1
        LDM  R4, 0x755A
        IN   R5
        INC  R5
rn1:
        IADD R2, R6, 0xE
        LDM  R3, 0x19
        STD  R7, 0xE(R2)
        JN   rn2
        NOP
        STD  R1, 0x31(R6)
        INC  R5
        LDM  R3, 0xBA65
rn2:
        LDM  R7, 0x4
rn3:
        SUB  R1, R4, R4
        JZ   rn5
        MOV  R2, R4
        ADD  R1, R1, R2
rn5:
        IADD R2, R6, 0x13
        LDD  R2, 0xD(R2)
        ADD  R5, R2, R5
        NOP
        IN   R5
        JMP  rn6
        ADD  R4, R4, R4
rn6:
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        NOP
        IN   R4
        LDM  R5, 0x4CF6
        JN   rn7
        SHR  R3, 0x4
        SUB  R2, R4, R7
rn7:
        IADD R5, R6, 0x2C
        LDM  R1, 0x1E
        LDM  R4, 0xFFF7
        STD  R0, 0x9(R5)
        SUB  R1, R4, R4
        JC   rn8
        SUB  R2, R7, R5
rn8:
        IADD R2, R6, 0x9
        LDD  R3, 0x5(R2)
        SETC
        SHL  R5, 0x12
        CALL rs1
        INC  R1
        SHR  R1, 0x6
        PUSH R6
        NOT  R5
        SUB  R3, R0, R3
        POP  R5
        LDD  R4, 0x26(R6)
        ADD  R4, R4, R3
        SHL  R1, 0x1E
        JZ   rn9
        LDM  R5, 0xCAAF
rn9:
        CMP  R3, R5
        SUB  R1, R0, R6
        IADD R1, R6, 0x8
        LDM  R4, 0x24
        STD  R0, 0x8(R1)
        OUT  R6
        NOP
        JN   rn10
        AND  R4, R2, R6
        SETC
        IADD R5, R7, 0xF91D
        ADD  R1, R5, R3
rn10:
        AND  R1, R1, R5
        LDD  R4, 0x3A(R6)
        JC   rn11
        ADD  R3, R3, R6
        ADD  R2, R7, R6
        ADD  R4, R4, R6
rn11:
        SHR  R3, 0x1B
        LDD  R2, 0x1D(R6)
        NOT  R2
        PUSH R6
        SETC
        MOV  R4, R0
        POP  R4
        SUB  R4, R6, R4
        SHR  R2, 0x14
        PUSH R4
        POP  R1
        LDM  R7, 0x2
rn12:
        IADD R1, R6, 0x20
        LDM  R2, 0xFFB7
        LDD  R4, 0xB(R1)
        JC   rn14
        LDD  R5, 0xF(R6)
        IADD R4, R2, 0x3144
        LDD  R2, 0x2C(R6)
        MOV  R2, R4
rn14:
        MOV  R1, R6
        LDD  R1, 0x2E(R6)
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        STD  R1, 0x9(R6)
        IADD R5, R6, 0x2D
        STD  R7, 0x2(R5)
        NOT  R5
        STD  R4, 0x31(R6)
        INT  0
        SWAP R3, R5
        LDD  R3, 0x30(R6)
        JN   rn15
        STD  R4, 0x34(R6)
        LDD  R5, 0x4(R6)
rn15:
        JZ   rn16
        SWAP R4, R2
rn16:
        STD  R5, 0x1C(R6)
        SUB  R3, R2, R3
        SUB  R3, R1, R3
        SETC
        SUB  R4, R3, R2
        IADD R1, R6, 0x1E
        LDM  R4, 0x12
        LDD  R3, 0x6(R1)
        IADD R4, R6, 0x17
        STD  R3, 0xD(R4)
        LDM  R7, 0x2
rn17:
        STD  R1, 0x3D(R6)
        SUB  R1, R5, R1
        INT  1
        AND  R4, R3, R6
        PUSH R7
        SWAP R1, R2
        NOP
        POP  R2
        SHL  R1, 0x14
        IADD R7, R7, -0x1
        JZ   rn18
        JMP  rn17
rn18:
        IADD R3, R6, 0x19
        LDM  R1, 0x50
        LDM  R4, 0x2F
        LDD  R3, 0xA(R3)
        IADD R4, R6, 0x28
        LDM  R5, 0xFFEC
        LDD  R2, 0xB(R4)
        IADD R4, R6, 0x2A
        STD  R1, 0x7(R4)
        JN   rn19
        ADD  R5, R5, R2
        ADD  R2, R4, R4
        LDM  R5, 0xC66E
rn19:
        JN   rn20
        STD  R1, 0x8(R6)
        SUB  R3, R6, R5
rn20:
        PUSH R5
        LDD  R5, 0xF(R6)
        STD  R0, 0x16(R6)
        POP  R5
        STD  R2, 0x22(R6)
        CALL rs1
        ADD  R1, R1, R7
        STD  R1, 0x1A(R6)
        JC   rn21
        SETC
rn21:
        NOT  R2
        IADD R4, R6, 0x22
        STD  R6, 0xD(R4)
        SHL  R2, 0x17
        SHL  R4, 0x4
        IADD R4, R3, 0xF41E
        CALL rs1
        IADD R4, R6, 0xF
        LDD  R4, 0xC(R4)
        CMP  R4, R1
        AND  R5, R7, R0
        LDD  R1, 0x35(R6)
        MOV  R4, R2
        SHR  R2, 0x11
        STD  R0, 0x16(R6)
        MOV  R2, R4
        PUSH R3
        NOP
        SUB  R3, R3, R6
        SHL  R1, 0x8
        POP  R3
        SWAP R2, R4
        PUSH R3
        POP  R3
        PUSH R7
        INC  R5
        CMP  R5, R7
        SUB  R2, R0, R5
        POP  R4
        SHR  R1, 0xC
        LDM  R7, 0x4
rn22:
        SETC
        SETC
        JZ   rn24
        MOV  R3, R5
        SUB  R2, R7, R2
        STD  R2, 0xB(R6)
rn24:
        AND  R4, R7, R6
        IADD R1, R6, 0x18
        LDM  R5, 0xFFEB
        LDD  R3, 0x6(R1)
        LDD  R5, 0x1E(R6)
        JZ   rn25
        INC  R1
rn25:
        IADD R7, R7, -0x1
        JZ   rn23
        JMP  rn22
rn23:
        CMP  R0, R6
        CMP  R4, R7
        CALL rs1
        SHL  R2, 0x1E
        LDM  R5, 0xA78D
        LDM  R2, 0x2544
        JN   rn26
        ADD  R4, R4, R4
        IADD R1, R5, 0x76D2
rn26:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        MOV  R5, R4
        IADD R1, R6, 0x1E
        LDM  R5, 0x37
        LDM  R3, 0x19
        LDD  R5, 0xB(R1)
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
0x274F63FE
0x468CCB1C
0xB491BC5F
0x50EC6AC7
0x9296AD40
0xB35C8E7A
0xC4AA1C8A
0x6A47AFB5
0xC2CF550B
0x49200FAC
0x4493AD0B
0x4B766F7C
0x825D77BB
0xBB325B37
0x47091D80
0x54C2925E
0xECA704C1
0xFB9AF4B1
0x83C0FAA9
0x64D58F41
0x5FD19A74
0x3D161DA9
0x97515605
0x0ABB3EC0
0x0DA03210
0xB3112EE0
0x49CB9379
0x69204F06
0x653EBD29
0xED558AFA
0xE0C84354
0xFA9C9C37
0xB08345FD
0x5FAF8BAA
0x23DE31AC
0xCB696CE7
0xE2F85DBF
0x234974A5
0x8E2D3EB0
0x4F6390E5
0x3013AEEF
0x4A5FBCCB
0x159D3F7A
0x94E3AA68
0xD6331A5E
0xC0CC9B85
0x08585606
0x507CBBF5
0xE8280BA6
0x742B2B87
0x676683E6
0x9B4CF25A
0x86FAF046
0x0C52F686
0xB3467FE5
0xB8DDECC6
0x1CD9039C
0x2AACA466
0x5AB70F1C
0xBFB7DA7E
0xC67A164D
0x0F15D2C5
0xE149532B
0x2D31D8CB
