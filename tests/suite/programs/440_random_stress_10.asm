; ==========================================================================
; Program 440: Random stress 10
; Family: random   variant: -
; IN.PORT = 90BF63C8
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=90BF63C8  R3=BE4F8000  R4=0  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(15): 867FDABB 6F40933C 90BF63C7 6F40933B 90BF63C6 90BF63C8 92D 0 1 0 0 90BF63C8 BE4F8000 0 0
;   instructions executed: 775
; ==========================================================================
; Random stress 10
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBAB5
        LDM  R2, 0x2B6E
        LDM  R3, 0x1DA1
        LDM  R4, 0xA031
        LDM  R5, 0x6860
        SHR  R2, 0x1F
        PUSH R5
        POP  R1
        PUSH R7
        POP  R3
        JC   rn1
        ADD  R3, R6, R7
        SWAP R3, R4
        AND  R2, R3, R5
        IADD R2, R3, 0x17BC
rn1:
        JN   rn2
        CMP  R2, R4
        NOT  R4
        LDM  R1, 0x5B7D
        ADD  R5, R0, R3
rn2:
        IN   R4
        IADD R1, R6, 0x30
        LDM  R2, 0xFFE3
        LDD  R3, 0xF(R1)
        IADD R1, R5, 0x99E2
        LDM  R7, 0x5
rn3:
        NOT  R4
        SWAP R1, R1
        JZ   rn5
        OUT  R3
        STD  R4, 0x2F(R6)
        SHL  R2, 0x12
rn5:
        INT  0
        PUSH R0
        STD  R7, 0x28(R6)
        SUB  R4, R4, R6
        ADD  R4, R4, R7
        POP  R5
        NOT  R1
        AND  R3, R4, R4
        JZ   rn6
        SHL  R1, 0x1B
rn6:
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        SETC
        IADD R5, R6, 0x8
        LDM  R3, 0xFFE5
        STD  R4, 0x5(R5)
        CALL rs1
        PUSH R0
        POP  R3
        IADD R3, R6, 0xA
        LDM  R5, 0xFFB4
        LDM  R5, 0x59
        LDD  R5, 0x5(R3)
        PUSH R0
        NOT  R5
        ADD  R2, R7, R0
        POP  R2
        INC  R3
        IN   R4
        STD  R5, 0x36(R6)
        ADD  R5, R5, R4
        JZ   rn7
        ADD  R2, R0, R6
        OUT  R4
        LDD  R5, 0x7(R6)
rn7:
        LDM  R7, 0x4
rn8:
        PUSH R1
        POP  R1
        PUSH R1
        POP  R1
        PUSH R7
        ADD  R3, R3, R4
        CMP  R0, R7
        IN   R2
        POP  R4
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        IADD R2, R6, 0x22
        LDM  R1, 0xFFC6
        LDD  R4, 0x4(R2)
        IADD R1, R2, 0xB5A5
        LDM  R7, 0x6
rn10:
        ADD  R3, R2, R3
        STD  R2, 0x27(R6)
        AND  R3, R7, R1
        IADD R4, R6, 0x18
        LDM  R1, 0x15
        LDM  R5, 0x53
        LDD  R2, 0xB(R4)
        INT  0
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        LDM  R7, 0x3
rn12:
        CMP  R5, R6
        NOT  R3
        STD  R7, 0x2F(R6)
        LDD  R4, 0x3A(R6)
        JZ   rn14
        SUB  R2, R3, R7
rn14:
        PUSH R6
        ADD  R1, R1, R6
        POP  R5
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        JC   rn15
        AND  R4, R7, R7
        AND  R3, R4, R6
        AND  R4, R3, R0
        IADD R4, R3, 0x5A86
rn15:
        IADD R5, R6, 0x2C
        LDD  R5, 0xE(R5)
        SHL  R4, 0xE
        IADD R5, R6, 0x2E
        LDM  R1, 0x5F
        STD  R1, 0x4(R5)
        NOT  R5
        LDM  R7, 0x4
rn16:
        JC   rn18
        STD  R5, 0x21(R6)
        CMP  R0, R6
