; ==========================================================================
; Program 414: Hazard matrix 54
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=FFFFE2DB  R3=77  R4=FFFFF5C4  R5=FFFFD7BF  R6=900  R7=FFFFEABC
;   SP=FFF  Flags(C N Z)=000  OUT(9): 804 1 66 0 FFFFE2DB 77 FFFFF5C4 FFFFD7BF FFFFEABC
;   instructions executed: 264
; ==========================================================================
; Hazard matrix 54
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xCEE2
        LDM  R2, 0x1D62
        LDM  R3, 0xB420
        LDM  R4, 0x3E39
        LDM  R5, 0x8208
        LDM  R7, 0x3548
        LDM  R5, 0x0
        MOV  R7, R5
        SHL  R5, 0xA
        JZ   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB00(R0)
        IADD R7, R1, 0x52F5
        SWAP R4, R7
        STD  R4, 0xB01(R0)
        STD  R7, 0xB02(R0)
        SHR  R1, 0xC
        NOP
        SWAP R1, R5
        STD  R5, 0xB03(R0)
        STD  R1, 0xB04(R0)
        CMP  R1, R3
        JZ   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB05(R0)
        MOV  R5, R6
        LDM  R7, 0xC565
        NOP
        IADD R1, R4, 0xE693
        STD  R1, 0xF(R5)
        SWAP R7, R3
        LDD  R2, 0x1B(R6)
        MOV  R3, R5
        SUB  R5, R7, R2
        STD  R5, 0xB06(R0)
        IADD R1, R6, 0x3E
        LDM  R2, 0x1C1A
        IADD R2, R4, 0x35A2
        LDM  R5, 0xB133
        LDD  R2, 0x9(R1)
        STD  R2, 0xB07(R0)
        LDD  R5, 0xA91(R0)
        LDM  R3, 0x3380
        ADD  R2, R2, R5
        STD  R2, 0xB08(R0)
        SWAP R7, R2
        NOP
        ADD  R5, R4, R5
        AND  R7, R5, R2
        STD  R7, 0xB09(R0)
        IADD R1, R7, 0xFCD9
        LDD  R3, 0x1B(R6)
        CMP  R1, R3
        LDM  R2, 0x0
        JN   hz3
        LDM  R2, 0x1
hz3:
        STD  R2, 0xB0A(R0)
        AND  R3, R1, R7
        NOP
        LDM  R7, 0x0
        JZ   hz4
        LDM  R7, 0x77
hz4:
        STD  R7, 0xB0B(R0)
        SHL  R7, 0x8
        LDM  R7, 0x1E99
        JN   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB0C(R0)
        SWAP R7, R3
        ADD  R2, R4, R5
        LDM  R4, 0x79D6
        IADD R5, R7, 0x427A
        ADD  R2, R1, R3
        STD  R2, 0xB0D(R0)
        SWAP R7, R3
        LDM  R4, 0xF5C2
        SHL  R3, 0x10
        STD  R3, 0xB0E(R0)
        NOT  R2
        LDM  R5, 0x1ED4
        JN   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB0F(R0)
        LDD  R3, 0xA8D(R0)
        AND  R2, R3, R1
        STD  R2, 0xB10(R0)
        ADD  R2, R1, R4
        IADD R1, R7, 0x5A2B
        STD  R2, 0x9(R6)
        LDD  R7, 0xA87(R0)
        IADD R1, R1, 0x44D2
        MOV  R3, R2
        ADD  R2, R3, R2
        NOT  R7
        STD  R7, 0xB11(R0)
        PUSH R4
        MOV  R2, R5
        ADD  R2, R7, R2
        POP  R3
        ADD  R4, R7, R2
        NOP
        NOT  R3
        STD  R3, 0xB12(R0)
        AND  R2, R3, R7
        LDM  R5, 0x7CE1
        LDD  R5, 0xA(R6)
        OUT  R2
        ADD  R5, R6, R0
        LDD  R3, 0x7(R5)
        STD  R3, 0xB13(R0)
        SHR  R5, 0x2
        ADD  R4, R4, R7
        IADD R3, R4, 0x6363
        AND  R1, R5, R2
        STD  R1, 0xB14(R0)
        LDM  R7, 0x928
        ADD  R3, R4, R5
        MOV  R1, R3
        LDD  R1, 0xF(R7)
        STD  R1, 0xB15(R0)
        LDM  R2, 0x7FFF
        MOV  R5, R2
        SHR  R2, 0x8
        INT  1
        JN   hz7
        LDM  R5, 0x77
