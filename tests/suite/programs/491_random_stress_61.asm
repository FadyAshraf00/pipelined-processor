; ==========================================================================
; Program 491: Random stress 61
; Family: random   variant: -
; IN.PORT = BF540CCF
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=6179  R3=FFFFE4C4  R4=1  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(16): 1D4C FFFFEA84 900 3A99 3A99 3A99 3A99 3A99 0 BF540CD0 BF540CD0 0 6179 FFFFE4C4 1 0
;   instructions executed: 353
; ==========================================================================
; Random stress 61
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x5285
        LDM  R2, 0x3DCB
        LDM  R3, 0x1D4C
        LDM  R4, 0xBE7
        LDM  R5, 0x9AF
        LDD  R5, 0x3D(R6)
        LDM  R5, 0xEA84
        CALL rs1
        OUT  R1
        JC   rn1
        STD  R3, 0x3C(R6)
        SHR  R1, 0x1D
        LDD  R2, 0x27(R6)
        ADD  R3, R3, R3
rn1:
        JC   rn2
        OUT  R6
rn2:
        INC  R3
        AND  R4, R4, R2
        SHL  R4, 0x8
        ADD  R2, R2, R5
        LDM  R7, 0x5
rn3:
        LDD  R2, 0x1(R6)
        SUB  R4, R0, R0
        JC   rn5
        LDD  R4, 0x2E(R6)
rn5:
        CALL rs1
        JC   rn6
        SHR  R2, 0x4
        IN   R2
        IADD R2, R1, 0xAC52
rn6:
        LDD  R2, 0x1D(R6)
        NOT  R5
        JN   rn7
        INC  R5
rn7:
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        AND  R2, R6, R2
        SWAP R5, R5
        IADD R4, R6, 0x2C
        LDM  R2, 0x21
        LDD  R5, 0xD(R4)
        JN   rn8
        STD  R7, 0x25(R6)
        ADD  R1, R1, R3
        OUT  R0
rn8:
        SUB  R5, R6, R7
        IN   R5
        IADD R1, R6, 0xE
        STD  R3, 0xA(R1)
        SHR  R4, 0x4
        INT  0
        SHL  R1, 0x13
        LDD  R3, 0x33(R6)
        LDD  R3, 0x11(R6)
        PUSH R3
        STD  R4, 0x7(R6)
        CMP  R2, R6
        POP  R5
        LDM  R7, 0x6
rn9:
        IN   R3
        IADD R4, R6, 0x16
        LDM  R5, 0x4A
        STD  R3, 0xD(R4)
        IADD R5, R6, 0x2C
        LDD  R4, 0x7(R5)
        INC  R3
        LDM  R3, 0xBE37
        ADD  R3, R3, R5
        ADD  R1, R1, R2
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        PUSH R6
        NOP
        NOT  R1
        POP  R3
        SHL  R3, 0x1D
        LDM  R7, 0x3
rn11:
        SUB  R5, R3, R6
        IADD R3, R6, 0x2D
        LDM  R1, 0x1C
        LDM  R2, 0xFFDB
        STD  R0, 0x4(R3)
        JC   rn13
        SHR  R1, 0xE
        SHL  R1, 0x17
        SWAP R3, R3
        LDD  R2, 0x35(R6)
rn13:
        AND  R4, R4, R5
        STD  R7, 0x2F(R6)
        IADD R7, R7, -0x1
        JZ   rn12
        JMP  rn11
rn12:
        JZ   rn14
        AND  R1, R1, R5
        SHR  R3, 0x1B
        LDD  R1, 0x3B(R6)
rn14:
        IN   R3
        LDM  R7, 0x1
rn15:
        IN   R1
        JZ   rn17
        NOP
rn17:
        INC  R3
        JMP  rn18
        SUB  R3, R1, R6
rn18:
        INC  R4
        SUB  R1, R0, R5
        JZ   rn19
        NOT  R1
rn19:
        IADD R7, R7, -0x1
        JZ   rn16
        JMP  rn15
rn16:
        CALL rs1
        CALL rs1
        IADD R3, R7, 0xD380
        PUSH R2
        MOV  R3, R0
        IADD R3, R5, 0x9D94
        ADD  R1, R0, R5
        POP  R3
        INT  0
        ADD  R4, R4, R7
        JZ   rn20
        SWAP R2, R2
        LDM  R3, 0xE4C4
        NOP
        SETC
rn20:
        NOP
        SWAP R1, R5
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        LDM  R2, 0x6179
        AND  R1, R1, R3
        STD  R4, 0x22(R6)
        OUT  R3
        SWAP R5, R1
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
0xF8C18BE9
0x1E7C72F3
0x6378B8DF
0x9773CA9F
0xB41EF733
0x54F5ED0D
0x3FCE5DED
0xE772D421
0x2B942710
0x1FA260C8
0x37D0D1FB
0x432FE3D4
0xAE6717F5
0x658E70A7
0x51CBEADE
0x8751DEAD
0xB18FC59B
0x118414EA
0x29EB6053
0xAEE3A14E
0xC025AD2A
0x6C69A74D
0x2FFE07AA
0x16D3C750
0x8C73F8C4
0xBA8F0F1D
0xA64C7B6A
0x1D3E5E2C
0x9D4C138E
0xCA1AA1F6
0x30701A96
0xE345A260
0x56CFE316
0x78BDC014
0x463F9707
0xABCF60BB
0xA9B245F6
0x399170B8
0x7AEDCF60
0x65C9B037
0x8B311ACF
0xC0841157
0x5E961283
0x88D6EBAC
0xC980C4BC
0x2AC3CF09
0x5F2658FC
0x5273C76F
0x9BD76E0E
0xEE68707D
0x02EC0F9A
0x073A2057
0xB2D6EA72
0xD33A9865
0x86A2F38E
0xBE21A5C1
0x68D4B727
0xACE06909
0x16971847
0x4FC8021E
0x9C7CFD6D
0x69C782DC
0xCA498C67
0x7FA17BEC
