; ==========================================================================
; Program 489: Random stress 59
; Family: random   variant: -
; IN.PORT = 91F9ABEB
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8DA  R2=125E  R3=0  R4=1284  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=101  OUT(18): 0 7D6DA000 DD6E3A0D 6E065D32 91F9ABCE 6E065D32 91F9ABCE 6E065D32 91F9ABCE 900 0 900 1284 8DA 125E 0 1284 0
;   instructions executed: 605
; ==========================================================================
; Random stress 59
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x2524
        LDM  R2, 0xEF19
        LDM  R3, 0x8893
        LDM  R4, 0x1BAC
        LDM  R5, 0x57B8
        IADD R5, R6, 0x1F
        LDM  R3, 0xFFBB
        LDD  R2, 0x9(R5)
        JMP  rn1
        LDD  R3, 0x24(R6)
        LDM  R2, 0x3CF5
        SHL  R5, 0x16
        SUB  R1, R7, R1
rn1:
        PUSH R5
        POP  R1
        NOP
        AND  R4, R4, R2
        CALL rs1
        SUB  R1, R7, R1
        PUSH R7
        SHL  R3, 0x1A
        LDD  R4, 0x3C(R6)
        AND  R2, R4, R6
        POP  R3
        NOP
        IADD R5, R6, 0x2
        STD  R4, 0xC(R5)
        IADD R3, R6, 0x23
        LDM  R5, 0x44
        LDD  R2, 0xE(R3)
        MOV  R3, R2
        JMP  rn2
        LDM  R1, 0xD96E
rn2:
        SHL  R5, 0xA
        IADD R3, R6, 0x24
        LDD  R1, 0x1(R3)
        IN   R4
        IADD R3, R6, 0x87BC
        STD  R5, 0x24(R6)
        STD  R1, 0x1E(R6)
        PUSH R2
        STD  R1, 0x17(R6)
        ADD  R2, R2, R3
        SHR  R1, 0x18
        POP  R4
        JC   rn3
        LDM  R5, 0x7B5F
        SHL  R2, 0xD
rn3:
        IADD R5, R6, 0x12
        LDM  R3, 0x63
        STD  R6, 0x1(R5)
        CALL rs1
        PUSH R7
        LDD  R4, 0x2A(R6)
        MOV  R2, R7
        SHR  R1, 0x8
        POP  R3
        JMP  rn4
        SHR  R4, 0x1A
rn4:
        LDM  R7, 0x1
rn5:
        INC  R4
        PUSH R6
        SETC
        POP  R5
        AND  R3, R5, R7
        NOT  R1
        PUSH R5
        SHL  R5, 0x1D
        ADD  R4, R4, R0
        POP  R5
        IADD R7, R7, -0x1
        JZ   rn6
        JMP  rn5
rn6:
        STD  R5, 0x14(R6)
        LDM  R3, 0xDBC7
        CALL rs1
        MOV  R3, R5
        SWAP R4, R3
        SUB  R3, R3, R0
        INC  R5
        CMP  R3, R2
        CALL rs1
        LDD  R3, 0x11(R6)
        SHR  R5, 0xE
        IADD R2, R6, 0x2
        LDM  R5, 0x4B
        STD  R3, 0x0(R2)
        AND  R4, R2, R0
        SHL  R3, 0xD
        JZ   rn7
        SUB  R4, R1, R2
        SHL  R5, 0x3
        STD  R4, 0x11(R6)
rn7:
        IN   R5
        STD  R1, 0x20(R6)
        JC   rn8
        SETC
rn8:
        STD  R5, 0xC(R6)
        OUT  R7
        SWAP R5, R5
        AND  R2, R2, R7
        NOP
        PUSH R3
        SHL  R3, 0x4
        POP  R4
        CALL rs1
        MOV  R5, R7
        CALL rs2
        SUB  R5, R2, R5
        JC   rn9
        AND  R1, R3, R3
        STD  R5, 0x35(R6)
        ADD  R2, R6, R2
rn9:
        AND  R2, R3, R2
        IADD R2, R7, 0x4956
        IN   R4
        IADD R2, R6, 0x1D
        LDD  R5, 0xC(R2)
        OUT  R5
        JMP  rn10
        IN   R3
        SUB  R5, R1, R6
        SHR  R4, 0x4
