; ==========================================================================
; Program 416: Hazard matrix 56
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=33FE  R2=26800  R3=FAC  R4=74C6  R5=74C6  R6=900  R7=77
;   SP=FFF  Flags(C N Z)=000  OUT(8): FFFFD6D3 9A0 33FE 26800 FAC 74C6 74C6 77
;   instructions executed: 253
; ==========================================================================
; Hazard matrix 56
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x2BCF
        LDM  R2, 0xBE9C
        LDM  R3, 0xE11A
        LDM  R4, 0x8BB2
        LDM  R5, 0x59D7
        LDM  R7, 0xF180
        AND  R5, R2, R7
        LDD  R7, 0x12(R6)
        NOP
        SUB  R4, R5, R4
        STD  R4, 0xB00(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB01(R0)
        STD  R4, 0xB02(R0)
        PUSH R4
        POP  R5
        LDD  R2, 0xE(R6)
        NOP
        CMP  R5, R2
        LDM  R5, 0x0
        JZ   hz1
        LDM  R5, 0x1
hz1:
        STD  R5, 0xB03(R0)
        ADD  R5, R2, R7
        MOV  R7, R2
        ADD  R4, R2, R7
        ADD  R2, R5, R4
        STD  R2, 0xB04(R0)
        PUSH R6
        MOV  R2, R1
        POP  R5
        MOV  R4, R3
        MOV  R4, R7
        STD  R7, 0xC(R5)
        ADD  R1, R2, R5
        NOP
        ADD  R2, R3, R1
        STD  R2, 0xB05(R0)
        SUB  R7, R4, R4
        LDM  R2, 0x0
        JN   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB06(R0)
        SUB  R4, R3, R2
        LDM  R3, 0x2CE9
        ADD  R3, R2, R5
        LDM  R3, 0xCDD3
        INC  R4
        STD  R4, 0xB07(R0)
        INC  R1
        SUB  R5, R1, R3
        STD  R5, 0xB08(R0)
        PUSH R6
        ADD  R4, R3, R5
        POP  R2
        LDD  R7, 0xB(R6)
        NOP
        LDM  R7, 0x3498
        STD  R3, 0x1(R2)
        ADD  R4, R2, R3
        MOV  R7, R2
        OUT  R4
        LDD  R4, 0xA86(R0)
        LDM  R5, 0xAF0A
        MOV  R5, R2
        LDD  R2, 0xD(R4)
        STD  R2, 0xB09(R0)
        LDM  R5, 0x931
        MOV  R2, R7
        MOV  R3, R4
        IADD R2, R7, 0x7F40
        LDD  R4, 0x6(R5)
        STD  R4, 0xB0A(R0)
        MOV  R2, R5
        IADD R4, R5, 0xC113
        ADD  R3, R1, R2
        STD  R3, 0xB0B(R0)
        AND  R4, R1, R3
        ADD  R2, R7, R7
        CMP  R4, R7
        LDM  R1, 0x0
        JC   hz3
        LDM  R1, 0x1
hz3:
        STD  R1, 0xB0C(R0)
        SUB  R3, R2, R1
        LDD  R1, 0x1C(R6)
        ADD  R7, R1, R4
        SHR  R3, 0x18
        STD  R3, 0xB0D(R0)
        LDD  R4, 0xA80(R0)
        LDD  R3, 0x8(R4)
        STD  R3, 0xB0E(R0)
        IN   R4
        IADD R3, R3, 0xF9A8
        OUT  R4
        LDD  R0, 0xA93(R0)
        ADD  R5, R7, R0
        LDM  R0, 0
        NOT  R5
        STD  R5, 0xB0F(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB10(R0)
        IN   R4
        LDM  R1, 0x4801
        MOV  R2, R7
        LDM  R1, 0xE03B
        STD  R7, 0xC(R4)
        INC  R5
        LDD  R1, 0x1F(R6)
        ADD  R7, R7, R3
        IADD R7, R5, 0x3772
        STD  R7, 0xB11(R0)
        MOV  R4, R2
        LDM  R3, 0xBF0D
        IADD R5, R5, 0xE581
        NOP
        SWAP R5, R4
        STD  R5, 0xB12(R0)
        STD  R4, 0xB13(R0)
        SUB  R7, R5, R5
        SWAP R4, R7
        STD  R4, 0xB14(R0)
        STD  R7, 0xB15(R0)
        PUSH R6
        POP  R4
        ADD  R5, R1, R1
        STD  R2, 0xB(R4)
        INC  R5
        SUB  R1, R5, R2
        STD  R1, 0xB16(R0)
        SWAP R4, R7
        IADD R3, R5, 0x99EB
        LDM  R3, 0x578
        SHR  R4, 0x8
        STD  R4, 0xB17(R0)
        NOT  R5
        MOV  R7, R2
        MOV  R2, R1
        SHL  R5, 0x1E
        STD  R5, 0xB18(R0)
        SWAP R2, R3
        ADD  R1, R2, R2
        LDD  R5, 0xB(R6)
        ADD  R7, R1, R2
        CMP  R3, R5
        LDM  R2, 0x0
        JC   hz4
        LDM  R2, 0x1
hz4:
        STD  R2, 0xB19(R0)
        SHL  R5, 0x5
        ADD  R7, R5, R1
        STD  R7, 0xB1A(R0)
        LDM  R3, 0x0
        LDM  R3, 0xBB68
        SUB  R2, R3, R3
        LDM  R3, 0x54B5
        MOV  R2, R7
        JZ   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB1B(R0)
        LDD  R3, 0xA96(R0)
        IADD R5, R5, 0x50D6
        LDD  R2, 0x2(R3)
        STD  R2, 0xB1C(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB1D(R0)
        LDD  R3, 0xA85(R0)
        NOP
        LDM  R2, 0x5A00
        SWAP R3, R7
        STD  R7, 0xB1E(R0)
        STD  R3, 0xB1F(R0)
        PUSH R2
        LDD  R1, 0x5(R6)
        NOP
        POP  R3
        INC  R3
        STD  R3, 0xB20(R0)
        LDM  R3, 0x7FFF
        LDM  R3, 0xECEA
        NOT  R3
        LDM  R2, 0xC59D
        NOP
        LDM  R5, 0x0
        JZ   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB21(R0)
        NOT  R2
        MOV  R5, R7
        INC  R2
        STD  R2, 0xB22(R0)
        ADD  R3, R2, R7
        LDM  R1, 0x6011
        LDD  R4, 0x1D(R6)
        ADD  R7, R7, R5
        SHL  R3, 0x11
        STD  R3, 0xB23(R0)
        SWAP R2, R7
        NOP
        LDM  R5, 0x82B
        IADD R2, R5, 0xCC6F
        SUB  R1, R7, R4
        STD  R1, 0xB24(R0)
        LDM  R3, 0x92B
        STD  R7, 0x5(R3)
        LDM  R4, 0x908
        ADD  R5, R1, R7
        NOP
        LDM  R2, 0xFDA2
        STD  R5, 0x6(R4)
        MOV  R4, R3
        LDM  R3, 0xD74
        IADD R7, R7, 0xE7BC
        SUB  R2, R4, R3
        STD  R2, 0xB25(R0)
        LDM  R1, 0x923
        LDM  R3, 0x1B20
        MOV  R4, R5
        LDM  R3, 0xFAC
        STD  R2, 0x3(R1)
        IADD R1, R3, 0x2452
        LDM  R2, 0x556D
        MOV  R2, R3
        LDM  R7, 0x0
        JN   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB26(R0)
        IN   R2
        SHL  R2, 0x6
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
0x0000092A
0x8B167E29
0x0000092B
0x105F8796
0x00000913
0x1C39034B
0x00000935
0x8CA31412
0x00000918
0x16D0A123
0x0000090F
0x25C86B5B
0x00000905
0x587814DF
0x0000092A
0x774DAA07
0x00000919
0x3DA6BAFF
0x00000937
0x94A050E2
0x00000927
0x5C0BB56E
0x00000919
0xEDE51D6C
0x00000920
0xE9A0F66C
0x00000912
0x52534251
0x00000934
0x44CCB969
0x00000929
0x06611C94
