; ==========================================================================
; Program 496: Random stress 66
; Family: random   variant: -
; IN.PORT = 5D06B2CB
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5D06B2CB  R2=65A87DDF  R3=455EF525  R4=FEFED8B6  R5=5D06BBE5  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(15): 9E0011A4 900 900 900 900 900 0 0 0 FEFED8B7 5D06B2CB 65A87DDF 455EF525 FEFED8B6 5D06BBE5
;   instructions executed: 433
; ==========================================================================
; Random stress 66
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x74AC
        LDM  R2, 0xC620
        LDM  R3, 0x3F77
        LDM  R4, 0xF37A
        LDM  R5, 0x8EC1
        LDM  R3, 0x9C52
        SUB  R1, R2, R1
        MOV  R4, R4
        JZ   rn1
        SUB  R1, R7, R1
rn1:
        SUB  R4, R3, R4
        ADD  R4, R4, R1
        JZ   rn2
        LDM  R3, 0x62BB
        SWAP R4, R1
        IADD R4, R3, 0xEB3B
        LDD  R5, 0x15(R6)
rn2:
        SUB  R1, R3, R1
        INT  0
        LDD  R5, 0x31(R6)
        CALL rs2
        IADD R2, R6, 0x5938
        LDM  R7, 0x2
rn3:
        SUB  R4, R7, R7
        IADD R5, R6, 0x28
        LDM  R1, 0xFFF8
        LDM  R4, 0xFFCC
        STD  R3, 0xB(R5)
        ADD  R1, R1, R3
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        SETC
        SETC
        MOV  R4, R6
        SWAP R3, R3
        LDD  R5, 0x1B(R6)
        JZ   rn5
        SUB  R2, R5, R2
rn5:
        ADD  R1, R5, R6
        LDD  R2, 0x12(R6)
        PUSH R7
        SWAP R4, R5
        POP  R2
        SWAP R1, R3
        INC  R3
        MOV  R5, R5
        STD  R2, 0x19(R6)
        CALL rs1
        SHR  R5, 0x1D
        PUSH R6
        STD  R4, 0x3E(R6)
        SHL  R5, 0x10
        POP  R1
        SHL  R1, 0x14
        ADD  R2, R3, R4
        IADD R3, R6, 0x2B
        LDM  R1, 0x5E
        STD  R6, 0x9(R3)
        SHL  R1, 0xF
        AND  R2, R1, R1
        IADD R1, R6, 0x26
        LDD  R2, 0xA(R1)
        SUB  R3, R3, R3
        PUSH R0
        SETC
        POP  R3
        SHL  R2, 0x14
        SHL  R5, 0x13
        PUSH R2
        SUB  R4, R4, R4
        POP  R1
        CMP  R4, R3
        IADD R2, R6, 0x2F
        LDD  R1, 0xF(R2)
        SETC
        LDM  R5, 0x8467
        PUSH R6
        IN   R1
        LDD  R1, 0x31(R6)
        AND  R5, R2, R5
        POP  R2
        STD  R6, 0x6(R6)
        JMP  rn6
        SHR  R4, 0x2
        LDD  R1, 0xF(R6)
rn6:
        IADD R1, R7, 0xA9E0
        CMP  R5, R2
        SHL  R5, 0x19
        JC   rn7
        STD  R3, 0x3B(R6)
rn7:
        PUSH R3
        POP  R4
        IADD R2, R6, 0x30
        LDD  R2, 0xE(R2)
        JZ   rn8
        STD  R4, 0x13(R6)
rn8:
        JC   rn9
        SHR  R4, 0x19
        SUB  R4, R0, R4
        LDM  R4, 0x82AE
rn9:
        LDM  R7, 0x2
rn10:
        ADD  R3, R5, R4
        SUB  R5, R6, R2
        JC   rn12
        SUB  R1, R1, R1
rn12:
        SHL  R3, 0x19
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        MOV  R1, R5
        IN   R5
        JZ   rn13
        STD  R5, 0x30(R6)
rn13:
        PUSH R4
        IADD R2, R3, 0x11A4
        POP  R4
        STD  R4, 0x3B(R6)
        IADD R4, R2, 0x5A9D
        IN   R1
        LDM  R7, 0x6
rn14:
        OUT  R2
        PUSH R2
        STD  R1, 0x22(R6)
        NOT  R3
        POP  R1
        PUSH R6
        LDD  R4, 0x2A(R6)
        NOP
        POP  R2
        JMP  rn16
        AND  R5, R2, R7
rn16:
        IADD R7, R7, -0x1
        JZ   rn15
        JMP  rn14
rn15:
        CMP  R4, R1
        IADD R3, R6, 0x16
        LDM  R1, 0xFFD8
        LDM  R2, 0x3B
        LDD  R1, 0xE(R3)
        LDD  R1, 0x1E(R6)
        ADD  R4, R4, R7
        IADD R2, R6, 0x1C
        LDD  R1, 0xC(R2)
        PUSH R6
        SWAP R1, R5
        NOT  R4
        LDM  R5, 0x3604
        POP  R2
        JMP  rn17
        STD  R3, 0x22(R6)
        LDM  R5, 0xBE79
        CMP  R5, R4
        SHR  R3, 0xF
rn17:
        JC   rn18
        SHL  R1, 0x5
        CMP  R5, R2
