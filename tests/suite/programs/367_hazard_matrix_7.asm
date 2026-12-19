; ==========================================================================
; Program 367: Hazard matrix 7
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=933  R2=0  R3=933  R4=326E  R5=900  R6=900  R7=FFFF8386
;   SP=FFF  Flags(C N Z)=000  OUT(7): D4AB2800 933 0 933 326E 900 FFFF8386
;   instructions executed: 245
; ==========================================================================
; Hazard matrix 7
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x8F9E
        LDM  R2, 0xC12D
        LDM  R3, 0xBD3B
        LDM  R4, 0xFFAF
        LDM  R5, 0x3C7
        LDM  R7, 0xE125
        MOV  R7, R6
        MOV  R4, R5
        LDD  R3, 0xA(R7)
        STD  R3, 0xB00(R0)
        SETC
        MOV  R5, R3
        LDM  R1, 0x0
        JZ   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB01(R0)
        IADD R1, R4, 0xCE89
        LDM  R1, 0x93EF
        JC   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB02(R0)
        IADD R4, R6, 0x1A
        LDD  R5, 0x1B(R6)
        MOV  R3, R1
        LDM  R2, 0xAE56
        LDD  R7, 0x7(R4)
        STD  R7, 0xB03(R0)
        IN   R7
        LDD  R3, 0xA(R7)
        STD  R3, 0xB04(R0)
        MOV  R3, R6
        SWAP R3, R5
        LDD  R4, 0x1B(R6)
        LDD  R2, 0x9(R5)
        STD  R2, 0xB05(R0)
        SUB  R1, R2, R2
        ADD  R7, R4, R4
        MOV  R3, R2
        LDD  R5, 0x3(R6)
        SUB  R7, R3, R1
        STD  R7, 0xB06(R0)
        NOT  R1
        SHL  R1, 0x16
        STD  R1, 0xB07(R0)
        SWAP R4, R7
        IADD R3, R5, 0xFDB1
        MOV  R3, R5
        SUB  R5, R2, R4
        STD  R5, 0xB08(R0)
        MOV  R3, R6
        LDM  R1, 0x9E42
        NOP
        LDD  R7, 0x2(R3)
        STD  R7, 0xB09(R0)
        SHL  R3, 0x4
        NOP
        NOP
        PUSH R3
        POP  R1
        STD  R1, 0xB0A(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0B(R0)
        STD  R4, 0xB0C(R0)
        LDM  R3, 0x2ECD
        CMP  R2, R3
        LDM  R3, 0x0
        JC   hz3
        LDM  R3, 0x1
hz3:
        STD  R3, 0xB0D(R0)
        ADD  R7, R5, R1
        CMP  R7, R4
        LDM  R4, 0x0
        JC   hz4
        LDM  R4, 0x1
hz4:
        STD  R4, 0xB0E(R0)
        LDD  R7, 0xA8C(R0)
        ADD  R4, R5, R1
        LDD  R3, 0x8(R7)
        STD  R3, 0xB0F(R0)
        LDM  R3, 0x90F
        ADD  R4, R7, R7
        MOV  R7, R5
        STD  R4, 0x0(R3)
        IADD R2, R5, 0x729A
        IADD R3, R7, 0x9672
        MOV  R1, R3
        LDM  R1, 0x9E6E
        ADD  R4, R4, R2
        STD  R4, 0xB10(R0)
        ADD  R7, R4, R2
        LDD  R2, 0xB(R6)
        IADD R2, R5, 0xEA11
        LDM  R3, 0xC16B
        IADD R3, R7, 0x5D55
        STD  R3, 0xB11(R0)
        MOV  R1, R4
        IADD R5, R1, 0xC81D
        STD  R5, 0xB12(R0)
        SHR  R5, 0xD
        LDM  R3, 0xF4D2
        MOV  R2, R3
        JZ   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB13(R0)
        SHR  R2, 0x1F
        LDM  R4, 0x1F65
        JZ   hz6
        LDM  R1, 0x77
hz6:
        STD  R1, 0xB14(R0)
        SWAP R7, R4
        STD  R7, 0x3(R6)
        LDM  R0, 0x7762
        LDD  R1, 0x6(R6)
        ADD  R7, R0, R4
        LDM  R0, 0
        IADD R1, R3, 0x97DD
        ADD  R1, R2, R3
        LDD  R5, 0x1B(R6)
        MOV  R3, R7
        STD  R3, 0xB15(R0)
        SHL  R4, 0xA
        LDD  R2, 0x3(R6)
        IADD R2, R3, 0xC3C5
        ADD  R3, R5, R4
        STD  R3, 0xB16(R0)
        LDM  R3, 0x93C
        NOP
        MOV  R5, R1
        LDD  R1, 0x2(R6)
        STD  R2, 0x8(R3)
        LDD  R0, 0xA9D(R0)
        IADD R4, R1, 0xDCE5
        ADD  R3, R5, R0
        LDM  R0, 0
        LDM  R5, 0xDD9B
        NOP
        SUB  R2, R3, R5
        STD  R2, 0xB17(R0)
        NOT  R2
        LDD  R7, 0x17(R6)
        SWAP R7, R2
        STD  R7, 0xB18(R0)
        STD  R2, 0xB19(R0)
        SHL  R1, 0xA
        ADD  R4, R4, R2
        SHR  R1, 0xD
        STD  R1, 0xB1A(R0)
        SHL  R3, 0xB
        ADD  R1, R5, R1
        OUT  R3
        LDM  R4, 0x7FFF
        MOV  R1, R4
        CMP  R4, R1
        NOP
        JC   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB1B(R0)
        SWAP R7, R3
        ADD  R2, R3, R4
        SUB  R3, R1, R7
        STD  R3, 0xB1C(R0)
        SHL  R1, 0x19
        ADD  R7, R5, R7
        LDD  R2, 0x9(R6)
        SUB  R7, R1, R3
        STD  R7, 0xB1D(R0)
        SUB  R2, R5, R7
        LDD  R4, 0x13(R6)
        MOV  R4, R3
        MOV  R5, R4
        NOT  R2
        STD  R2, 0xB1E(R0)
        SWAP R2, R5
        NOP
        ADD  R1, R5, R4
        PUSH R2
        POP  R1
        STD  R1, 0xB1F(R0)
        SUB  R5, R4, R4
        MOV  R4, R1
        JC   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB20(R0)
        IADD R1, R4, 0xEA6C
        MOV  R7, R4
        ADD  R7, R7, R4
        STD  R1, 0x3F(R6)
        SUB  R3, R1, R4
        SUB  R1, R4, R3
        STD  R1, 0xB21(R0)
        CMP  R4, R2
        LDM  R7, 0x0
        JN   hz9
        LDM  R7, 0x77
hz9:
        STD  R7, 0xB22(R0)
        SWAP R1, R2
        CMP  R1, R2
        LDM  R4, 0x0
        JZ   hz10
        LDM  R4, 0x1
hz10:
        STD  R4, 0xB23(R0)
        NOT  R4
        IADD R1, R5, 0x9E6E
        STD  R4, 0x3A(R6)
        LDM  R4, 0x902
        MOV  R7, R2
        LDM  R2, 0x852
        STD  R3, 0xB(R4)
        SHR  R7, 0x3
        MOV  R1, R2
        IADD R1, R4, 0x1D64
        ADD  R3, R7, R2
        STD  R3, 0xB24(R0)
        IADD R4, R1, 0xC08
        LDM  R3, 0x2334
        SUB  R1, R2, R4
        STD  R1, 0xB25(R0)
        IADD R3, R6, 0x33
        MOV  R2, R4
        IADD R1, R4, 0x1F04
        LDD  R5, 0x1(R3)
        STD  R5, 0xB26(R0)
        MOV  R2, R6
        SWAP R5, R2
        LDM  R7, 0x8386
        MOV  R1, R3
        LDD  R2, 0x7(R5)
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
0x00000918
0xD96483EF
0x00000921
0xA1418544
0x00000906
0x6A6C7856
0x0000090B
0xD5C9C883
0x00000931
0x43C01FF0
0x0000091F
0x85AC930E
0x00000904
0x5F692757
0x00000901
0xFF745B69
0x0000091F
0x3D09CEA0
0x00000939
0x27830FDF
0x0000093F
0x34A0B937
0x0000093D
0x5BF5F2A9
0x0000092E
0x50825B3D
0x00000930
0x6590215A
0x0000090E
0x7B1AA092
0x00000925
0x79AAF291