rn10:
        INT  1
        JMP  rn11
        CMP  R7, R4
        INC  R5
        NOT  R1
        CMP  R1, R1
rn11:
        LDM  R7, 0x6
rn12:
        IN   R1
        SUB  R4, R2, R4
        IADD R5, R6, 0x3
        LDM  R2, 0x5A
        STD  R0, 0xD(R5)
        PUSH R3
        AND  R2, R6, R6
        ADD  R5, R6, R7
        POP  R5
        CALL rs2
        STD  R6, 0x28(R6)
        CMP  R1, R0
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        STD  R3, 0x15(R6)
        LDD  R3, 0x10(R6)
        ADD  R2, R0, R7
        IADD R4, R6, 0x5
        LDD  R5, 0x0(R4)
        IADD R1, R3, 0x67CD
        JMP  rn14
        LDD  R5, 0x1C(R6)
        NOT  R3
rn14:
        PUSH R4
        SHL  R1, 0x1E
        SETC
        POP  R5
        NOT  R3
        LDD  R5, 0x17(R6)
        PUSH R2
        POP  R3
        PUSH R5
        ADD  R2, R3, R5
        SHL  R4, 0xE
        POP  R5
        PUSH R3
        OUT  R6
        POP  R2
        OUT  R7
        IADD R4, R6, 0x11
        LDM  R5, 0xFFB0
        LDD  R4, 0x4(R4)
        JN   rn15
        LDM  R2, 0xD6FC
        ADD  R4, R4, R6
rn15:
        IADD R3, R6, 0x28
        LDM  R1, 0x26
        LDD  R5, 0x4(R3)
        CALL rs2
        INT  0
        IADD R2, R6, 0x2F
        STD  R6, 0x5(R2)
        STD  R7, 0x37(R6)
        INT  1
        LDD  R5, 0x1A(R6)
        LDD  R4, 0x18(R6)
        SHL  R2, 0x1
        CMP  R1, R0
        PUSH R6
        MOV  R5, R1
        ADD  R4, R5, R2
        POP  R5
        SUB  R5, R5, R1
        CALL rs1
        JN   rn16
        STD  R5, 0x19(R6)
        SETC
        SUB  R1, R5, R7
        IADD R5, R7, 0x5D41
rn16:
        CALL rs2
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        ADD  R1, R1, R7
        JMP  rn17
        ADD  R3, R3, R3
        STD  R2, 0x9(R6)
        LDD  R3, 0x1B(R6)
        CMP  R4, R0
rn17:
        RET
rs2:
        INT  1
        STD  R2, 0x3B(R6)
        OUT  R4
        MOV  R5, R2
        INT  0
        SUB  R5, R0, R3
        SUB  R3, R2, R2
        SETC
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
0x80AC8765
0x90D5DA6F
0x1C7B8E37
0xA7275DEA
0xCC20DFB7
0xE609E799
0xF5FB5872
0xF6063CD6
0x05C3FD5A
0x448BC2D5
0xA8A47D4C
0x401EEC2A
0xF69978D5
0x920BF461
0x8333D9ED
0xC7B1BCD4
0x9B54F895
0x0433EB6D
0xACEF4E65
0xBCDC2190
0x0D2BB0B8
0x70521D47
0xCD337FAB
0x284D7CE8
0x66C18DA4
0x35EF5F0F
0x8AEDFFD7
0x58ECBECF
0x60EAC5EA
0x92CC605F
0xC333FD0B
0x63962FC8
0x60252687
0x0879FA24
0x59CAAC08
0x88F11DC4
0xC849BE73
0x150AD85A
0x5143DC75
0x1C15E9AC
0xFB9A6DBA
0xDD6E3A0D
0x7F05E2C6
0x94A79C64
0xD0938A29
0x110067E7
0x1AB0979F
0x95243A09
0x1E79048E
0x5815DCA4
0x04DAB19D
0xF428B520
0xCFBBC793
0xED985731
0x99A3DED1
0x592FE8EB
0xFF8D4D3A
0x6CDD436C
0xD0E70205
0xB1C88E1B
0x8ECBAD97
0xA0FFDE8A
0xCC9EB74E
0xEF9E69D8
