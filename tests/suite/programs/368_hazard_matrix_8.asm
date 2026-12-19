; ==========================================================================
; Program 368: Hazard matrix 8
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=FFFF86B6  R3=0  R4=0  R5=FFFF86B6  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(6): 0 FFFF86B6 0 0 FFFF86B6 0
;   instructions executed: 285
; ==========================================================================
; Hazard matrix 8
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF4C9
        LDM  R2, 0xE20F
        LDM  R3, 0x8E1B
        LDM  R4, 0x9182
        LDM  R5, 0xFF27
        LDM  R7, 0x59C7
        LDM  R5, 0xFFFF
        LDM  R5, 0xD7BD
        SHL  R5, 0x15
        MOV  R5, R1
        LDM  R2, 0x35F9
        LDM  R4, 0x0
        JN   hz1
        LDM  R4, 0x77
hz1:
        STD  R4, 0xB00(R0)
        CMP  R7, R5
        MOV  R1, R2
        MOV  R7, R5
        INT  0
        LDM  R4, 0x0
        JN   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB01(R0)
        CMP  R5, R7
        LDM  R3, 0x3183
        LDM  R3, 0x507A
        LDM  R7, 0x0
        JN   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB02(R0)
        NOT  R3
        LDM  R5, 0x1AED
        NOP
        SWAP R5, R3
        STD  R5, 0xB03(R0)
        STD  R3, 0xB04(R0)
        IADD R5, R6, 0x26
        STD  R7, 0xD(R5)
        LDM  R4, 0x915
        NOP
        IADD R7, R7, 0xEB9D
        LDD  R2, 0xE(R6)
        LDD  R1, 0x9(R4)
        STD  R1, 0xB05(R0)
        AND  R3, R2, R7
        LDD  R1, 0x0(R6)
        SUB  R2, R3, R7
        STD  R2, 0xB06(R0)
        IADD R7, R6, 0x21
        STD  R3, 0x6(R7)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB07(R0)
        NOT  R4
        INT  1
        ADD  R7, R4, R5
        STD  R7, 0xB08(R0)
        MOV  R3, R6
        LDD  R7, 0x2(R6)
        ADD  R7, R7, R1
        IADD R1, R5, 0x9889
        LDD  R5, 0x9(R3)
        STD  R5, 0xB09(R0)
        AND  R3, R4, R7
        AND  R4, R3, R7
        STD  R4, 0xB0A(R0)
        IADD R1, R3, 0x52C0
        LDM  R3, 0x730E
        MOV  R3, R1
        STD  R3, 0xB0B(R0)
        LDM  R3, 0x91A
        IADD R4, R5, 0x2095
        LDD  R7, 0x1(R3)
        STD  R7, 0xB0C(R0)
        IN   R2
        LDD  R4, 0x1(R2)
        STD  R4, 0xB0D(R0)
        SHR  R2, 0x8
        SHL  R2, 0x3
        STD  R2, 0xB0E(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0F(R0)
        STD  R4, 0xB10(R0)
        LDM  R3, 0xFFFF
        LDM  R1, 0x9CD4
        SHL  R3, 0x3
        NOP
        MOV  R4, R7
        INT  0
        JC   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB11(R0)
        LDM  R7, 0x92C
        LDD  R3, 0x7(R6)
        LDM  R4, 0x989B
        STD  R4, 0xA(R7)
        IN   R2
        STD  R1, 0x2(R2)
        SWAP R5, R1
        MOV  R5, R7
        IADD R7, R1, 0xD2C2
        STD  R7, 0xB12(R0)
        ADD  R4, R6, R0
        IADD R2, R2, 0x2282
        LDD  R5, 0x19(R6)
        LDD  R5, 0x2(R4)
        STD  R5, 0xB13(R0)
        PUSH R7
        NOP
        POP  R4
        IADD R5, R7, 0x69BC
        MOV  R2, R5
        LDM  R1, 0x67B7
        NOT  R4
        STD  R4, 0xB14(R0)
        PUSH R2
        POP  R4
        SHR  R4, 0x7
        STD  R4, 0xB15(R0)
        NOT  R7
        LDM  R7, 0x0
        JC   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB16(R0)
        PUSH R6
        LDM  R1, 0x55D2
        POP  R5
        LDD  R2, 0x2(R5)
        STD  R2, 0xB17(R0)
        SUB  R1, R7, R3
        MOV  R4, R3
        NOP
        LDD  R2, 0xC(R6)
        SHL  R1, 0x6
        STD  R1, 0xB18(R0)
        LDM  R1, 0x8BF4
        ADD  R2, R7, R7
        SHL  R1, 0x2
        STD  R1, 0xB19(R0)
        LDD  R1, 0xA80(R0)
        STD  R4, 0x8(R1)
        SUB  R5, R1, R4
        MOV  R2, R7
        MOV  R4, R3
        MOV  R4, R7
        LDM  R5, 0x0
        JZ   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB1A(R0)
        ADD  R2, R6, R0
        IADD R4, R4, 0x17DD
        LDD  R1, 0x5(R6)
        STD  R5, 0x8(R2)
        INC  R5
        MOV  R2, R7
        MOV  R3, R2
        JC   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB1B(R0)
        ADD  R1, R6, R0
        LDD  R5, 0xA(R1)
        STD  R5, 0xB1C(R0)
        CMP  R3, R3
        LDM  R7, 0xB240
        MOV  R5, R7
        MOV  R1, R5
        LDM  R2, 0x0
        JC   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB1D(R0)
        PUSH R5
        IADD R5, R4, 0xB2E1
        NOP
        POP  R2
        ADD  R3, R7, R7
        MOV  R3, R5
        IADD R4, R4, 0xB99B
        NOT  R2
        STD  R2, 0xB1E(R0)
        SHL  R7, 0x3
        ADD  R3, R3, R2
        IADD R1, R1, 0x376
        MOV  R3, R7
        STD  R3, 0xB1F(R0)
        LDM  R4, 0xA5CE
        INT  0
        STD  R4, 0x31(R6)
        LDM  R7, 0x1
        LDM  R1, 0x86B6
        CMP  R7, R1
        LDM  R2, 0x0
        JC   hz9
        LDM  R2, 0x77
hz9:
        STD  R2, 0xB20(R0)
        MOV  R3, R6
        SWAP R2, R3
        IADD R4, R5, 0xC215
        IADD R5, R3, 0x4511
        STD  R4, 0x8(R2)
        AND  R5, R7, R2
        SWAP R5, R2
        STD  R2, 0xB21(R0)
        STD  R5, 0xB22(R0)
        AND  R5, R1, R3
        NOP
        IADD R7, R2, 0x22FE
        INC  R5
        STD  R5, 0xB23(R0)
        SUB  R3, R2, R7
        ADD  R4, R2, R5
        ADD  R7, R2, R1
        MOV  R7, R1
        SHR  R3, 0xB
        STD  R3, 0xB24(R0)
        SHR  R3, 0x17
        AND  R4, R5, R3
        STD  R4, 0xB25(R0)
        PUSH R1
        LDD  R3, 0x1F(R6)
        POP  R5
        AND  R1, R4, R5
        STD  R1, 0xB26(R0)
        ADD  R5, R7, R4
        MOV  R7, R4
        ADD  R2, R5, R7
        STD  R2, 0xB27(R0)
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
0x00000922
0x1FBDBD33
0x00000934
0xD56A0EC3
0x00000918
0x6C985C30
0x00000910
0x2291636D
0x00000933
0xC8F68D26
0x00000916
0xF55BB1AE
0x00000928
0xA75C0E0D
0x0000092B
0x0043A77D
0x0000091E
0x19727AA8
0x00000908
0x6C319A6B
0x0000090E
0x029E243F
0x00000930
0xD8F5100E
0x0000091C
0x22B365E5
0x00000906
0xE7C6D070
0x0000090C
0x70B4E138
0x0000090E
0xC666CFE1
