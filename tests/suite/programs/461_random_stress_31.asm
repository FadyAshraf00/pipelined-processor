; ==========================================================================
; Program 461: Random stress 31
; Family: random   variant: -
; IN.PORT = 7495271F
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=7047  R2=8AEA304D  R3=FFFFC1B6  R4=904  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(22): 900 900 0 900 900 900 2 FFFFFFE8 FFFFFFE8 FFFFFFE8 FFFFFFE8 FFFFFFE8 FFFFFFE8 0 900 248000 900 7047 8AEA304D FFFFC1B6 904 0
;   instructions executed: 698
; ==========================================================================
; Random stress 31
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x3606
        LDM  R2, 0x87A2
        LDM  R3, 0x27D7
        LDM  R4, 0x4BB3
        LDM  R5, 0x7BA8
        PUSH R6
        POP  R4
        JMP  rn1
        NOT  R3
rn1:
        IADD R2, R5, 0xBC51
        ADD  R2, R2, R4
        PUSH R1
        INC  R2
        POP  R2
        AND  R1, R1, R1
        ADD  R1, R4, R7
        CALL rs1
        IADD R1, R6, 0x10
        STD  R7, 0xF(R1)
        IADD R2, R6, 0x12
        LDM  R1, 0xFFBD
        LDD  R1, 0x2(R2)
        CALL rs1
        CMP  R1, R7
        CMP  R4, R3
        PUSH R7
        LDD  R4, 0x2C(R6)
        LDD  R3, 0x3A(R6)
        MOV  R4, R5
        POP  R3
        IADD R3, R6, 0x1E
        LDM  R1, 0x34
        LDM  R2, 0xFFBA
        STD  R0, 0x8(R3)
        SHL  R2, 0x7
        LDD  R3, 0x33(R6)
        IADD R2, R5, 0x976E
        STD  R4, 0x24(R6)
        ADD  R4, R0, R1
        SHR  R2, 0x17
        JC   rn2
        SWAP R2, R5
        STD  R2, 0x14(R6)
        MOV  R4, R1
        MOV  R3, R3
rn2:
        IADD R3, R6, 0xA
        LDM  R2, 0x27
        LDD  R1, 0xB(R3)
        JC   rn3
        ADD  R2, R2, R5
        NOT  R3
        ADD  R3, R3, R3
rn3:
        OUT  R0
        IADD R1, R6, 0x2A
        STD  R4, 0x1(R1)
        SETC
        JMP  rn4
        CMP  R1, R6
rn4:
        PUSH R1
        IADD R2, R4, 0xF490
        POP  R5
        PUSH R7
        SETC
        SWAP R1, R1
        INC  R3
        POP  R2
        IADD R2, R6, 0x19
        LDM  R4, 0x16
        STD  R5, 0x5(R2)
        PUSH R2
        IADD R2, R1, 0x2340
        NOT  R4
        POP  R3
        CALL rs2
        IADD R1, R0, 0x1AB1
        CALL rs1
        CALL rs1
        ADD  R4, R5, R5
        IADD R5, R6, 0x8
        LDM  R4, 0x1A
        STD  R5, 0x7(R5)
        IADD R2, R6, 0x27
        STD  R1, 0x7(R2)
        AND  R2, R6, R7
        LDD  R1, 0x36(R6)
        JN   rn5
        CMP  R4, R2
        IN   R5
        NOP
rn5:
        LDM  R3, 0x6663
        PUSH R2
        STD  R2, 0xC(R6)
        SUB  R4, R0, R4
        POP  R3
        PUSH R6
        LDD  R4, 0x10(R6)
        OUT  R6
        POP  R5
        JC   rn6
        LDD  R2, 0x14(R6)
        LDD  R2, 0x28(R6)
rn6:
        JZ   rn7
        NOP
        SHL  R1, 0xA
rn7:
        PUSH R5
        IADD R3, R4, 0xE6A6
        POP  R1
        JMP  rn8
        SETC
        SHL  R3, 0xD
rn8:
        JZ   rn9
        ADD  R1, R0, R7
rn9:
        STD  R0, 0x3F(R6)
        SHL  R1, 0x4
        PUSH R5
        POP  R2
        LDM  R7, 0x6
rn10:
        LDD  R2, 0x3A(R6)
        STD  R2, 0x6(R6)
        PUSH R0
        LDD  R4, 0x2A(R6)
        POP  R3
        CALL rs2
        JZ   rn12
        LDD  R2, 0x3(R6)
        NOT  R3
        SHR  R5, 0xC
rn12:
        IADD R2, R6, 0x24
        LDM  R5, 0xFFDE
        LDD  R4, 0x5(R2)
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        STD  R5, 0x11(R6)
        PUSH R4
        SHR  R2, 0xA
        POP  R5
        SWAP R1, R4
        JZ   rn13
        LDD  R1, 0x2C(R6)
        LDD  R1, 0x1B(R6)
        OUT  R2
        NOT  R5
rn13:
        SETC
        IADD R3, R6, 0x23
        LDM  R2, 0xFFBE
        LDM  R4, 0x50
        LDD  R4, 0xD(R3)
        LDD  R3, 0x2(R6)
        LDM  R7, 0x6
