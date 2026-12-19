; ==========================================================================
; Program 445: Random stress 15
; Family: random   variant: -
; IN.PORT = 34E4C581
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=90D  R2=FFFF8433  R3=FFFFFFC4  R4=0  R5=FFFFEADB  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=110  OUT(8): 0 741AF617 34E4C581 90D FFFF8433 FFFFFFC4 0 FFFFEADB
;   instructions executed: 762
; ==========================================================================
; Random stress 15
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xA938
        LDM  R2, 0x27D9
        LDM  R3, 0x98F7
        LDM  R4, 0xBB4C
        LDM  R5, 0xDFC9
        JC   rn1
        SUB  R1, R0, R2
        IADD R5, R0, 0x9D89
        INC  R2
        LDD  R1, 0x2A(R6)
rn1:
        PUSH R5
        IADD R1, R6, 0x2DA1
        SWAP R3, R3
        STD  R4, 0x11(R6)
        POP  R2
        ADD  R2, R7, R5
        PUSH R5
        SETC
        LDM  R2, 0xBDD
        SHL  R1, 0x1D
        POP  R5
        OUT  R0
        SETC
        LDM  R7, 0x6
rn2:
        JZ   rn4
        IN   R3
        IADD R3, R5, 0x5BC5
rn4:
        JC   rn5
        ADD  R1, R3, R0
rn5:
        CMP  R3, R3
        LDD  R3, 0x36(R6)
        JN   rn6
        SUB  R5, R0, R5
rn6:
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        CMP  R7, R0
        INT  1
        PUSH R1
        SUB  R2, R1, R7
        ADD  R2, R2, R2
        SHR  R1, 0xE
        POP  R3
        LDD  R4, 0x35(R6)
        ADD  R5, R2, R4
        CALL rs2
        JZ   rn7
        LDD  R4, 0x30(R6)
        LDM  R5, 0x9120
rn7:
        SWAP R2, R4
        MOV  R3, R3
        STD  R3, 0x0(R6)
        PUSH R0
        SWAP R2, R2
        SUB  R2, R3, R2
        POP  R3
        SUB  R1, R0, R1
        IADD R2, R6, 0x14
        LDM  R4, 0xFFBF
        LDM  R5, 0x28
        LDD  R2, 0x0(R2)
        PUSH R0
        INC  R4
        LDM  R3, 0xB2F1
        MOV  R2, R1
        POP  R2
        PUSH R2
        POP  R4
        NOP
        AND  R3, R3, R3
        LDD  R3, 0x9(R6)
        LDM  R1, 0x3CE0
        LDM  R7, 0x1
rn8:
        STD  R0, 0x1D(R6)
        IADD R1, R6, 0xB
        LDM  R2, 0x1F
        STD  R0, 0xA(R1)
        SUB  R3, R7, R7
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        PUSH R7
        LDD  R5, 0x1A(R6)
        POP  R2
        IADD R2, R6, 0x24
        STD  R2, 0x1(R2)
        JN   rn10
        ADD  R3, R3, R4
rn10:
        PUSH R0
        POP  R5
        LDM  R3, 0x5DC4
        IN   R1
        PUSH R5
        POP  R3
        INT  0
        IADD R3, R6, 0x20
        LDD  R2, 0xB(R3)
        SUB  R2, R6, R2
        CMP  R5, R6
        PUSH R5
        POP  R4
        JZ   rn11
        MOV  R1, R5
        INC  R1
rn11:
        ADD  R2, R2, R3
        PUSH R1
        SHR  R3, 0xA
        MOV  R3, R0
        LDD  R4, 0x9(R6)
        POP  R2
        JN   rn12
        LDD  R5, 0x32(R6)
        STD  R2, 0x1D(R6)
        AND  R3, R4, R3
rn12:
        PUSH R0
        ADD  R3, R3, R2
        POP  R3
        IADD R3, R7, 0xBE82
        JZ   rn13
        AND  R1, R6, R4
        CMP  R4, R5
        SHR  R3, 0xE
rn13:
        IADD R2, R6, 0x10
        LDM  R4, 0xFFBE
        LDD  R4, 0x4(R2)
        INC  R2
        SUB  R4, R2, R0
        JZ   rn14
        SUB  R5, R3, R5
        CMP  R1, R0
        IN   R2
rn14:
        SHR  R1, 0x6
        JN   rn15
        LDD  R1, 0xE(R6)
        LDD  R5, 0xA(R6)
rn15:
        CALL rs1
        STD  R1, 0x39(R6)
        JN   rn16
        NOT  R2
