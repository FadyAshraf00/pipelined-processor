; ==========================================================================
; Program 435: Random stress 5
; Family: random   variant: -
; IN.PORT = 52BF0FAD
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=917  R2=917  R3=92D  R4=3D482EAB  R5=2D  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(27): 917 917 917 917 917 917 917 917 917 900 0 0 917 6 6 917 917 0 917 917 917 917 917 917 92D 3D482EAB 2D
;   instructions executed: 468
; ==========================================================================
; Random stress 5
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x1DD4
        LDM  R2, 0xB093
        LDM  R3, 0x4608
        LDM  R4, 0xB83
        LDM  R5, 0x129B
        STD  R1, 0x24(R6)
        SWAP R5, R1
        PUSH R6
        SUB  R5, R5, R2
        STD  R2, 0x28(R6)
        STD  R3, 0x28(R6)
        POP  R1
        JC   rn1
        SUB  R3, R6, R3
        SHL  R3, 0xF
        SHR  R3, 0xE
rn1:
        SWAP R1, R4
        SWAP R3, R4
        CALL rs1
        IN   R4
        STD  R3, 0x10(R6)
        CALL rs1
        JN   rn2
        SUB  R2, R2, R2
        IN   R1
rn2:
        SUB  R3, R0, R5
        ADD  R4, R4, R5
        PUSH R7
        POP  R4
        JN   rn3
        INC  R3
        LDM  R3, 0x5AE1
        CMP  R5, R6
rn3:
        LDM  R7, 0x6
rn4:
        IADD R1, R6, 0x15
        LDD  R3, 0xD(R1)
        SUB  R3, R5, R1
        SETC
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        IADD R3, R6, 0x2D
        LDM  R4, 0xFFBC
        STD  R6, 0xE(R3)
        CALL rs1
        IADD R5, R6, 0x8
        LDD  R3, 0x2(R5)
        INC  R2
        IN   R2
        OUT  R6
        LDD  R2, 0x1C(R6)
        AND  R4, R1, R1
        JC   rn6
        INC  R3
        NOP
        STD  R5, 0x35(R6)
rn6:
        JN   rn7
        CMP  R2, R5
rn7:
        JC   rn8
        NOT  R5
        SWAP R3, R4
        IN   R2
        STD  R2, 0x32(R6)
rn8:
        LDM  R7, 0x2
rn9:
        ADD  R2, R2, R7
        ADD  R2, R3, R3
        OUT  R0
        PUSH R7
        POP  R3
        NOT  R3
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        JC   rn11
        INC  R2
rn11:
        IADD R5, R6, 0x2D
        LDM  R1, 0xFFCF
        STD  R0, 0xA(R5)
        IADD R1, R6, 0x2A
        LDM  R2, 0x6
        LDD  R4, 0x1(R1)
        JZ   rn12
        NOP
rn12:
        JC   rn13
        STD  R6, 0x21(R6)
rn13:
        CALL rs1
        JC   rn14
        IN   R5
        OUT  R2
rn14:
        OUT  R2
        IADD R1, R2, 0x9192
        LDD  R3, 0x2B(R6)
        JMP  rn15
        NOT  R3
        ADD  R5, R7, R3
        ADD  R2, R2, R4
        MOV  R5, R1
rn15:
        LDM  R2, 0xA0D
        JZ   rn16
        SUB  R2, R5, R5
        ADD  R3, R3, R7
        IADD R3, R3, 0x8792
rn16:
        IADD R5, R6, 0x18
        LDM  R3, 0x5D
        STD  R7, 0x8(R5)
        ADD  R3, R3, R4
        SUB  R5, R2, R2
        SWAP R2, R2
        CALL rs1
        NOP
        JMP  rn17
        MOV  R3, R0
        OUT  R2
        ADD  R2, R1, R6
        LDD  R5, 0x23(R6)
rn17:
        INT  1
        MOV  R2, R4
        SHR  R3, 0x3
        INT  0
        INT  0
        IADD R3, R6, 0x24
        LDM  R2, 0xFF9D
        STD  R3, 0x2(R3)
        ADD  R3, R3, R2
        JN   rn18
        CMP  R3, R5
        IN   R1
        ADD  R3, R7, R0
        SUB  R3, R7, R3
rn18:
        PUSH R3
        SUB  R1, R2, R1
        ADD  R5, R5, R4
        INC  R1
        POP  R2
        JN   rn19
        AND  R5, R1, R1
        ADD  R4, R4, R0