rn18:
        IADD R5, R6, 0x2D
        STD  R3, 0xB(R5)
        INC  R2
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        STD  R1, 0x38(R6)
        LDD  R2, 0x10(R6)
        STD  R2, 0x1A(R6)
        STD  R2, 0xB(R6)
        PUSH R1
        POP  R4
        PUSH R1
        SUB  R2, R4, R1
        LDM  R3, 0xA615
        POP  R2
        PUSH R5
        POP  R2
        MOV  R1, R2
        INT  0
        OUT  R4
        NOP
        SUB  R1, R3, R5
        IADD R2, R6, 0x16
        STD  R3, 0x4(R2)
        IADD R2, R6, 0x11
        STD  R5, 0x4(R2)
        STD  R2, 0x1E(R6)
        AND  R3, R6, R0
        PUSH R7
        IADD R4, R0, 0xAC50
        INC  R5
        POP  R1
        OUT  R1
        PUSH R5
        SUB  R4, R7, R2
        SHR  R2, 0x6
        POP  R2
        INT  0
        STD  R2, 0xE(R6)
        CMP  R2, R6
        SUB  R1, R3, R7
        STD  R6, 0x9(R6)
        PUSH R0
        POP  R5
        SETC
        IADD R4, R6, 0x1
        LDM  R5, 0x5E
        STD  R2, 0x2(R4)
        CALL rs1
        IADD R3, R6, 0x2
        LDD  R2, 0x3(R3)
        MOV  R1, R7
        MOV  R2, R3
        LDM  R3, 0x516C
        LDM  R7, 0x1
rn19:
        AND  R2, R6, R7
        ADD  R3, R3, R6
        NOT  R5
        CALL rs1
        OUT  R4
        NOP
        IADD R7, R7, -0x1
        JZ   rn20
        JMP  rn19
rn20:
        STD  R7, 0x8(R6)
        ADD  R4, R4, R1
        SWAP R1, R2
        CALL rs1
        PUSH R7
        SUB  R4, R1, R4
        INC  R1
        ADD  R4, R4, R6
        POP  R3
        LDM  R7, 0x1
rn21:
        CMP  R5, R0
        SUB  R4, R2, R6
        JC   rn23
        NOT  R5
rn23:
        SHL  R1, 0x8
        IADD R7, R7, -0x1
        JZ   rn22
        JMP  rn21
rn22:
        SETC
        IADD R2, R6, 0x15
        LDM  R4, 0xD
        LDD  R5, 0x7(R2)
        IADD R2, R6, 0x2F
        LDM  R5, 0x29
        STD  R1, 0xE(R2)
        NOP
        IN   R1
        PUSH R4
        POP  R1
        IADD R4, R6, 0xE
        LDM  R2, 0x48
        LDD  R5, 0xF(R4)
        ADD  R1, R1, R6
        IADD R5, R6, 0x13
        LDD  R1, 0xD(R5)
        LDD  R5, 0x24(R6)
        NOT  R3
        SUB  R5, R4, R5
        JC   rn24
        STD  R2, 0x11(R6)
        ADD  R5, R6, R7
        LDD  R2, 0x2(R6)
        LDD  R2, 0x14(R6)
rn24:
        AND  R3, R0, R3
        JMP  rn25
        SHR  R1, 0x1A
        OUT  R3
        IADD R4, R7, 0x67C
        SHL  R5, 0x1C
rn25:
        CALL rs1
        IADD R1, R6, 0x5
        LDM  R4, 0xFFF3
        LDM  R2, 0xFFFB
        STD  R4, 0x7(R1)
        MOV  R5, R7
        SHL  R4, 0x2
        OUT  R5
        SUB  R5, R5, R5
        SUB  R1, R1, R1
        LDM  R4, 0x3F9C
        LDD  R3, 0x2C(R6)
        SUB  R4, R2, R2
        STD  R5, 0x7(R6)
        SHL  R3, 0xD
        IN   R2
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        JC   rn26
        STD  R4, 0x9(R6)
        SHR  R4, 0x8
        SWAP R5, R1
rn26:
        INT  0
        PUSH R7
        SHL  R2, 0x17
        AND  R4, R5, R3
        IADD R5, R0, 0xBDBB
        POP  R4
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
0x7ED9E829
0xFFFBE125
0x88DE74F3
0x2BA56980
0xAE606EEC
0xA554231E
0x088FEE59
0x9152B0D9
0x5B2C8B64
0x8E3AC7E5
0x2769968F
0xEA9A8C63
0xBDDFACC9
0x21E00336
0x8B2CAF1B
0x74BC2090
0xAF8A36AC
0x28E1CEFD
0x0BC3533D
0x6E0D86DA
0xC5FED5FC
0xFE703222
0x8DEDBA04
0x241B83D6
0x8FDE85A4
0xFED9E743
0xB7964E06
0xB5073D30
0x0823A70A
0x1D03078A
0x436D2C83
0xD79709B7
0xA57255E6
0xE8B1E3A8
0x982120DE
0x79B3B55A
0xC1A26EED
0xC53F675E
0x1DEF1FB1
0x85203171
0xE672ACBD
0x7AFC7306
0xF9CA8C08
0x79AB1FDB
0xF855F27C
0xC76489CA
0xBAB2BB11
0x182871A1
0x0DE590E2
0xD6045187
0xCCFF77A1
0xF9762820
0xF60C0902
0xE0140FB2
0xE00DF89B
0x145A5F66
0x4632421B
0x9031D76A
0xC3DA8F93
0x744E568B
0xE66EF963
0xFAB11831
0xF32EB564
0x867FDABB
