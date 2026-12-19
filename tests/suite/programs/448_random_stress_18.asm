; ==========================================================================
; Program 448: Random stress 18
; Family: random   variant: -
; IN.PORT = AAC0A12B
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=FFFF8D1F  R3=0  R4=0  R5=E702EE8E  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(33): FFFF8D7A 0 0 17444553 0 90A 0 0 0 0 0 0 0 0 FFFFFFB2 0 FFFF8D1F FFFFA110 FFFFA110 0 900 907 0 0 0 0 0 1 1 FFFF8D1F 0 0 E702EE8E
;   instructions executed: 1183
; ==========================================================================
; Random stress 18
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xB7CA
        LDM  R2, 0x8D7A
        LDM  R3, 0x6E33
        LDM  R4, 0x87F2
        LDM  R5, 0xEDC5
        IADD R1, R6, 0x1E
        STD  R3, 0xA(R1)
        IADD R3, R6, 0x5
        LDD  R5, 0xD(R3)
        IADD R1, R6, 0x2B
        LDM  R3, 0xFFFC
        LDM  R4, 0xFFCF
        STD  R0, 0xF(R1)
        JN   rn1
        OUT  R2
rn1:
        JC   rn2
        NOP
        SUB  R2, R7, R2
rn2:
        CALL rs1
        LDD  R1, 0x24(R6)
        ADD  R5, R5, R7
        CALL rs1
        PUSH R3
        SUB  R5, R0, R5
        STD  R4, 0x34(R6)
        SUB  R5, R3, R5
        POP  R2
        SHL  R2, 0x9
        PUSH R4
        SUB  R1, R6, R3
        POP  R5
        LDM  R7, 0x4
rn3:
        PUSH R0
        LDD  R1, 0x19(R6)
        POP  R2
        IN   R2
        SWAP R4, R4
        IADD R2, R6, 0x2F
        LDM  R3, 0xFFEC
        STD  R2, 0xB(R2)
        NOP
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        PUSH R4
        NOT  R5
        ADD  R1, R1, R6
        POP  R2
        SUB  R1, R0, R1
        JC   rn5
        LDM  R4, 0x56D6
        SUB  R5, R2, R5
rn5:
        PUSH R1
        LDD  R3, 0x10(R6)
        POP  R1
        IADD R3, R6, 0x24
        LDM  R4, 0xFFF5
        STD  R1, 0xD(R3)
        IADD R2, R6, 0x27
        LDM  R1, 0xFFA8
        LDM  R5, 0xFFED
        LDD  R5, 0xE(R2)
        IN   R4
        SUB  R2, R7, R0
        PUSH R1
        MOV  R1, R6
        IADD R4, R6, 0x1F1F
        OUT  R5
        POP  R2
        JN   rn6
        NOT  R3
rn6:
        JZ   rn7
        NOT  R4
        SHL  R2, 0x1E
        SETC
        OUT  R2
rn7:
        JZ   rn8
        SWAP R2, R4
        AND  R2, R0, R6
rn8:
        JMP  rn9
        LDD  R1, 0x3A(R6)
        SWAP R4, R3
        ADD  R4, R7, R7
rn9:
        PUSH R6
        STD  R5, 0x1C(R6)
        AND  R3, R2, R0
        CMP  R7, R5
        POP  R2
        IADD R1, R6, 0x1B
        LDM  R5, 0x4B
        LDM  R3, 0xFF9D
        LDD  R1, 0xF(R1)
        IADD R2, R6, 0x23
        LDM  R1, 0xFFA2
        LDM  R5, 0xFFD5
        STD  R0, 0x2(R2)
        LDM  R7, 0x1
rn10:
        SHL  R4, 0x18
        IADD R4, R6, 0x1A
        STD  R3, 0x5(R4)
        INC  R5
        CMP  R3, R7
        LDD  R4, 0x22(R6)
        PUSH R0
        SUB  R5, R4, R5
        LDD  R2, 0x14(R6)
        POP  R2
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        PUSH R3
        STD  R5, 0x2E(R6)
        ADD  R3, R3, R6
        POP  R3
        JN   rn12
        SETC
        LDD  R4, 0x36(R6)
