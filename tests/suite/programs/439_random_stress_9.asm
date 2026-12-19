; ==========================================================================
; Program 439: Random stress 9
; Family: random   variant: -
; IN.PORT = 85BB4484
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=91C  R2=91C  R3=0  R4=91C  R5=FFFFCB79  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(17): 900 0 FFFFFFE7 0 F2D0FBA7 F2D09E9D F2D09E9E 0 6654 0 240F5475 0 91C 91C 0 91C FFFFCB79
;   instructions executed: 533
; ==========================================================================
; Random stress 9
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x694
        LDM  R2, 0xC86D
        LDM  R3, 0x2A1F
        LDM  R4, 0x1F3C
        LDM  R5, 0x2B18
        JZ   rn1
        IADD R1, R5, 0x86DF
rn1:
        IADD R4, R0, 0x5266
        PUSH R1
        POP  R2
        PUSH R0
        STD  R1, 0x26(R6)
        POP  R4
        SWAP R5, R2
        CALL rs3
        NOT  R1
        NOP
        JN   rn2
        NOP
        SHR  R2, 0x18
        ADD  R4, R2, R5
        NOT  R4
rn2:
        JN   rn3
        LDM  R1, 0xD358
        ADD  R5, R5, R5
rn3:
        ADD  R1, R2, R0
        SUB  R2, R5, R2
        AND  R1, R6, R6
        MOV  R3, R5
        CMP  R7, R3
        SETC
        PUSH R7
        POP  R4
        JZ   rn4
        CMP  R3, R0
rn4:
        OUT  R1
        JN   rn5
        LDD  R4, 0x2D(R6)
        LDM  R2, 0x8470
        SHL  R5, 0x1E
rn5:
        LDD  R1, 0x13(R6)
        ADD  R3, R3, R5
        LDD  R5, 0xE(R6)
        JC   rn6
        CMP  R7, R4
        STD  R2, 0xF(R6)
        SHL  R1, 0x4
        LDD  R3, 0x29(R6)
rn6:
        MOV  R5, R4
        SUB  R1, R2, R0
        CALL rs2
        SETC
        PUSH R0
        SWAP R4, R3
        SETC
        POP  R4
        PUSH R0
        SUB  R1, R4, R7
        POP  R4
        LDM  R1, 0x1FA1
        LDD  R2, 0x39(R6)
        LDM  R2, 0xDCEA
        LDM  R3, 0xEB65
        SHR  R4, 0x16
        IADD R2, R6, 0x1D
        LDM  R5, 0xFFFC
        LDD  R1, 0x6(R2)
        LDD  R2, 0x3B(R6)
        INC  R1
        NOT  R3
        STD  R4, 0x3B(R6)
        IADD R4, R6, 0xE
        LDD  R3, 0x4(R4)
        IADD R4, R6, 0xC
        STD  R3, 0xA(R4)
        OUT  R7
        SUB  R4, R0, R1
        IN   R5
        LDM  R7, 0x6
rn7:
        PUSH R0
        SHR  R3, 0x3
        SHL  R3, 0x7
        INC  R4
        POP  R5
        IADD R1, R6, 0xF
        STD  R3, 0x6(R1)
        IADD R4, R6, 0x9
        LDM  R2, 0x19
        LDM  R1, 0x48
        STD  R2, 0xA(R4)
        CALL rs2
        IADD R7, R7, -0x1
        JZ   rn8
        JMP  rn7
rn8:
        JC   rn9
        STD  R4, 0x18(R6)
rn9:
        PUSH R5
        ADD  R2, R2, R7
        POP  R2
        SETC
        SWAP R5, R3
        JMP  rn10
        IADD R1, R1, 0x4461
        SHR  R5, 0x1C
        LDD  R5, 0x20(R6)
rn10:
        CALL rs1
        CMP  R6, R2
        ADD  R4, R4, R1
        STD  R3, 0x29(R6)
        INT  1
        LDD  R2, 0x4(R6)
        CALL rs2
        CALL rs3
        IADD R3, R3, 0x88FB
        LDD  R4, 0x6(R6)
        SHL  R3, 0x3
        IADD R2, R6, 0x19
        LDM  R5, 0xFFD8
        LDM  R5, 0x36
        STD  R3, 0xD(R2)
        IADD R4, R0, 0xD972
        INC  R1
        IADD R1, R6, 0x29
        LDD  R1, 0x9(R1)
        LDM  R1, 0xE490
        SHL  R5, 0xC
        PUSH R5
        LDD  R1, 0x35(R6)
        POP  R1
        SUB  R3, R6, R4
        SHR  R4, 0x2
        LDD  R2, 0x36(R6)
        JC   rn11
        SUB  R1, R2, R3
        SUB  R3, R7, R3
        NOP
        STD  R4, 0x33(R6)
