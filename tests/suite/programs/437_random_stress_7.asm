; ==========================================================================
; Program 437: Random stress 7
; Family: random   variant: -
; IN.PORT = 6D0D3624
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8C000000  R2=928  R3=FE22AF  R4=3F88AC12  R5=FFFFFFC8  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(9): 6D0D3624 6D0D3624 0 4C2B00A1 8C000000 928 FE22AF 3F88AC12 FFFFFFC8
;   instructions executed: 487
; ==========================================================================
; Random stress 7
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xE8EE
        LDM  R2, 0x482C
        LDM  R3, 0x19A3
        LDM  R4, 0xFC1F
        LDM  R5, 0xA282
        PUSH R1
        INC  R2
        POP  R4
        NOP
        NOP
        JMP  rn1
        ADD  R3, R2, R1
        CMP  R6, R0
        SWAP R2, R4
        STD  R5, 0x26(R6)
rn1:
        JN   rn2
        STD  R5, 0x29(R6)
        LDM  R2, 0xEBB2
        CMP  R1, R1
rn2:
        INC  R3
        JN   rn3
        NOT  R1
        ADD  R4, R7, R4
        STD  R4, 0x2C(R6)
        CMP  R7, R5
rn3:
        MOV  R3, R5
        PUSH R5
        SHR  R5, 0xC
        IN   R2
        SUB  R4, R4, R4
        POP  R3
        NOT  R1
        IADD R3, R1, 0x6CEE
        JZ   rn4
        STD  R0, 0x3E(R6)
        STD  R5, 0x2D(R6)
        SUB  R5, R1, R5
        MOV  R1, R7
rn4:
        CALL rs2
        PUSH R4
        STD  R2, 0x26(R6)
        CMP  R2, R4
        POP  R3
        LDD  R3, 0x23(R6)
        JC   rn5
        LDM  R3, 0x1095
        SUB  R5, R7, R4
rn5:
        NOP
        LDD  R1, 0x26(R6)
        IN   R2
        STD  R0, 0x2E(R6)
        CMP  R1, R6
        ADD  R4, R4, R7
        STD  R4, 0x3F(R6)
        PUSH R2
        POP  R4
        IN   R1
        OUT  R1
        JZ   rn6
        SETC
rn6:
        MOV  R2, R6
        IADD R2, R6, 0xB
        LDD  R3, 0xD(R2)
        SWAP R1, R3
        INT  1
        SHL  R5, 0x6
        STD  R3, 0x37(R6)
        CMP  R1, R0
        JMP  rn7
        SWAP R3, R5
        SWAP R5, R3
rn7:
        JZ   rn8
        SHR  R1, 0x14
        ADD  R4, R4, R2
        STD  R5, 0x10(R6)
rn8:
        NOP
        STD  R3, 0x22(R6)
        IADD R4, R6, 0x16
        LDM  R1, 0x5F
        LDM  R5, 0xFFAF
        LDD  R1, 0xA(R4)
        STD  R1, 0xD(R6)
        JZ   rn9
        SETC
        LDD  R5, 0x2(R6)
        INC  R1
rn9:
        CALL rs2
        JC   rn10
        SHL  R2, 0x4
        OUT  R5
rn10:
        SHL  R4, 0x16
        IADD R1, R2, 0x3983
        IN   R2
        JN   rn11
        ADD  R4, R4, R6
        SETC
        LDM  R2, 0x5B79
rn11:
        IADD R5, R6, 0x11
        LDM  R2, 0xFFAA
        LDM  R2, 0x5D
        LDD  R2, 0x8(R5)
        STD  R3, 0x1F(R6)
        LDD  R3, 0x3E(R6)
        LDD  R1, 0x22(R6)
        IADD R2, R6, 0x13
        LDD  R1, 0x5(R2)
        IN   R1
        SUB  R2, R3, R3
        IADD R2, R6, 0x3
        LDM  R5, 0x50
        STD  R3, 0x5(R2)
        LDM  R7, 0x6
rn12:
        SUB  R4, R3, R4
        JC   rn14
        SWAP R3, R5
rn14:
        LDD  R5, 0xC(R6)
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        NOT  R1
        PUSH R1
        POP  R4
        CALL rs1
        ADD  R5, R0, R1
        INT  0
        PUSH R0
        SHR  R3, 0x1E
        POP  R3
        SWAP R4, R1
        IADD R4, R6, 0x1D
        LDD  R3, 0x5(R4)
        STD  R0, 0x2(R6)
        SHR  R3, 0xD
        LDM  R7, 0x3
rn15:
        SHR  R3, 0x8
        ADD  R4, R6, R3
        JZ   rn17
        MOV  R1, R5
        MOV  R1, R6
        STD  R3, 0x2F(R6)
rn17:
        IADD R2, R6, 0x15
        LDM  R1, 0x3
        LDM  R5, 0xFFDB
        STD  R1, 0x7(R2)
        NOT  R2
        STD  R5, 0xF(R6)
        IADD R7, R7, -0x1
        JZ   rn16
        JMP  rn15
rn16:
        JZ   rn18
        OUT  R7
        ADD  R5, R4, R3
rn18:
        SHL  R2, 0xA
        JN   rn19
        SUB  R1, R3, R0
