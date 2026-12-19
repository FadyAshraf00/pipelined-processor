; ==========================================================================
; Program 453: Random stress 23
; Family: random   variant: -
; IN.PORT = CE0C4B66
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFD1  R2=90D  R3=C6FEC773  R4=C6FED073  R5=92E  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(15): 5E59 FFFF8871 E9110FE8 0 900 0 0 0 0 0 FFFFFFD1 90D C6FEC773 C6FED073 92E
;   instructions executed: 583
; ==========================================================================
; Random stress 23
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xB0C5
        LDM  R2, 0x855
        LDM  R3, 0x778D
        LDM  R4, 0xB1D6
        LDM  R5, 0x5E59
        JZ   rn1
        OUT  R5
        INC  R1
rn1:
        PUSH R4
        POP  R2
        SUB  R5, R1, R0
        IADD R1, R6, 0x7
        LDM  R2, 0xFFAC
        LDD  R4, 0x7(R1)
        INC  R5
        STD  R5, 0x29(R6)
        INC  R4
        AND  R5, R3, R1
        JC   rn2
        LDD  R5, 0x35(R6)
        IN   R4
        SHR  R1, 0x1A
rn2:
        INC  R3
        PUSH R7
        NOT  R3
        POP  R5
        PUSH R5
        AND  R4, R0, R1
        SETC
        STD  R1, 0x20(R6)
        POP  R4
        NOP
        LDD  R4, 0x1F(R6)
        INT  0
        JN   rn3
        ADD  R4, R4, R2
rn3:
        LDM  R1, 0xDDA1
        PUSH R4
        SUB  R5, R3, R5
        LDD  R3, 0x18(R6)
        MOV  R4, R2
        POP  R4
        INT  1
        PUSH R5
        OUT  R5
        POP  R5
        INT  0
        PUSH R1
        POP  R4
        STD  R3, 0x10(R6)
        SUB  R1, R0, R1
        IADD R1, R6, 0x12
        LDD  R3, 0xC(R1)
        IADD R5, R7, 0x24B6
        SHR  R2, 0x15
        IADD R5, R2, 0x9F38
        CALL rs1
        INT  0
        IADD R3, R6, 0x1
        LDM  R1, 0x41
        STD  R6, 0x1(R3)
        SUB  R1, R4, R1
        SHR  R1, 0x12
        INC  R4
        JMP  rn4
        NOP
rn4:
        CALL rs1
        AND  R2, R4, R3
        NOP
        CALL rs1
        CALL rs2
        JC   rn5
        LDD  R2, 0x28(R6)
rn5:
        STD  R6, 0x37(R6)
        STD  R5, 0x23(R6)
        IADD R1, R0, 0x5A3E
        PUSH R6
        SHL  R5, 0x1C
        STD  R5, 0x2B(R6)
        POP  R4
        LDM  R1, 0x365F
        SUB  R5, R1, R5
        INT  0
        JC   rn6
        IADD R2, R5, 0x6263
        SETC
        STD  R2, 0x38(R6)
rn6:
        IADD R4, R6, 0x18
        LDM  R1, 0xFFEC
        LDM  R5, 0x4D
        LDD  R3, 0x3(R4)
        SUB  R1, R0, R1
        JN   rn7
        STD  R5, 0x19(R6)
rn7:
        JZ   rn8
        LDD  R5, 0x1A(R6)
rn8:
        INC  R4
        IADD R2, R6, 0x20
        STD  R1, 0xD(R2)
        LDD  R4, 0x4(R6)
        SUB  R1, R5, R0
        OUT  R4
        OUT  R0
        STD  R4, 0x3B(R6)
        INT  1
        SETC
        SETC
        PUSH R6
        STD  R5, 0x1E(R6)
        LDM  R2, 0x696
        POP  R3
        SHR  R4, 0xB
        STD  R1, 0x10(R6)
        LDD  R3, 0x25(R6)
        PUSH R5
        NOT  R4
        SUB  R3, R6, R3
        SWAP R1, R3
        POP  R1
        LDD  R1, 0x35(R6)
        SUB  R5, R6, R7
        NOT  R3
        CALL rs2
        ADD  R5, R5, R7
        STD  R6, 0xE(R6)
        IADD R2, R6, 0x1F
        LDD  R4, 0xE(R2)
        MOV  R2, R6
        SWAP R1, R5
        LDD  R3, 0x26(R6)
        JMP  rn9
        ADD  R4, R0, R2
