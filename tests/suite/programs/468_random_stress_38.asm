; ==========================================================================
; Program 468: Random stress 38
; Family: random   variant: -
; IN.PORT = 6E9A077D
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1242  R2=53B33562  R3=0  R4=52A36801  R5=FFFFFB66  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): 0 0 1242 53B33562 0 52A36801 FFFFFB66
;   instructions executed: 344
; ==========================================================================
; Random stress 38
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x6A97
        LDM  R2, 0xC4C6
        LDM  R3, 0x724A
        LDM  R4, 0xB25B
        LDM  R5, 0xF02
        JMP  rn1
        SHL  R1, 0x10
        SWAP R1, R5
        NOT  R4
rn1:
        JMP  rn2
        AND  R2, R7, R1
        CMP  R1, R1
        IADD R5, R7, 0xDB2E
rn2:
        STD  R4, 0x1(R6)
        CALL rs1
        INC  R1
        SETC
        STD  R1, 0x37(R6)
        IADD R2, R6, 0x0
        LDM  R5, 0xFFA9
        LDD  R3, 0x8(R2)
        CALL rs1
        ADD  R4, R4, R2
        IADD R2, R0, 0x5694
        CMP  R7, R5
        SUB  R4, R2, R0
        LDD  R1, 0x2A(R6)
        LDM  R4, 0x1293
        INT  1
        JC   rn3
        AND  R2, R4, R7
rn3:
        CALL rs1
        LDM  R7, 0x3
rn4:
        JC   rn6
        STD  R7, 0x3E(R6)
rn6:
        IADD R1, R6, 0x26
        LDM  R4, 0x4B
        STD  R0, 0xA(R1)
        CALL rs1
        JZ   rn7
        SWAP R1, R1
        LDM  R2, 0x3144
rn7:
        SHR  R5, 0x1A
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        SWAP R2, R3
        IADD R2, R6, 0x27
        STD  R7, 0x8(R2)
        NOT  R3
        IADD R4, R6, 0x5
        LDM  R1, 0xFFEC
        STD  R5, 0x0(R4)
        ADD  R4, R1, R1
        CMP  R0, R6
        PUSH R5
        POP  R3
        SUB  R1, R6, R1
        JC   rn8
        STD  R3, 0x26(R6)
        SUB  R3, R5, R1
rn8:
        LDD  R5, 0x2D(R6)
        SWAP R5, R1
        PUSH R5
        ADD  R3, R3, R4
        POP  R3
        CALL rs1
        JC   rn9
        ADD  R5, R5, R2
        STD  R7, 0x28(R6)
        LDM  R3, 0x68A8
rn9:
        JZ   rn10
        LDD  R5, 0x28(R6)
        SHR  R3, 0x1D
        SUB  R4, R0, R5
rn10:
        NOP
        NOT  R5
        SUB  R5, R5, R3
        PUSH R4
        SWAP R2, R2
        POP  R1
        NOP
        STD  R0, 0x32(R6)
        JZ   rn11
        OUT  R3
        LDM  R2, 0xFCC3
        OUT  R1
rn11:
        SHL  R3, 0x16
        CMP  R1, R2
        LDD  R1, 0x3(R6)
        JN   rn12
        LDD  R2, 0x3E(R6)
rn12:
        SWAP R4, R1
        SWAP R1, R1
        JMP  rn13
        IADD R5, R1, 0x7A2
        SUB  R5, R6, R5
        AND  R1, R3, R6
        SETC
rn13:
        CMP  R7, R0
        ADD  R4, R6, R6
        IADD R1, R6, 0x1B
        LDD  R2, 0x1(R1)
        JMP  rn14
        STD  R6, 0x1B(R6)
        INC  R1
rn14:
        NOT  R1
        PUSH R2
        ADD  R4, R6, R1
        ADD  R2, R2, R5
        POP  R3
        LDM  R5, 0x5E9C
        LDM  R7, 0x5