rn12:
        JMP  rn13
        SWAP R5, R3
        CMP  R0, R5
        ADD  R2, R2, R0
        ADD  R2, R4, R5
rn13:
        JZ   rn14
        MOV  R5, R4
rn14:
        JZ   rn15
        LDM  R4, 0x2FAF
        CMP  R3, R6
rn15:
        JZ   rn16
        SUB  R5, R1, R5
        NOP
rn16:
        SWAP R5, R1
        CMP  R2, R7
        NOP
        LDM  R7, 0x5
rn17:
        NOP
        IADD R4, R6, 0x17
        LDM  R5, 0xD
        LDD  R5, 0x3(R4)
        SETC
        IADD R7, R7, -0x1
        JZ   rn18
        JMP  rn17
rn18:
        LDD  R4, 0x9(R6)
        AND  R5, R3, R4
        CALL rs2
        PUSH R0
        CMP  R3, R4
        ADD  R1, R1, R4
        POP  R4
        JN   rn19
        MOV  R3, R4
rn19:
        JC   rn20
        SHR  R1, 0x6
        SHL  R5, 0x6
        STD  R7, 0x22(R6)
rn20:
        SHL  R2, 0x7
        LDM  R2, 0x3EFA
        INT  1
        JC   rn21
        ADD  R5, R4, R4
        NOT  R5
rn21:
        PUSH R1
        POP  R5
        JN   rn22
        NOP
        IN   R2
        SUB  R5, R6, R3
rn22:
        PUSH R2
        POP  R4
        IADD R2, R6, 0x0
        LDM  R3, 0xFFE5
        LDD  R4, 0x3(R2)
        IADD R3, R6, 0xA
        LDD  R5, 0x0(R3)
        OUT  R3
        JMP  rn23
        MOV  R2, R2
        SWAP R4, R2
rn23:
        INT  0
        LDM  R7, 0x4
rn24:
        PUSH R4
        SHR  R5, 0xB
        ADD  R4, R1, R3
        IADD R3, R3, 0x3078
        POP  R4
        CALL rs1
        MOV  R4, R3
        NOT  R4
        CALL rs1
        SETC
        LDD  R2, 0x37(R6)
        INT  1
        IADD R7, R7, -0x1
        JZ   rn25
        JMP  rn24
rn25:
        LDM  R7, 0x1
rn26:
        SETC
        IADD R3, R6, 0x2A
        LDM  R2, 0xFFD7
        LDM  R2, 0x3F
        STD  R6, 0x3(R3)
        LDM  R4, 0x3F47
        CALL rs2
        INT  0
        IADD R7, R7, -0x1
        JZ   rn27
        JMP  rn26
rn27:
        NOT  R4
        IADD R4, R6, 0xA
        LDM  R3, 0xFFB2
        LDD  R5, 0x6(R4)
        INT  0
        OUT  R3
        JC   rn28
        STD  R6, 0x28(R6)
rn28:
        JMP  rn29
        INC  R2
rn29:
        CALL rs1
        JZ   rn30
        OUT  R2
rn30:
        PUSH R7
        STD  R1, 0x1C(R6)
        POP  R1
        SETC
        LDM  R7, 0x2
rn31:
        INC  R3
        PUSH R4
        SUB  R2, R1, R4
        LDM  R4, 0x2AF7
        STD  R3, 0x1A(R6)
        POP  R1
        IADD R1, R6, 0x11
        LDM  R3, 0x41
        STD  R7, 0x5(R1)
        LDD  R2, 0x4(R6)
        IADD R3, R1, 0x97FF
        OUT  R3
        JN   rn33
        LDD  R5, 0x4(R6)
        SHR  R1, 0x16
        AND  R5, R7, R7
rn33:
        NOP
        IADD R7, R7, -0x1
        JZ   rn32
        JMP  rn31