rn9:
        INC  R1
        STD  R1, 0x27(R6)
        SETC
        IADD R4, R6, 0x16
        LDM  R3, 0x2A
        STD  R1, 0x4(R4)
        INT  1
        STD  R7, 0x17(R6)
        STD  R1, 0x2E(R6)
        SETC
        CMP  R5, R0
        INT  1
        PUSH R5
        POP  R5
        OUT  R2
        LDM  R7, 0x5
rn10:
        NOP
        SHL  R5, 0x6
        IADD R4, R6, 0x2F
        STD  R7, 0x9(R4)
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        SUB  R5, R0, R5
        PUSH R1
        SUB  R3, R2, R3
        LDM  R3, 0x22A
        POP  R3
        IADD R2, R6, 0x30
        LDM  R4, 0x2C
        LDD  R1, 0x6(R2)
        NOT  R1
        IADD R3, R6, 0x6
        STD  R6, 0x0(R3)
        INT  1
        SETC
        LDM  R7, 0x5
rn12:
        IADD R5, R6, 0x20
        LDD  R3, 0x6(R5)
        SETC
        IADD R2, R6, 0xD
        LDD  R3, 0x4(R2)
        OUT  R0
        IADD R5, R6, 0x2E
        LDM  R1, 0xFFD1
        LDM  R4, 0xFFB2
        LDD  R3, 0x4(R5)
        INT  0
        ADD  R4, R3, R6
        JMP  rn14
        CMP  R0, R7
        SWAP R1, R4
rn14:
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INC  R3
        JZ   rn15
        STD  R0, 0x10(R6)
        NOT  R1
        SWAP R5, R4
        CMP  R0, R2
rn15:
        MOV  R1, R0
        SUB  R4, R1, R2
        PUSH R2
        ADD  R5, R5, R1
        LDD  R4, 0x21(R6)
        LDM  R4, 0x57AC
        POP  R3
        STD  R2, 0x1(R6)
        SHL  R3, 0xB
        RET
rs2:
        MOV  R4, R7
        JZ   rn16
        ADD  R3, R3, R6
        LDD  R3, 0x11(R6)
        MOV  R3, R6
        SHR  R4, 0x1
rn16:
        NOP
        NOT  R4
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
0xF316F552
0x2074BEE1
0x1264EAAA
0x0CE21A5F
0xE9110FE8
0xFEC3F70D
0xCB931E8B
0xD7BC72C0
0xA946007F
0x2AD8BAA1
0x3F531CA6
0x4771DE5D
0x895BFBC2
0x3271ABAB
0x5BAFF3E8
0x84C8D238
0x0018E616
0x58DB2803
0x4D857AE7
0x9EDFD37A
0x73EE7463
0xEAB887A2
0x768ED49F
0xD102D111
0xDC296ACD
0x1B82C8A6
0xA721EF84
0xFAF676C5
0x2DEA173E
0x64A3ADF1
0x8B5BD4D4
0x2EC3B609
0xD88E59DE
0x54849916
0x10728623
0x57F961F0
0xFA2F0387
0xEFC1F261
0x722F42C2
0x9940246D
0xBC11687F
0x1A8408EF
0x4BC1841B
0xCE4873C3
0xDFA624B1
0xF2B51303
0x1FCED888
0x019FED73
0xACFE429A
0x9B6A28B9
0xC6FEC773
0x4A5AF1DE
0xBAE22CD5
0xCC08F92F
0xCE05ECDD
0xF41586CA
0xC3767B8E
0x89F80321
0x503AF1DF
0x3CBCBE6B
0xEE8F5AD0
0xDEBB5C6E
0xABF245E0
0x138F4988