rn15:
        NOT  R5
        SHL  R1, 0x1B
        JC   rn17
        LDM  R3, 0x9ADB
        STD  R3, 0x2F(R6)
        SUB  R2, R4, R2
        LDD  R1, 0x37(R6)
rn17:
        IADD R7, R7, -0x1
        JZ   rn16
        JMP  rn15
rn16:
        NOT  R3
        NOT  R3
        LDD  R4, 0x1F(R6)
        IADD R2, R5, 0xE02B
        SWAP R4, R2
        CALL rs1
        PUSH R0
        AND  R3, R6, R6
        POP  R2
        SUB  R1, R1, R1
        INT  1
        PUSH R5
        AND  R5, R3, R3
        POP  R5
        CALL rs1
        MOV  R2, R0
        ADD  R2, R2, R6
        IADD R5, R6, 0x20
        LDM  R1, 0xFFF9
        LDD  R2, 0xF(R5)
        PUSH R7
        CMP  R7, R3
        STD  R5, 0x1A(R6)
        ADD  R1, R5, R3
        POP  R1
        SUB  R1, R1, R7
        PUSH R7
        POP  R1
        INC  R5
        NOT  R4
        JMP  rn18
        MOV  R2, R0
        OUT  R5
        MOV  R3, R1
rn18:
        SWAP R5, R4
        LDD  R3, 0x16(R6)
        IN   R5
        CMP  R2, R3
        LDD  R1, 0x34(R6)
        PUSH R5
        ADD  R2, R6, R4
        POP  R3
        PUSH R6
        POP  R5
        SETC
        LDD  R5, 0x1A(R6)
        IADD R2, R6, 0x21
        STD  R3, 0xB(R2)
        STD  R6, 0x33(R6)
        JZ   rn19
        LDD  R4, 0x13(R6)
        AND  R3, R2, R7
        STD  R6, 0x39(R6)
rn19:
        INT  1
        SWAP R1, R2
        PUSH R4
        ADD  R1, R1, R1
        SUB  R4, R2, R4
        POP  R4
        PUSH R4
        SETC
        POP  R4
        JC   rn20
        INC  R3
rn20:
        SHR  R5, 0xD
        LDM  R5, 0xFB66
        JZ   rn21
        NOP
        ADD  R1, R7, R1
rn21:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SWAP R3, R1
        STD  R0, 0x1F(R6)
        JC   rn22
        IN   R2
        SHR  R2, 0x1A
        SHL  R1, 0x2
        LDD  R3, 0xF(R6)
rn22:
        IN   R3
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
0xB93E6778
0x87EA8472
0x6E8FB09C
0x867A4E79
0xBDEBCCD8
0x83636073
0xD919E791
0xEF392E66
0x937F4CD7
0xA8915CED
0x3C4C3A90
0x781121D8
0x863F466C
0x1925433A
0x2A8F4539
0x20D6F187
0x10BAAE76
0x9B1E95B1
0xAF1D1389
0x52A36801
0x05EFEEFE
0x1B7B46BE
0x68D2B765
0x073947E3
0x647B2B4E
0x4F0DD27F
0x60E3BCC5
0x94C2EBF4
0x5BDAD675
0x7459F5F1
0xFE464F7C
0xF018B2D5
0x68047B38
0x5A67DC6C
0xCF930401
0x15AB408C
0x29ECCA6D
0xEE38275F
0xE8C7C963
0x56F9680C
0xC59C504D
0x6B7984DB
0x8267AE55
0x0B5C3CC1
0x6663746B
0x2FA7F9D9
0x0F95DCF7
0x204D9118
0x4C5C61E1
0x03E242D2
0xF68207CB
0x2F73F896
0x53B33562
0xD962DD1D
0x7009AB62
0xD2BF8064
0x336CE430
0x95BDCDBF
0x115098AE
0x940C4FA4
0x35D03C69
0x38996107
0x7A2D86E0
0xD21CD3BC