rn19:
        IADD R4, R6, 0x5
        LDM  R1, 0x4E
        LDM  R3, 0xFFBE
        LDD  R5, 0x6(R4)
        PUSH R3
        STD  R1, 0x29(R6)
        ADD  R1, R1, R5
        POP  R3
        PUSH R4
        IADD R4, R7, 0xBD27
        OUT  R1
        ADD  R3, R6, R0
        POP  R3
        LDD  R1, 0x2B(R6)
        NOP
        INT  0
        CMP  R6, R1
        JN   rn20
        LDD  R1, 0x1C(R6)
        IADD R1, R0, 0x89B5
rn20:
        NOP
        SUB  R1, R1, R0
        LDM  R7, 0x5
rn21:
        SWAP R1, R5
        PUSH R5
        AND  R3, R7, R7
        IADD R5, R0, 0x34C3
        SUB  R3, R7, R3
        POP  R4
        JMP  rn23
        IN   R3
        NOP
        NOP
rn23:
        IADD R7, R7, -0x1
        JZ   rn22
        JMP  rn21
rn22:
        JC   rn24
        SHL  R3, 0x1C
        SETC
        MOV  R3, R5
        SWAP R2, R3
rn24:
        IADD R1, R6, 0x1C
        LDM  R3, 0x43
        LDM  R2, 0xFFD3
        LDD  R5, 0x1(R1)
        LDD  R3, 0x30(R6)
        LDD  R2, 0x17(R6)
        INT  1
        INT  1
        IADD R2, R6, 0x12
        LDD  R2, 0xE(R2)
        JN   rn25
        STD  R6, 0x3E(R6)
        ADD  R1, R3, R1
        SHR  R4, 0x16
        LDD  R3, 0x24(R6)
rn25:
        SHL  R3, 0x18
        JZ   rn26
        ADD  R1, R5, R3
        NOP
        LDD  R2, 0x20(R6)
rn26:
        LDD  R4, 0x21(R6)
        LDM  R7, 0x4
rn27:
        STD  R6, 0x2(R6)
        PUSH R5
        POP  R1
        IADD R3, R6, 0xBA2A
        IADD R7, R7, -0x1
        JZ   rn28
        JMP  rn27
rn28:
        SETC
        IADD R2, R5, 0x6AF4
        SWAP R3, R4
        STD  R4, 0x13(R6)
        JN   rn29
        INC  R2
        LDD  R1, 0x2(R6)
rn29:
        NOT  R5
        IADD R2, R3, 0xB6A1
        PUSH R2
        POP  R4
        ADD  R4, R4, R0
        STD  R1, 0x32(R6)
        SHL  R4, 0x1
        NOT  R1
        SHR  R2, 0x5
        JN   rn30
        SUB  R3, R7, R2
        LDD  R5, 0x19(R6)
rn30:
        INT  0
        CMP  R5, R1
        NOT  R3
        SUB  R1, R3, R3
        CALL rs1
        SHL  R1, 0x1A
        IADD R2, R6, 0x28
        LDM  R5, 0xFFC8
        STD  R5, 0x0(R2)
        JMP  rn31
        LDD  R5, 0x22(R6)
        IADD R5, R1, 0x921F
        SUB  R3, R4, R0
        OUT  R1
rn31:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        IADD R2, R6, 0xC
        LDD  R2, 0xE(R2)
        INT  0
        SUB  R1, R4, R3
        NOT  R2
        ADD  R1, R1, R0
        RET
rs2:
        SUB  R4, R6, R2
        IADD R5, R6, 0x29
        LDM  R1, 0x5
        STD  R7, 0xD(R5)
        STD  R4, 0x1B(R6)
        PUSH R6
        CMP  R2, R4
        AND  R3, R7, R3
        IN   R5
        POP  R5
        LDD  R2, 0x23(R6)
        IN   R5
        JC   rn32
        NOT  R3
        NOP
rn32:
        IN   R2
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
0xB6017761
0x256D105F
0xBF52C82B
0xD7CC2014
0x2F1A104D
0x0967E55F
0xEBD029AD
0xC8721916
0x90D10942
0x2543CB3D
0xC504DC78
0x4C2B0053
0x11A70DAC
0x7FE0080C
0x3861CCFD
0x4544D63C
0x066DC611
0x766D73B3
0x0A513AD9
0xD9E71465
0xA463C407
0xE50E31DE
0x906F0DCB
0x1D416799
0xC16A83AE
0x02EB4DBA
0x157FEE21
0x4B89919F
0xE75F5306
0xEB41E893
0xC6E9A1C1
0x15AC1AD3
0xB9580B78
0x1FC49F68
0xBACFA0BA
0x726D2F7D
0x32BEFC8D
0x799FB928
0x2EBBECC2
0x20BCFD64
0xE432AA7D
0x51A66A64
0xB19273E2
0x28EABD49
0x177175C8
0x8F887CFD
0xE467C3E8
0x3F8D5BF5
0x55886CE2
0x5FBA611D
0x87A2F985
0x12EB5791
0xC88CA0A0
0xAA49093D
0x4DBFFF96
0x5CC3C10B
0xE49C1E2F
0x040CEF3D
0x9631267D
0x182660CE
0xEC100CDA
0x6487135F
0x6CF2BD9E
0x8E3195F3