rn14:
        PUSH R7
        SWAP R3, R3
        POP  R3
        IADD R2, R6, 0x5
        LDD  R5, 0x2(R2)
        PUSH R7
        SETC
        OUT  R5
        SHL  R5, 0x13
        POP  R1
        ADD  R4, R4, R7
        SUB  R5, R5, R5
        PUSH R3
        AND  R5, R0, R0
        AND  R3, R0, R5
        POP  R2
        IN   R4
        SHL  R4, 0x8
        IADD R7, R7, -0x1
        JZ   rn15
        JMP  rn14
rn15:
        LDD  R4, 0x15(R6)
        MOV  R3, R6
        IADD R1, R6, 0xB7BE
        PUSH R6
        POP  R1
        STD  R2, 0x3(R6)
        SWAP R3, R4
        LDM  R7, 0x5
rn16:
        INT  0
        SHR  R2, 0x2
        PUSH R5
        NOP
        IADD R5, R7, 0x8C77
        NOP
        POP  R4
        INC  R4
        ADD  R2, R2, R4
        LDD  R1, 0x4(R6)
        STD  R1, 0x3(R6)
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        MOV  R5, R2
        STD  R7, 0x3C(R6)
        ADD  R2, R2, R1
        SUB  R2, R1, R2
        AND  R2, R6, R2
        NOT  R1
        SUB  R1, R5, R2
        STD  R1, 0x3A(R6)
        JN   rn18
        OUT  R7
        INC  R4
        SHL  R4, 0x1D
        SUB  R4, R0, R0
rn18:
        IADD R4, R6, 0x27
        LDM  R5, 0x49
        STD  R7, 0x3(R4)
        IADD R4, R6, 0x6
        STD  R5, 0x1(R4)
        AND  R3, R2, R0
        JZ   rn19
        SETC
        NOP
        SWAP R2, R2
        ADD  R1, R1, R1
rn19:
        CALL rs1
        OUT  R5
        SHR  R5, 0xA
        JC   rn20
        STD  R1, 0x33(R6)
rn20:
        SETC
        LDD  R1, 0x35(R6)
        CALL rs2
        SETC
        INT  1
        IADD R4, R6, 0x10
        LDM  R2, 0x2E
        LDM  R2, 0x48
        LDD  R5, 0x0(R4)
        MOV  R4, R3
        NOT  R3
        SHR  R1, 0xF
        PUSH R0
        POP  R4
        AND  R3, R6, R2
        AND  R4, R4, R4
        IADD R1, R6, 0x15
        LDM  R4, 0x4E
        LDM  R5, 0xFFD2
        LDD  R2, 0x1(R1)
        SWAP R4, R3
        PUSH R3
        STD  R1, 0x18(R6)
        SETC
        POP  R5
        CALL rs1
        INT  1
        SWAP R3, R3
        IADD R1, R6, 0x6
        LDM  R5, 0x4A
        STD  R6, 0xC(R1)
        ADD  R3, R3, R6
        PUSH R7
        SHR  R4, 0x13
        STD  R4, 0x3B(R6)
        POP  R5
        IADD R4, R6, 0x4
        LDD  R1, 0x0(R4)
        SETC
        LDM  R1, 0x7047
        JMP  rn21
        STD  R6, 0x12(R6)
        LDM  R3, 0xCACA
rn21:
        PUSH R3
        POP  R3
        JC   rn22
        SUB  R5, R6, R3
        SWAP R4, R5
        MOV  R5, R3
        STD  R6, 0x14(R6)
rn22:
        IADD R3, R6, 0xB8B6
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SHL  R5, 0xF
        IADD R1, R6, 0x0
        STD  R4, 0x7(R1)
        OUT  R1
        RET
rs2:
        NOP
        JZ   rn23
        LDM  R4, 0xF15
        SUB  R3, R2, R3
rn23:
        STD  R6, 0x2B(R6)
        IN   R3
        IADD R1, R6, 0x2F
        LDM  R4, 0xFFE8
        LDD  R2, 0x5(R1)
        SHL  R5, 0x7
        JMP  rn24
        ADD  R5, R5, R2
rn24:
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
0x8E65CD06
0x66D55663
0xE20EBB4F
0xE1F5F821
0x1E38AA8D
0x730B6B09
0xB614DBD5
0xC3348192
0x036052F9
0x9E4BD7B1
0xD8ECA3AF
0x074BF15D
0xE6C6F261
0x984FE6A3
0x93C08D49
0x01081F08
0x11A6FE1E
0xC93D421F
0x7D931BE2
0x62F2C4B7
0x9EB9BA64
0x7235CBCF
0x8AEA304D
0x42B30E4F
0x613E5DBA
0x132E6C64
0x9F874E6F
0x475CC435
0x8E64B35E
0xB0800C1B
0x685500AE
0xF757FE4F
0x4BEDF095
0xA75476A9
0x2A17943E
0x59E0DBCF
0x4B76DB52
0x14EAB2D8
0x16CF68C4
0x5329C46B
0x1D9A6C7F
0xF1DDB62D
0x6C7E2E55
0xBDA2C078
0x57A7B3BE
0x628D2A98
0xF5C365FE
0x5B59459A
0xD9A77344
0x1953DEE6
0x8DB2F58F
0x1CC5C742
0x6A75D8F7
0xC87E7528
0x1E96419D
0x0E702C9F
0x2E41BBCA
0xCEF5D5EA
0x169B8327
0x12EC4FA2
0x3ACABAB1
0x29DEE9D5
0x0A5B5D50
0x6E6434B7
