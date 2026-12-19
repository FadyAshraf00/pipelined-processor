; ==========================================================================
; Program 362: Hazard matrix 2
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=521E  R2=900  R3=49B0  R4=521E  R5=900  R6=900  R7=FFFFFCBD
;   SP=FFF  Flags(C N Z)=100  OUT(7): 900 521E 900 49B0 521E 900 FFFFFCBD
;   instructions executed: 269
; ==========================================================================
; Hazard matrix 2
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xE96
        LDM  R2, 0x4A01
        LDM  R3, 0x4DC4
        LDM  R4, 0x5A8F
        LDM  R5, 0xF019
        LDM  R7, 0xDC79
        SWAP R3, R2
        MOV  R7, R3
        MOV  R4, R5
        ADD  R3, R2, R7
        STD  R3, 0xB00(R0)
        ADD  R7, R3, R2
        LDM  R3, 0x68A5
        IADD R4, R1, 0xE1EA
        MOV  R2, R1
        AND  R4, R7, R1
        STD  R4, 0xB01(R0)
        LDM  R1, 0x7FC6
        CALL hz_add
        STD  R5, 0xB02(R0)
        SUB  R2, R4, R4
        MOV  R5, R7
        IADD R4, R3, 0x115C
        AND  R7, R4, R2
        STD  R7, 0xB03(R0)
        LDM  R7, 0x910
        LDD  R4, 0x8(R7)
        STD  R4, 0xB04(R0)
        LDD  R2, 0xA91(R0)
        MOV  R3, R4
        MOV  R5, R4
        MOV  R4, R7
        INC  R2
        STD  R2, 0xB05(R0)
        MOV  R7, R6
        SWAP R4, R7
        IADD R5, R5, 0x9232
        ADD  R5, R5, R7
        LDD  R2, 0x7(R4)
        STD  R2, 0xB06(R0)
        LDM  R2, 0x712D
        AND  R5, R2, R1
        STD  R5, 0xB07(R0)
        IADD R2, R6, 0x8
        LDD  R4, 0xF(R2)
        STD  R4, 0xB08(R0)
        INC  R3
        LDM  R7, 0xFD03
        IADD R5, R2, 0x1DB4
        IADD R4, R5, 0x86D9
        MOV  R4, R3
        STD  R4, 0xB09(R0)
        SHL  R1, 0xD
        LDD  R7, 0xB(R6)
        IADD R3, R5, 0x2F70
        LDM  R7, 0x2F0B
        STD  R1, 0x3C(R6)
        SHR  R7, 0x1A
        SWAP R7, R3
        STD  R3, 0xB0A(R0)
        STD  R7, 0xB0B(R0)
        LDD  R7, 0xA80(R0)
        LDD  R4, 0x5(R6)
        LDD  R2, 0x1A(R6)
        LDM  R3, 0x32F9
        LDD  R3, 0x7(R7)
        STD  R3, 0xB0C(R0)
        IADD R3, R6, 0x29
        LDD  R5, 0x1B(R6)
        MOV  R1, R7
        STD  R7, 0x4(R3)
        SUB  R7, R1, R3
        SHL  R7, 0xC
        STD  R7, 0xB0D(R0)
        LDM  R2, 0xFFFF
        LDM  R5, 0xFDC0
        SHL  R2, 0xC
        NOP
        MOV  R4, R1
        LDM  R5, 0x0
        JZ   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB0E(R0)
        LDM  R0, 0xD9F1
        IADD R1, R1, 0x2A7
        LDD  R4, 0xC(R6)
        ADD  R2, R7, R0
        LDM  R0, 0
        ADD  R4, R1, R4
        ADD  R4, R5, R3
        INC  R2
        STD  R2, 0xB0F(R0)
        SHL  R1, 0x1E
        NOP
        LDD  R3, 0xD(R6)
        NOP
        MOV  R3, R1
        STD  R3, 0xB10(R0)
        IN   R5
        LDD  R4, 0x2(R5)
        STD  R4, 0xB11(R0)
        LDD  R5, 0xA9E(R0)
        LDD  R7, 0xB(R5)
        STD  R7, 0xB12(R0)
        ADD  R7, R4, R1
        MOV  R4, R1
        LDM  R5, 0xF94E
        LDM  R3, 0x0
        JN   hz2
        LDM  R3, 0x77
