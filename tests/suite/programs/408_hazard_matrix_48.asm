; ==========================================================================
; Program 408: Hazard matrix 48
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=0  R3=0  R4=1234  R5=1234  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(8): 0 0 1 0 0 1234 1234 0
;   instructions executed: 273
; ==========================================================================
; Hazard matrix 48
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x9204
        LDM  R2, 0x74CA
        LDM  R3, 0xE39F
        LDM  R4, 0x204F
        LDM  R5, 0xC2BD
        LDM  R7, 0x5593
        SHR  R2, 0xE
        STD  R2, 0x7(R6)
        IADD R7, R1, 0x40B2
        INC  R7
        STD  R7, 0xB00(R0)
        INC  R2
        INT  0
        SHL  R2, 0x9
        STD  R2, 0xB01(R0)
        LDM  R2, 0x7FFF
        MOV  R2, R2
        AND  R2, R2, R2
        LDM  R4, 0x0
        JN   hz1
        LDM  R4, 0x77
hz1:
        STD  R4, 0xB02(R0)
        LDM  R1, 0xD86B
        CALL hz_add
        STD  R5, 0xB03(R0)
        MOV  R2, R6
        NOP
        STD  R4, 0x2(R2)
        AND  R7, R2, R4
        LDM  R3, 0x10D4
        LDM  R3, 0x76B2
        MOV  R7, R2
        JZ   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB04(R0)
        MOV  R3, R6
        SWAP R3, R5
        STD  R4, 0x2(R5)
        LDM  R2, 0x0
        LDM  R1, 0x2B64
        IADD R3, R2, 0xCC64
        LDM  R2, 0x0
        JZ   hz3
        LDM  R2, 0x77
hz3:
        STD  R2, 0xB05(R0)
        NOT  R5
        JZ   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB06(R0)
        ADD  R3, R5, R4
        LDM  R5, 0xD4E3
        LDM  R3, 0xC0A7
        INT  0
        LDM  R2, 0x0
        JN   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB07(R0)
        NOT  R1
        SUB  R3, R3, R1
        STD  R3, 0xB08(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB09(R0)
        STD  R4, 0xB0A(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0B(R0)
        STD  R4, 0xB0C(R0)
        LDM  R3, 0x906
        IADD R7, R4, 0xE94F
        LDD  R7, 0x1E(R6)
        IADD R4, R4, 0x1924
        STD  R1, 0x7(R3)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0D(R0)
        STD  R4, 0xB0E(R0)
        IADD R1, R2, 0x59FB
        SUB  R3, R1, R7
        STD  R3, 0xB0F(R0)
        LDM  R5, 0x0
        LDM  R4, 0x4074
        ADD  R5, R5, R4
        NOP
        JN   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB10(R0)
        LDM  R2, 0x16B1
        ADD  R3, R7, R5
        SWAP R2, R4
        STD  R4, 0xB11(R0)
        STD  R2, 0xB12(R0)
        AND  R4, R7, R7
        SUB  R3, R4, R2
        STD  R3, 0xB13(R0)
        SHL  R2, 0x1D
        LDM  R1, 0x90D9
        NOP
        AND  R3, R2, R3
        STD  R3, 0xB14(R0)
        LDM  R5, 0x8000
        LDM  R7, 0x3467
        AND  R5, R5, R7
        JC   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB15(R0)
        LDM  R3, 0x6005
        MOV  R7, R4
        MOV  R2, R3
        STD  R2, 0xB16(R0)
        LDM  R3, 0x0
        LDM  R1, 0x2B05
        IADD R5, R3, 0xA903
        MOV  R3, R5
        LDM  R3, 0x4708
        JZ   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB17(R0)
        INC  R2
        STD  R2, 0x22(R6)
        IADD R3, R7, 0xC502
        AND  R4, R3, R2
        STD  R4, 0xB18(R0)
        MOV  R5, R6
        LDD  R7, 0x6(R5)
        STD  R7, 0xB19(R0)
        LDD  R3, 0xA9A(R0)
        STD  R4, 0x6(R3)
        SHR  R2, 0xC
        NOP
        ADD  R5, R1, R5
        SHL  R2, 0x8
        STD  R2, 0xB1A(R0)
        INC  R5
        MOV  R7, R1
        MOV  R7, R3
        MOV  R3, R4
        NOT  R5
        STD  R5, 0xB1B(R0)
        INC  R3
        ADD  R1, R1, R4
        IADD R4, R2, 0x5B53
        MOV  R2, R5
        PUSH R3
        POP  R1
        STD  R1, 0xB1C(R0)
        IADD R5, R2, 0xE276
        STD  R5, 0x22(R6)
        IADD R7, R6, 0x31
        IADD R4, R4, 0x516
        NOP
        LDD  R1, 0x9(R7)
        STD  R1, 0xB1D(R0)
        IADD R1, R6, 0x3F
        ADD  R3, R3, R2
        LDD  R5, 0x3(R6)
        STD  R2, 0x9(R1)
        PUSH R6
        POP  R7
        STD  R1, 0x0(R7)
        SHL  R5, 0x7
        LDM  R4, 0xEBD6
        MOV  R1, R3
        OUT  R5
        MOV  R3, R6
        SWAP R3, R4
        NOP
        STD  R2, 0x0(R4)
        IADD R1, R6, 0x2E
        NOP
        STD  R5, 0xD(R1)
        IADD R1, R6, 0x9
        IADD R5, R5, 0x2A19
        ADD  R7, R3, R4
        LDM  R3, 0x70AE
        LDD  R3, 0x6(R1)
        STD  R3, 0xB1E(R0)
        ADD  R5, R6, R0
        LDM  R4, 0xD116
        ADD  R4, R3, R3
        NOP
        LDD  R2, 0x9(R5)
        STD  R2, 0xB1F(R0)
        MOV  R5, R3
        IADD R7, R4, 0xB88A
        OUT  R5
        SWAP R7, R4
        LDM  R3, 0x806C
        AND  R2, R7, R2
        STD  R2, 0xB20(R0)
        LDM  R0, 0x4781
        MOV  R7, R2
        MOV  R4, R2
        ADD  R3, R0, R4
        LDM  R0, 0
        NOP
        CMP  R3, R2
        LDM  R1, 0x0
        JZ   hz9
        LDM  R1, 0x1
hz9:
        STD  R1, 0xB21(R0)
        MOV  R4, R7
        LDD  R2, 0x1C(R6)
        SUB  R5, R4, R5
        STD  R5, 0xB22(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB23(R0)
        STD  R4, 0xB24(R0)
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
0x00000915
0x7B4B866E
0x0000092F
0xED7B410D
0x00000918
0xC23BDB73
0x00000940
0x8D96B0C3
0x00000907
0xFFDB3FAD
0x00000917
0xAD341EE6
0x0000090F
0x05B321C6
0x00000902
0x9EDED20E
0x00000933
0xE3D37BD6
0x00000916
0x0A5E5A8B
0x00000913
0x1F2C20C3
0x0000091E
0x4E0D2259
0x00000937
0xBD285AFE
0x00000940
0x372971A5
0x00000909
0x883FD9D9
0x00000919
0x1B4FE57B
