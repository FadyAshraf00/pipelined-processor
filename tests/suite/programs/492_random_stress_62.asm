; ==========================================================================
; Program 492: Random stress 62
; Family: random   variant: -
; IN.PORT = C8251634
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2EE659AD  R2=2EE659AD  R3=2EE659AD  R4=C5739A12  R5=FFFFA8F6  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(13): 0 928 47 444B8FF BAF06D70 BAF06D70 FFFFF701 FFFFF701 2EE659AD 2EE659AD 2EE659AD C5739A12 FFFFA8F6
;   instructions executed: 339
; ==========================================================================
; Random stress 62
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xED9C
        LDM  R2, 0x6412
        LDM  R3, 0x1A2C
        LDM  R4, 0xDCBE
        LDM  R5, 0x71C0
        INT  1
        AND  R3, R4, R6
        PUSH R7
        POP  R2
        IN   R4
        ADD  R1, R1, R4
        INT  0
        PUSH R1
        AND  R1, R3, R1
        LDD  R1, 0x2D(R6)
        POP  R5
        NOP
        CMP  R3, R5
        CALL rs1
        LDD  R5, 0x8(R6)
        IADD R4, R6, 0x3
        LDD  R2, 0xB(R4)
        STD  R3, 0x16(R6)
        LDD  R2, 0x2E(R6)
        PUSH R2
        SWAP R1, R3
        POP  R2
        IADD R2, R6, 0x20
        LDM  R5, 0xFFE4
        LDD  R1, 0x5(R2)
        JC   rn1
        SWAP R2, R4
rn1:
        IADD R2, R6, 0xE
        LDM  R4, 0x5
        LDM  R4, 0xFFC5
        STD  R1, 0x3(R2)
        ADD  R5, R5, R2
        IADD R5, R6, 0x13
        STD  R2, 0x8(R5)
        CALL rs1
        CALL rs1
        SHL  R3, 0x17
        IADD R5, R6, 0x22
        LDM  R3, 0xFF9F
        STD  R4, 0xD(R5)
        STD  R5, 0x2B(R6)
        PUSH R7
        POP  R5
        CALL rs2
        NOT  R1
        PUSH R1
        POP  R3
        SHL  R3, 0xA
        IADD R4, R6, 0x28
        LDM  R5, 0xFFCF
        STD  R2, 0x0(R4)
        LDM  R7, 0x1
rn2:
        INT  0
        IADD R5, R6, 0x8
        LDM  R4, 0x3A
        LDM  R3, 0x1B
        STD  R0, 0x0(R5)
        IADD R2, R6, 0x2A
        LDM  R1, 0xFFA5
        STD  R6, 0x1(R2)
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        IADD R2, R6, 0xD
        LDM  R5, 0xFFE6
        STD  R4, 0xF(R2)
        ADD  R2, R1, R0
        IADD R3, R6, 0x4
        LDD  R3, 0xE(R3)
        MOV  R3, R5
        SETC
        JN   rn4
        STD  R1, 0x21(R6)
        CMP  R1, R7
        IADD R4, R2, 0x5251
rn4:
        IADD R3, R6, 0x28
        LDM  R4, 0x47
        STD  R2, 0x9(R3)
        STD  R3, 0x1E(R6)
        INT  0
        IADD R2, R4, 0x6226
        SHL  R2, 0xC
        SWAP R5, R1
        NOT  R5
        STD  R4, 0x35(R6)
        JZ   rn5
        NOT  R5
        LDD  R1, 0x1A(R6)
rn5:
        OUT  R3
        OUT  R4
        CALL rs1
        SETC
        LDD  R2, 0x1(R6)
        STD  R3, 0x2(R6)
        PUSH R5
        LDD  R1, 0x24(R6)
        OUT  R1
        IADD R2, R6, 0x54E3
        POP  R5
        JMP  rn6
        SETC
        ADD  R2, R5, R6
        NOP
        SHR  R3, 0x1B
rn6:
        MOV  R4, R5
        LDD  R4, 0x0(R6)
        PUSH R0
        POP  R5
        STD  R4, 0x2E(R6)
        ADD  R5, R5, R3
        SWAP R5, R4
        SUB  R4, R5, R6
        PUSH R0
        IN   R4
        POP  R1
        IADD R4, R6, 0x17
        LDD  R5, 0x0(R4)
        IADD R1, R6, 0x23
        LDM  R4, 0x1A
        STD  R7, 0x0(R1)
        SHL  R5, 0x13
        JC   rn7
        ADD  R3, R3, R6
rn7:
        INC  R5
        SUB  R2, R7, R2
        LDD  R5, 0x13(R6)
        STD  R3, 0x2A(R6)
        CALL rs2
        INC  R3
        ADD  R2, R2, R0
        PUSH R6
        POP  R1
        SETC
        INT  1
        PUSH R6
        SUB  R1, R0, R1
        AND  R2, R2, R2
        POP  R2
        INT  0
        INT  0
        SUB  R4, R2, R0
        JN   rn8
        LDM  R4, 0xAE84
        SHL  R2, 0x11
rn8:
        LDM  R7, 0x2
rn9:
        JN   rn11
        NOP
        SHR  R2, 0x1C
rn11:
        SETC
        CALL rs1
        PUSH R5
        POP  R4
        LDD  R5, 0x2E(R6)
        INT  0
        ADD  R5, R1, R7
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        ADD  R3, R5, R5
        ADD  R2, R2, R5
        PUSH R4
        INC  R4
        POP  R1
        STD  R2, 0x28(R6)
        LDD  R4, 0x3E(R6)
        CALL rs2
        MOV  R2, R3
        JMP  rn12
        SHR  R4, 0x1E
        STD  R3, 0x32(R6)
rn12:
        LDD  R2, 0x30(R6)
        PUSH R3
        SWAP R1, R2
        POP  R2
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SETC
        IADD R5, R4, 0xADAE
        RET
rs2:
        SETC
        CMP  R7, R5
        JZ   rn13
        LDD  R3, 0x30(R6)
        OUT  R5
        ADD  R3, R3, R7
        SHL  R1, 0x2
rn13:
        PUSH R5
        OUT  R5
        SUB  R2, R1, R7
        LDM  R5, 0xA8F6
        POP  R1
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
0xEAC3655B
0x45B68366
0x7B1676A4
0xDFD5DAFB
0x8FF18CF5
0xF886FE73
0x72540604
0xAD7227B0
0x94E2FA77
0x86156F32
0xA6A2FC62
0x1DEEF5F6
0x067ED359
0xC1153A9A
0xDA210EB0
0xB25E9870
0x5FED8C5F
0x30E911C4
0x8366C86E
0xBAF06D70
0x05E7BA7D
0x8454B81F
0x5FFCB3A2
0x4AFBE063
0xF8AE447F
0xE356D530
0x019CCDD6
0x043FCBB3
0xDC68207E
0xC258F4EA
0xB4393F73
0x9644F349
0x66360BC8
0x2574B2D0
0x27641287
0x3D0736AC
0x0444B8FF
0x8191EB58
0xDA21E378
0xD2E29CA3
0x070E50E1
0x2CFAEF43
0xF6E8E90C
0x7747BBEB
0x08414947
0x70580B4D
0xAD09804F
0xD9C6C71E
0x2EE659AD
0xAD53E509
0xD94BDF51
0xD929F221
0x4A6DE074
0x5050B5F0
0x2A5CFB1C
0x112B7A72
0x8465D520
0x1BB121A0
0xE713E7A7
0x69369FB3
0x9CCF5EAD
0xD3D9210C
0xC5739A12
0xFD00F2A5