rn18:
        AND  R3, R3, R7
        SHR  R2, 0x1A
        STD  R3, 0x35(R6)
        STD  R1, 0x11(R6)
        STD  R3, 0xB(R6)
        IADD R5, R6, 0x22
        STD  R0, 0xE(R5)
        SETC
        PUSH R2
        SUB  R2, R3, R2
        SHR  R4, 0x8
        OUT  R2
        POP  R1
        LDM  R7, 0x3
rn19:
        JN   rn21
        INC  R5
        IADD R2, R0, 0x8D64
        STD  R2, 0x29(R6)
        AND  R3, R0, R0
rn21:
        PUSH R4
        AND  R4, R2, R0
        POP  R1
        JN   rn22
        AND  R1, R1, R3
        IN   R5
rn22:
        LDD  R3, 0x26(R6)
        IADD R7, R7, -0x1
        JZ   rn20
        JMP  rn19
rn20:
        IADD R2, R7, 0x10F7
        SETC
        SETC
        OUT  R4
        PUSH R3
        SUB  R1, R5, R7
        LDM  R1, 0x2D0A
        POP  R5
        IADD R1, R6, 0x0
        STD  R7, 0xC(R1)
        LDM  R3, 0x35ED
        JC   rn23
        INC  R3
        MOV  R1, R0
rn23:
        PUSH R2
        POP  R3
        IADD R3, R6, 0x6
        LDD  R1, 0x0(R3)
        INC  R3
        PUSH R1
        SWAP R2, R5
        POP  R1
        OUT  R0
        INT  0
        INC  R2
        IADD R5, R5, 0x242D
        INT  1
        INC  R3
        PUSH R0
        LDD  R4, 0x26(R6)
        POP  R4
        JZ   rn24
        CMP  R7, R2
        OUT  R2
        ADD  R5, R5, R6
        ADD  R4, R4, R3
rn24:
        PUSH R1
        CMP  R5, R1
        MOV  R4, R2
        POP  R5
        SUB  R2, R1, R5
        NOT  R1
        AND  R3, R3, R0
        IADD R4, R6, 0xE
        LDD  R1, 0xC(R4)
        SETC
        STD  R0, 0x3E(R6)
        IADD R5, R6, 0x0
        LDM  R2, 0x4C
        LDD  R5, 0x1(R5)
        SHR  R3, 0x4
        PUSH R7
        LDD  R2, 0x2(R6)
        MOV  R3, R5
        POP  R1
        JC   rn25
        SETC
rn25:
        SETC
        JZ   rn26
        MOV  R4, R1
        LDM  R4, 0xEBAF
        ADD  R5, R0, R7
        SETC
rn26:
        IADD R4, R6, 0x22
        LDD  R5, 0x0(R4)
        LDM  R7, 0x3
rn27:
        IADD R5, R6, 0x1A
        LDD  R4, 0xC(R5)
        JC   rn29
        STD  R2, 0x2(R6)
rn29:
        IN   R1
        ADD  R5, R5, R1
        IADD R7, R7, -0x1
        JZ   rn28
        JMP  rn27
rn28:
        STD  R2, 0x19(R6)
        STD  R3, 0x1C(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        JMP  rn30
        IN   R1
        MOV  R1, R4
rn30:
        CMP  R1, R2
        JZ   rn31
        IN   R2
        LDD  R4, 0x3E(R6)
rn31:
        IADD R1, R6, 0x7
        LDM  R5, 0x42
        STD  R7, 0x2(R1)
        SWAP R3, R2
        RET
rs2:
        IN   R5
        PUSH R3
        SHR  R5, 0xD
        NOT  R4
        POP  R4
        SUB  R1, R7, R6
        STD  R3, 0x1B(R6)
        RET
rs3:
        IADD R2, R6, 0x2F
        STD  R1, 0xF(R2)
        NOP
        IN   R2
        PUSH R0
        MOV  R5, R0
        NOP
        POP  R4
        STD  R1, 0x0(R6)
        PUSH R7
        SETC
        ADD  R5, R5, R4
        POP  R3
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
0xD6E84B70
0x455EF525
0x65A87DDF
0x1B8B5B72
0xDDD0F1F5
0x219604E2
0xC7BFA2D9
0x3EC9CABF
0x2A178980
0x2EF22135
0x6173DC73
0x82A16A62
0x865BA4DE
0xE33167EB
0x7CE06FA6
0x1E6B1B5D
0xC8987B0E
0x6F3F0EAD
0x852E4881
0xB3C883A9
0xE1B3CB7C
0x163521DC
0x9A21B024
0xC5B814DA
0xD9AF1E3F
0x3FD0A0BB
0x6587F91B
0x8AE5B476
0x114F6C92
0xA1EA5159
0x1D8EBB43
0xBF71E6C4
0x03251564
0xFA7C6DC0
0xDFC0611A
0x25648E0A
0x4EC05D51
0xAEF1EFC2
0xFEFED8B6
0x2F81E3A4
0xEF20FD17
0xC9EF0029
0xFDE7C40F
0x459F6D19
0x05E580A2
0x4E507362
0x2F4310EE
0x69C06E2E
0x9A6C7B2E
0xC616FA1B
0x5EB29B45
0x4FB1AE64
0xA41E1CD2
0x9687233B
0x98F550E4
0xD807579A
0xDF665B26
0x64838C5F
0xB7BCF82B
0x99F19663
0xBFE37E1A
0x2E263D2E
0xC12790DF
0x9581821F