rn19:
        STD  R5, 0x2D(R6)
        IN   R1
        IADD R4, R6, 0x3
        LDM  R1, 0xD
        LDD  R4, 0xD(R4)
        SETC
        CALL rs1
        LDM  R7, 0x2
rn20:
        NOT  R5
        JMP  rn22
        ADD  R4, R4, R1
rn22:
        JN   rn23
        SHR  R2, 0x17
        SUB  R5, R2, R5
        SETC
rn23:
        STD  R5, 0x3F(R6)
        PUSH R0
        CMP  R3, R7
        INC  R1
        POP  R1
        IADD R1, R6, 0x19
        LDM  R5, 0xFFEA
        LDD  R2, 0xF(R1)
        JN   rn24
        SWAP R2, R3
        MOV  R2, R5
        IN   R1
rn24:
        IADD R7, R7, -0x1
        JZ   rn21
        JMP  rn20
rn21:
        IADD R2, R6, 0x1D
        LDM  R5, 0xFFFB
        STD  R3, 0x9(R2)
        NOT  R4
        JC   rn25
        SETC
        OUT  R7
rn25:
        INT  0
        INC  R5
        INT  0
        PUSH R4
        POP  R1
        SHR  R5, 0x15
        CMP  R4, R0
        SETC
        SUB  R3, R6, R5
        ADD  R1, R4, R1
        ADD  R4, R0, R7
        LDD  R5, 0x2B(R6)
        PUSH R2
        SUB  R1, R1, R1
        POP  R1
        AND  R3, R0, R2
        SHR  R5, 0x18
        NOT  R1
        SHL  R5, 0x5
        SHR  R4, 0x16
        IADD R1, R4, 0x4792
        LDM  R3, 0x84AC
        PUSH R0
        IN   R3
        SUB  R1, R7, R1
        POP  R5
        CALL rs1
        SHL  R4, 0x7
        MOV  R3, R7
        JZ   rn26
        IN   R4
        ADD  R2, R7, R7
        STD  R7, 0x1D(R6)
rn26:
        ADD  R5, R5, R0
        PUSH R5
        POP  R5
        JN   rn27
        ADD  R2, R1, R3
        IN   R5
rn27:
        SWAP R5, R4
        CALL rs1
        NOP
        INT  0
        PUSH R2
        NOT  R2
        IADD R5, R7, 0xA2A6
        POP  R3
        PUSH R4
        POP  R3
        CMP  R7, R0
        CALL rs1
        SWAP R1, R2
        CMP  R7, R1
        PUSH R0
        STD  R4, 0x24(R6)
        SUB  R1, R0, R2
        POP  R3
        CALL rs1
        SHR  R3, 0x13
        STD  R5, 0x0(R6)
        ADD  R3, R5, R6
        LDD  R4, 0x13(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        IADD R1, R6, 0x17
        LDM  R3, 0x13
        LDM  R5, 0x2D
        STD  R2, 0xE(R1)
        LDD  R4, 0x7(R6)
        OUT  R1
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
0x239D4C52
0xFA0338AD
0x2F3B4638
0x573C70CE
0x0CEC0A3C
0xDBD5E61A
0xB0764DAB
0x77D51109
0xA1C17E04
0x7CBCE4EF
0x62E1D500
0x5305BCE9
0x63D1620A
0xB32D311B
0x9FF99C62
0xD9BE2E4F
0x1D5C90C1
0x295B09D6
0x2678A7D8
0x3D482EAB
0x44F3CB9A
0xB67107F5
0x7A6E2839
0x7B610DD4
0x5EDA9182
0x63EC2DB6
0x46AA9C0A
0x0EC27415
0x7708E7F5
0x97FDB3C8
0x387C973A
0x74662550
0xD1E0E0D5
0xDE31E935
0x0314FA6B
0x086F0CD1
0x6DDA7CE1
0x49C7C325
0x5AEB8C61
0x556FCC90
0x32749167
0x007F7EFE
0x71F5E46C
0x32AE3087
0xF437BC52
0x766439DE
0x846F0D34
0xB7FD968A
0xF2CF7F6D
0xF520DD3F
0x2499B61F
0xB628A442
0x6846F797
0x3869DDFD
0x783FEA5C
0x87F8A2AA
0xE3663174
0xFCE9CE42
0x435CB00A
0x19C17F33
0x426B5295
0x0FE68397
0x7C49CA9B
0x3D79EF10