rn16:
        SUB  R2, R5, R2
        LDM  R3, 0xAB
        NOT  R2
        OUT  R1
        LDD  R3, 0x3E(R6)
        IN   R1
        INT  0
        IN   R5
        MOV  R1, R7
        CMP  R1, R3
        SUB  R1, R0, R5
        CALL rs1
        IN   R3
        JZ   rn17
        NOT  R1
        ADD  R1, R1, R6
        MOV  R2, R4
rn17:
        AND  R5, R6, R4
        ADD  R1, R3, R1
        JZ   rn18
        OUT  R3
        MOV  R3, R7
        CMP  R7, R4
        SHL  R3, 0x13
rn18:
        IADD R3, R2, 0x4126
        INC  R3
        SWAP R2, R1
        LDM  R5, 0x38EB
        INT  0
        IADD R5, R6, 0x30
        LDD  R3, 0x4(R5)
        LDM  R3, 0xAD0C
        IADD R1, R6, 0xE
        LDM  R4, 0xFFEA
        LDD  R2, 0x0(R1)
        PUSH R4
        CMP  R5, R1
        POP  R1
        SUB  R5, R1, R5
        JZ   rn19
        LDD  R3, 0x26(R6)
        INC  R3
        STD  R3, 0x2A(R6)
        LDD  R5, 0x6(R6)
rn19:
        INT  0
        LDM  R3, 0x6F88
        CALL rs3
        SUB  R1, R6, R2
        CALL rs1
        LDM  R7, 0x3
rn20:
        JC   rn22
        IN   R1
        LDD  R1, 0x27(R6)
        STD  R4, 0xB(R6)
        SWAP R4, R1
rn22:
        CALL rs1
        JZ   rn23
        AND  R4, R3, R6
        STD  R1, 0x26(R6)
rn23:
        ADD  R4, R0, R3
        JN   rn24
        STD  R6, 0x21(R6)
rn24:
        IADD R7, R7, -0x1
        JZ   rn21
        JMP  rn20
rn21:
        IADD R4, R6, 0x12
        LDM  R1, 0x3C
        STD  R7, 0x7(R4)
        CALL rs2
        IADD R5, R6, 0x1D
        STD  R7, 0xC(R5)
        PUSH R1
        CMP  R7, R5
        POP  R5
        CALL rs1
        IADD R1, R6, 0xD
        LDD  R4, 0x5(R1)
        JZ   rn25
        IADD R5, R2, 0x4187
        LDM  R2, 0x8432
rn25:
        IADD R4, R6, 0x13
        STD  R3, 0x1(R4)
        SETC
        ADD  R5, R5, R3
        CALL rs1
        SETC
        INT  1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INC  R2
        INC  R4
        SHR  R4, 0x1A
        INT  1
        INT  1
        IADD R5, R6, 0xE1DB
        INT  0
        RET
rs2:
        IN   R3
        IADD R4, R6, 0x20
        LDM  R3, 0xFFC4
        STD  R1, 0xA(R4)
        RET
rs3:
        PUSH R3
        POP  R1
        IADD R1, R6, 0x3
        LDM  R3, 0xFFAF
        STD  R0, 0x3(R1)
        SHR  R5, 0x2
        JN   rn26
        SHR  R4, 0xE
        SUB  R2, R7, R7
rn26:
        SHL  R2, 0x1E
        INT  1
        IADD R4, R6, 0x155F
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
0x290B6838
0x30E96C36
0x7AD821CD
0xE92C3B37
0x22DA38AD
0xD01FAD84
0x926D7F0B
0x62D5D523
0x1C43D2B4
0x7C20DB20
0x975C9A90
0x3E011B64
0xE77F2411
0x63E25ABE
0x741AF617
0xD1B32941
0xEA067DB6
0x8C2D3495
0x04AB8340
0x4F9A95D9
0x54F4D987
0x83EF4591
0x3DB49230
0xF6BFDDC7
0xF27CD7C4
0x790A022C
0x664074D1
0x1A3AF9CF
0x1335559C
0xC8941941
0xAB28F04A
0xB99B4DD9
0x02B8FD79
0x3B59E178
0xDF0A3638
0x6C349BD1
0x30E3A6D6
0x488A9927
0x0A917102
0x543460BD
0x8DF96E7E
0xF1DC174E
0x6D98D441
0x2F77DAE2
0xC2E61BE8
0xE333B88B
0x3F45858F
0x103FAEEA
0x4C0857DB
0x7C7D8F18
0x24BA7DF7
0x29626BEB
0xCB4906D6
0x9181ADC1
0x024AA446
0x061B20DD
0x185D3C02
0xCB0C8614
0xDF1AF3EA
0x36D907EC
0x56B72414
0x7BDE5D31
0x2C43D22B
0x9D80D8A8
