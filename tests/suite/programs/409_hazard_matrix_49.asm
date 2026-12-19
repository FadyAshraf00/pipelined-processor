; ==========================================================================
; Program 409: Hazard matrix 49
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFA5F7  R2=5060  R3=4FE9  R4=4FE9  R5=77  R6=900  R7=77
;   SP=FFF  Flags(C N Z)=000  OUT(7): 234A FFFFA5F7 5060 4FE9 4FE9 77 77
;   instructions executed: 298
; ==========================================================================
; Hazard matrix 49
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xEA4F
        LDM  R2, 0xA78E
        LDM  R3, 0x268A
        LDM  R4, 0x3630
        LDM  R5, 0x681B
        LDM  R7, 0x3108
        LDM  R7, 0x8000
        LDM  R1, 0x9927
        SETC
        LDM  R3, 0xB91
        INT  0
        LDM  R4, 0x0
        JZ   hz1
        LDM  R4, 0x77
hz1:
        STD  R4, 0xB00(R0)
        SUB  R3, R1, R5
        ADD  R4, R2, R1
        MOV  R4, R7
        IADD R5, R7, 0x6326
        SWAP R3, R2
        STD  R2, 0xB01(R0)
        STD  R3, 0xB02(R0)
        LDM  R2, 0x8000
        MOV  R4, R2
        SHL  R2, 0x8
        NOP
        MOV  R5, R4
        JN   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB03(R0)
        ADD  R5, R1, R2
        MOV  R3, R4
        ADD  R1, R7, R2
        ADD  R2, R2, R2
        INC  R5
        STD  R5, 0xB04(R0)
        LDM  R0, 0xB74A
        ADD  R7, R0, R2
        LDM  R0, 0
        INT  1
        SUB  R3, R7, R1
        STD  R3, 0xB05(R0)
        IADD R3, R6, 0x2F
        MOV  R1, R2
        LDD  R4, 0xD(R3)
        STD  R4, 0xB06(R0)
        NOT  R7
        ADD  R2, R3, R5
        LDM  R5, 0xD3EA
        ADD  R4, R5, R2
        SWAP R3, R7
        STD  R3, 0xB07(R0)
        STD  R7, 0xB08(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB09(R0)
        LDM  R3, 0xFFFF
        MOV  R1, R3
        IADD R2, R3, 0xB6DC
        LDM  R4, 0x0
        JN   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB0A(R0)
        SWAP R2, R4
        LDM  R1, 0x74F4
        NOP
        IADD R7, R1, 0x1F43
        ADD  R4, R4, R2
        STD  R4, 0xB0B(R0)
        IN   R7
        IADD R3, R2, 0x262F
        IADD R5, R1, 0xFD06
        IADD R2, R1, 0xAB4C
        LDD  R4, 0xA(R7)
        STD  R4, 0xB0C(R0)
        MOV  R2, R6
        SWAP R1, R2
        ADD  R2, R5, R2
        ADD  R2, R3, R3
        MOV  R5, R7
        LDD  R7, 0xC(R1)
        STD  R7, 0xB0D(R0)
        MOV  R2, R6
        SWAP R2, R3
        IADD R4, R1, 0x8A5
        ADD  R7, R4, R4
        MOV  R4, R7
        STD  R1, 0xC(R3)
        SWAP R1, R4
        OUT  R1
        SHR  R4, 0x2
        NOP
        SHL  R4, 0xE
        STD  R4, 0xB0E(R0)
        MOV  R5, R6
        SWAP R7, R5
        IADD R2, R2, 0x9125
        NOP
        LDM  R3, 0x54C2
        STD  R1, 0x0(R7)
        NOT  R2
        MOV  R3, R5
        MOV  R3, R2
        STD  R3, 0xB0F(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB10(R0)
        STD  R4, 0xB11(R0)
        IN   R5
        MOV  R3, R4
        CMP  R5, R4
        LDM  R2, 0x0
        JN   hz4
        LDM  R2, 0x1
hz4:
        STD  R2, 0xB12(R0)
        LDM  R3, 0x929
        MOV  R7, R1
        LDD  R2, 0x3(R3)
        STD  R2, 0xB13(R0)
        LDM  R2, 0x934
        LDD  R5, 0x4(R2)
        STD  R5, 0xB14(R0)
        LDM  R0, 0x1454
        LDM  R5, 0xC052
        ADD  R4, R2, R0
        LDM  R0, 0
        ADD  R1, R5, R5
        IADD R5, R3, 0x56B5
        ADD  R7, R1, R4
        STD  R7, 0xB15(R0)
        LDD  R4, 0xA93(R0)
        MOV  R1, R7
        SHL  R4, 0xA
        STD  R4, 0xB16(R0)
        MOV  R3, R6
        MOV  R4, R7
        MOV  R5, R2
        STD  R7, 0x0(R3)
        AND  R2, R1, R4
        LDD  R7, 0x15(R6)
        ADD  R5, R7, R7
        MOV  R1, R5
        SHR  R2, 0x7
        STD  R2, 0xB17(R0)
        IADD R1, R6, 0xB
        LDM  R4, 0x1713
        ADD  R5, R3, R2
        LDD  R4, 0xC(R1)
        STD  R4, 0xB18(R0)
        ADD  R1, R2, R7
        LDM  R5, 0x3B69
        ADD  R7, R3, R3
        LDD  R7, 0xB(R6)
        ADD  R5, R4, R1
        STD  R5, 0xB19(R0)
        ADD  R4, R6, R0
        ADD  R2, R3, R5
        NOP
        STD  R7, 0xD(R4)
        ADD  R2, R1, R4
        LDM  R1, 0xA482
        NOP
        MOV  R1, R7
        JN   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB1A(R0)
        NOT  R7
        AND  R5, R7, R1
        STD  R5, 0xB1B(R0)
        MOV  R7, R6
        MOV  R2, R4
        LDM  R1, 0xE1DB
        STD  R5, 0x6(R7)
        LDM  R7, 0x935
        IADD R3, R1, 0x4311
        LDD  R4, 0x10(R6)
        LDD  R3, 0x1(R7)
        STD  R3, 0xB1C(R0)
        MOV  R4, R6
        LDD  R7, 0x10(R6)
        ADD  R3, R7, R3
        LDD  R7, 0x19(R6)
        LDD  R7, 0xE(R4)
        STD  R7, 0xB1D(R0)
        AND  R5, R4, R7
        SUB  R3, R3, R5
        STD  R3, 0xB1E(R0)
        INC  R3
        LDM  R4, 0x2F61
        MOV  R7, R5
        LDM  R3, 0x0
        JZ   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB1F(R0)
        SUB  R5, R4, R7
        ADD  R1, R2, R1
        LDM  R7, 0xC223
        MOV  R3, R4
        SHR  R5, 0xE
        STD  R5, 0xB20(R0)
        INC  R2
        LDM  R5, 0x0
        JZ   hz7
        LDM  R5, 0x77
hz7:
        STD  R5, 0xB21(R0)
        ADD  R3, R4, R1
        MOV  R5, R2
        NOP
        LDM  R7, 0x8B69
        AND  R4, R3, R4
        STD  R4, 0xB22(R0)
        IADD R5, R6, 0x3C
        STD  R3, 0x2(R5)
        MOV  R5, R1
        NOP
        SUB  R4, R5, R4
        STD  R4, 0xB23(R0)
        IADD R1, R2, 0x87D1
        NOP
        SUB  R4, R4, R1
        STD  R4, 0xB24(R0)
        LDM  R2, 0x0
        LDM  R2, 0x56CB
        SETC
        INT  0
        LDM  R2, 0x0
        JZ   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB25(R0)
        SUB  R1, R1, R5
        NOP
        LDM  R2, 0xA9D
        NOP
        JN   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB26(R0)
        SHR  R5, 0x13
        LDM  R7, 0x0
        JN   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB27(R0)
        PUSH R4
        NOP
        LDD  R2, 0x5(R6)
        POP  R3
        LDD  R2, 0x3(R6)
        MOV  R5, R1
        ADD  R5, R2, R7
        ADD  R2, R7, R3
        STD  R2, 0xB28(R0)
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
0x0000091A
0xFE6DC6D5
0x0000091A
0x95EB6845
0x0000090F
0x6D6E0ACD
0x00000925
0x82280C7F
0x00000935
0x4B0C2E47
0x0000092D
0xD2827DE0
0x00000927
0xBB5C5845
0x0000093E
0xD5F04F18
0x0000091C
0x2172469C
0x00000917
0xD4C1DA19
0x00000905
0x7D37A8F7
0x00000900
0x766B5D04
0x00000921
0x1C09DE4E
0x00000915
0xBFF1217A
0x00000901
0xE3ECC50C
0x00000901
0x2345684E