rn32:
        INC  R3
        IADD R4, R4, 0xAB7E
        CALL rs2
        NOT  R3
        PUSH R5
        POP  R2
        PUSH R5
        SETC
        SUB  R2, R0, R2
        POP  R5
        SWAP R1, R4
        CALL rs2
        JZ   rn34
        ADD  R3, R5, R1
rn34:
        JC   rn35
        SETC
rn35:
        IADD R1, R6, 0x2A
        LDM  R3, 0x32
        LDD  R5, 0x6(R1)
        IADD R2, R6, 0xD
        LDM  R3, 0x0
        LDM  R3, 0xFFBA
        STD  R4, 0x7(R2)
        PUSH R7
        POP  R5
        IADD R5, R6, 0x23
        LDM  R4, 0x3B
        LDM  R4, 0x42
        STD  R0, 0x4(R5)
        PUSH R5
        STD  R5, 0x1C(R6)
        POP  R4
        CALL rs1
        CALL rs2
        PUSH R7
        ADD  R1, R1, R3
        POP  R5
        NOP
        SETC
        OUT  R6
        OUT  R2
        PUSH R0
        SWAP R1, R4
        IN   R2
        NOP
        POP  R2
        LDD  R5, 0x1F(R6)
        LDM  R7, 0x5
rn36:
        SETC
        IADD R1, R6, 0x1A
        LDM  R3, 0x32
        LDD  R5, 0x6(R1)
        SHR  R4, 0x9
        INT  0
        JMP  rn38
        LDD  R4, 0xF(R6)
        STD  R1, 0x12(R6)
rn38:
        AND  R2, R4, R1
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn37
        JMP  rn36
rn37:
        SWAP R3, R4
        OUT  R1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        NOT  R4
        JMP  rn39
        AND  R2, R4, R1
rn39:
        INT  1
        PUSH R2
        LDD  R5, 0xE(R6)
        POP  R3
        PUSH R7
        POP  R1
        PUSH R0
        INC  R4
        LDM  R2, 0x8D1F
        STD  R4, 0x27(R6)
        POP  R4
        OUT  R4
        ADD  R2, R2, R4
        RET
rs2:
        JZ   rn40
        IADD R5, R7, 0xED11
        STD  R4, 0x25(R6)
rn40:
        MOV  R4, R5
        MOV  R4, R2
        IADD R2, R6, 0x7
        STD  R4, 0xE(R2)
        IADD R4, R6, 0x20
        LDM  R1, 0x1
        STD  R0, 0x1(R4)
        PUSH R7
        LDD  R5, 0x37(R6)
        LDD  R3, 0x5(R6)
        POP  R1
        IADD R5, R6, 0x708B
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
0x59E492CE
0xA5916D95
0x3EAB55D8
0x2B733EA9
0x844DD139
0xBEEEBCA9
0xCE8D4625
0x251FFE65
0x7B339C81
0xDBC79619
0xB1CE31F6
0x6DD927F5
0xB9EA0E23
0xF3B803E7
0xE702EE8E
0x4287800E
0x3DF6FC96
0xDCD2FDD4
0x86E65E7C
0x2712AB43
0xD04BA043
0xC54EAC64
0x5CDAA908
0x4E44690A
0xF04D4D2C
0xF154A7FE
0x14FBF5F9
0x90E495C4
0x85678D67
0x3D2F2B57
0x8E5A2290
0x67916B9A
0x9985FCB9
0x01AACFF1
0xD8E8E33F
0x68C04C39
0x322E35E6
0x16CFAA67
0xCC5B19C7
0x6AFAA112
0x6FC8AF4E
0x6F8AFB8D
0x60087F49
0xC8FD9C29
0x2AE5A817
0xA7385D9A
0xAC505128
0x380A873B
0x5BF03248
0xA1DFC399
0x49609053
0x6DE73247
0x7961F5A1
0x17444553
0xBED39023
0x4C5EE457
0x1A983A0D
0xF923FE46
0x51718B7D
0x8E37A257
0xBAAEFDF2
0x32E2EEA9
0xBE97CA8C
0x6AD8C473