rn11:
        IADD R1, R6, 0x14
        STD  R6, 0x6(R1)
        ADD  R5, R5, R3
        ADD  R1, R1, R6
        JN   rn12
        STD  R4, 0x3(R6)
        LDM  R1, 0xE0BB
        IADD R3, R2, 0xAC0
rn12:
        JZ   rn13
        OUT  R3
        CMP  R5, R4
        SHR  R5, 0x16
        SUB  R4, R3, R1
rn13:
        JMP  rn14
        SHR  R4, 0x16
        OUT  R6
        CMP  R6, R4
        STD  R3, 0x13(R6)
rn14:
        SWAP R5, R1
        CALL rs2
        PUSH R7
        LDD  R5, 0x2A(R6)
        CMP  R2, R4
        INC  R2
        POP  R3
        PUSH R4
        LDM  R4, 0x75A9
        POP  R1
        IADD R2, R2, 0xADB5
        SWAP R3, R5
        NOT  R3
        PUSH R7
        STD  R2, 0x2B(R6)
        SUB  R4, R7, R6
        AND  R3, R5, R2
        POP  R5
        SETC
        JZ   rn15
        LDD  R3, 0xE(R6)
        LDD  R2, 0x20(R6)
        INC  R1
rn15:
        OUT  R2
        INC  R2
        IADD R1, R6, 0x5
        STD  R2, 0xF(R1)
        PUSH R6
        POP  R5
        CALL rs1
        INT  0
        IADD R2, R1, 0x5D4F
        IADD R5, R7, 0xAF1A
        LDM  R7, 0x4
rn16:
        CALL rs3
        CALL rs3
        PUSH R1
        LDD  R5, 0x32(R6)
        POP  R5
        CALL rs3
        LDD  R1, 0xC(R6)
        PUSH R0
        POP  R3
        CMP  R7, R1
        LDM  R1, 0x73D0
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        IADD R1, R6, 0x24
        LDM  R5, 0xFFA0
        STD  R6, 0x5(R1)
        LDD  R3, 0x2A(R6)
        LDM  R3, 0xE187
        CALL rs1
        SETC
        ADD  R3, R6, R5
        INT  1
        JZ   rn18
        STD  R5, 0x11(R6)
        CMP  R6, R2
rn18:
        STD  R1, 0x2A(R6)
        IADD R4, R6, 0x1C
        LDM  R2, 0x40
        STD  R1, 0xA(R4)
        PUSH R1
        POP  R5
        SUB  R3, R1, R7
        PUSH R4
        LDD  R5, 0x23(R6)
        LDD  R1, 0x1B(R6)
        LDM  R5, 0x22C3
        POP  R1
        INC  R5
        IADD R5, R6, 0x2E
        LDM  R3, 0xFFC0
        LDD  R3, 0xF(R5)
        PUSH R3
        INC  R5
        IADD R5, R1, 0xF645
        MOV  R3, R0
        POP  R2
        CMP  R3, R7
        CALL rs1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        OUT  R2
        PUSH R4
        LDM  R5, 0xCB79
        MOV  R3, R0
        POP  R2
        OUT  R7
        SHL  R3, 0x19
        PUSH R2
        CMP  R7, R3
        POP  R4
        RET
rs2:
        JZ   rn19
        SUB  R5, R0, R2
        MOV  R3, R2
        INC  R4
rn19:
        SUB  R3, R2, R2
        JMP  rn20
        LDM  R5, 0xDE87
        SHL  R3, 0xB
        LDM  R2, 0x79C5
rn20:
        RET
rs3:
        LDD  R4, 0x2C(R6)
        STD  R3, 0x1C(R6)
        SUB  R1, R3, R1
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
0xB0006EB9
0x633364BB
0x6D95984D
0x23A09A49
0x8E8AA450
0x18B551F9
0x1CD6B4AA
0x9CEE5F65
0xDE05C054
0x0FDD6E09
0x693D7186
0x3CF43771
0xC9D5D605
0x1A37BD6A
0xD08EF08B
0x89CD0EE8
0x3E772A34
0x89312912
0x23BF88BD
0x9489C0FF
0x08BC3F45
0x095496BC
0x3F31898A
0x06CEE720
0x0B8DA6A7
0x0F636CE6
0x91CDF75E
0xD6A1A625
0x8C4E86B9
0xBF781B34
0x522FB92F
0xBAB0C63A
0xDB7DCD08
0x8AFB1936
0xBC9D9299
0xE13F558A
0xEE403AEB
0x7FD3623A
0x0D93D2EF
0x307EB2BB
0xAE603B02
0xB138B84B
0x1B5F40AE
0xBFE7D298
0x2CD517D9
0xE5735FDC
0x5DC1CBD9
0x1DF9A469
0xE7108C82
0x3AD29072
0xC9FA00FD
0x5274C2DE
0xF1226700
0x10D307F7
0xF2D0F0E7
0x054F32BD
0xEBDC64C9
0x4D135BC3
0x9F441B65
0x3937A713
0xE0A202C2
0x240F5475
0x5C5A41BB
0x22043C85