hz2:
        STD  R3, 0xB13(R0)
        IN   R4
        ADD  R5, R7, R5
        MOV  R2, R4
        STD  R2, 0xB14(R0)
        MOV  R3, R6
        NOP
        LDM  R2, 0x7ABC
        ADD  R5, R2, R4
        STD  R2, 0x1(R3)
        SHR  R7, 0x1B
        LDM  R1, 0x0
        JZ   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB15(R0)
        IADD R7, R3, 0xB3DA
        NOP
        AND  R1, R4, R7
        STD  R1, 0xB16(R0)
        NOT  R5
        LDM  R4, 0x0
        JZ   hz4
        LDM  R4, 0x77
hz4:
        STD  R4, 0xB17(R0)
        IADD R4, R7, 0xE809
        AND  R5, R4, R2
        STD  R5, 0xB18(R0)
        IN   R3
        STD  R1, 0x0(R3)
        SWAP R4, R5
        SWAP R1, R5
        STD  R1, 0xB19(R0)
        STD  R5, 0xB1A(R0)
        LDM  R5, 0x34B8
        INT  1
        CMP  R3, R5
        LDM  R3, 0x0
        JZ   hz5
        LDM  R3, 0x1
hz5:
        STD  R3, 0xB1B(R0)
        LDM  R2, 0x1
        LDM  R5, 0x9B78
        INC  R2
        NOP
        LDM  R1, 0x655B
        NOP
        LDM  R4, 0x0
        JC   hz6
        LDM  R4, 0x77
hz6:
        STD  R4, 0xB1C(R0)
        PUSH R6
        IADD R7, R7, 0x4CBE
        ADD  R1, R5, R1
        POP  R2
        IADD R5, R5, 0x5CB9
        ADD  R5, R5, R3
        LDD  R1, 0x4(R2)
        STD  R1, 0xB1D(R0)
        IN   R5
        LDM  R2, 0x9A6B
        LDM  R1, 0xAC85
        LDD  R1, 0xE(R5)
        STD  R1, 0xB1E(R0)
        INC  R2
        MOV  R7, R2
        JN   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB1F(R0)
        LDM  R2, 0x8000
        MOV  R2, R2
        NOT  R2
        LDM  R1, 0x0
        JC   hz8
        LDM  R1, 0x77
hz8:
        STD  R1, 0xB20(R0)
        SUB  R3, R2, R2
        NOP
        SUB  R1, R7, R3
        STD  R1, 0xB21(R0)
        AND  R7, R2, R1
        NOT  R7
        STD  R7, 0xB22(R0)
        LDM  R0, 0xCD6B
        ADD  R7, R1, R7
        NOP
        ADD  R2, R0, R7
        LDM  R0, 0
        INC  R2
        STD  R2, 0xB23(R0)
        LDM  R2, 0x3FEA
        IADD R7, R3, 0xA595
        NOP
        ADD  R1, R5, R7
        SUB  R1, R5, R2
        STD  R1, 0xB24(R0)
        LDM  R3, 0x8000
        LDM  R5, 0x5680
        NOT  R3
        LDM  R4, 0xF9B2
        NOP
        JC   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB25(R0)
        PUSH R6
        LDD  R5, 0xA(R6)
        ADD  R7, R3, R3
        POP  R1
        NOP
        LDM  R3, 0x5E62
        LDD  R7, 0x9(R1)
        STD  R7, 0xB26(R0)
        SUB  R7, R1, R3
        INC  R7
        STD  R7, 0xB27(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB28(R0)
        STD  R4, 0xB29(R0)
        PUSH R6
        MOV  R1, R5
        POP  R2
        ADD  R7, R5, R7
        LDM  R5, 0x61C4
        NOP
        STD  R5, 0x3(R2)
        PUSH R2
        IADD R3, R3, 0xFC16
        LDM  R3, 0x49B0
        POP  R5
        OUT  R5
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
0x0000093F
0x7BA918D2
0x00000906
0xD3A146A6
0x0000092A
0xC3F33139
0x00000904
0xDC7E6FAD
0x00000911
0x70CE796C
0x0000090F
0x9DD43E1F
0x00000913
0x607F46E0
0x00000938
0x37040EDB
0x00000937
0xB86FE179
0x00000916
0xD8CDD523
0x00000912
0xA0D3F9C3
0x00000940
0x73C0FC92
0x0000091D
0x9EAB060F
0x0000092D
0x859AC141
0x0000090F
0xD47DE137
0x00000916
0xBF0B04E5