hz7:
        STD  R5, 0xB16(R0)
        LDM  R1, 0xF511
        CALL hz_add
        STD  R5, 0xB17(R0)
        IN   R1
        ADD  R4, R2, R3
        MOV  R4, R1
        STD  R4, 0xB18(R0)
        NOT  R2
        SHL  R2, 0x4
        STD  R2, 0xB19(R0)
        SETC
        JN   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB1A(R0)
        SHL  R3, 0x14
        NOP
        IADD R1, R5, 0x558
        SUB  R4, R7, R3
        STD  R4, 0xB1B(R0)
        SUB  R1, R4, R5
        IADD R7, R3, 0x489
        MOV  R2, R5
        ADD  R5, R3, R7
        AND  R3, R4, R1
        STD  R3, 0xB1C(R0)
        ADD  R1, R2, R3
        SWAP R1, R2
        STD  R2, 0xB1D(R0)
        STD  R1, 0xB1E(R0)
        ADD  R7, R4, R7
        INT  0
        JZ   hz9
        LDM  R2, 0x77
hz9:
        STD  R2, 0xB1F(R0)
        LDD  R4, 0xA8D(R0)
        LDM  R1, 0xB369
        NOP
        IADD R2, R4, 0x55CA
        STD  R2, 0xB20(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB21(R0)
        STD  R4, 0xB22(R0)
        SHR  R1, 0x1E
        SHL  R1, 0x13
        STD  R1, 0xB23(R0)
        SWAP R4, R1
        MOV  R2, R4
        ADD  R2, R1, R3
        STD  R2, 0xB24(R0)
        ADD  R7, R6, R0
        LDD  R2, 0xC(R7)
        STD  R2, 0xB25(R0)
        NOT  R1
        LDM  R3, 0xEC6B
        LDM  R4, 0x0
        JC   hz10
        LDM  R4, 0x77
hz10:
        STD  R4, 0xB26(R0)
        SHR  R7, 0x1F
        NOP
        MOV  R5, R2
        NOP
        PUSH R7
        POP  R2
        STD  R2, 0xB27(R0)
        SHL  R2, 0x1E
        ADD  R1, R4, R4
        SUB  R7, R2, R3
        STD  R7, 0xB28(R0)
        INC  R2
        IADD R3, R1, 0x53F
        MOV  R5, R3
        OUT  R2
        LDM  R4, 0x1
        LDM  R5, 0x89FF
        ADD  R3, R4, R5
        LDM  R4, 0xF5C4
        MOV  R3, R4
        JC   hz11
        LDM  R7, 0x77
hz11:
        STD  R7, 0xB29(R0)
        AND  R3, R7, R1
        IADD R5, R5, 0x4DBF
        ADD  R1, R4, R7
        OUT  R3
        LDM  R2, 0xFFFF
        LDM  R2, 0xE2DB
        SETC
        LDM  R7, 0xEABC
        NOP
        JZ   hz12
        LDM  R3, 0x77
hz12:
        STD  R3, 0xB2A(R0)
        INC  R5
        LDM  R1, 0x0
        JN   hz13
        LDM  R1, 0x77
hz13:
        STD  R1, 0xB2B(R0)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        OUT  R7
        HLT

hz_add: ADD  R5, R1, R2
        RET
hz_ld:  LDD  R7, 0x5(R6)
        RET
hz_nest: PUSH R1
        LDM  R1, 0x1234
        CALL hz_add
        POP  R1
        MOV  R4, R5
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
.ORG A80
0x00000918
0xEFD9B0EB
0x00000903
0x6E9900EB
0x00000933
0xE1691326
0x00000924
0x7384B33B
0x00000931
0xFCD0BBEE
0x00000923
0xD165A714
0x00000900
0x5DCD86C4
0x0000091F
0xC3A03728
0x0000090F
0xE8A23A59
0x00000915
0xAE1FD2E9
0x00000928
0x6AC58E83
0x00000913
0xA7341BC9
0x0000093A
0x8CD837DB
0x0000092A
0x9B235D42
0x00000940
0xAEBD0F15
0x0000090E
0x1D071D7D
