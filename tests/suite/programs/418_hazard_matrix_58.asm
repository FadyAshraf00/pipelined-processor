; ==========================================================================
; Program 418: Hazard matrix 58
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=77  R2=5E85  R3=FFFF8E23  R4=0  R5=FFFFB6BC  R6=900  R7=FFFF8E23
;   SP=FFF  Flags(C N Z)=010  OUT(8): 2444 FFFFDC98 77 5E85 FFFF8E23 0 FFFFB6BC FFFF8E23
;   instructions executed: 265
; ==========================================================================
; Hazard matrix 58
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xA5A2
        LDM  R2, 0x20B3
        LDM  R3, 0x4BD0
        LDM  R4, 0x1DF2
        LDM  R5, 0xF5C6
        LDM  R7, 0xCAAF
        LDM  R3, 0x1B63
        IADD R1, R7, 0x63B6
        SWAP R3, R2
        STD  R2, 0xB00(R0)
        STD  R3, 0xB01(R0)
        AND  R2, R1, R5
        NOP
        ADD  R4, R4, R3
        NOP
        OUT  R2
        MOV  R3, R1
        SWAP R1, R3
        STD  R1, 0xB02(R0)
        STD  R3, 0xB03(R0)
        MOV  R2, R6
        SWAP R2, R5
        MOV  R1, R4
        STD  R2, 0xF(R5)
        SHL  R3, 0x10
        LDD  R2, 0x6(R6)
        CMP  R3, R1
        LDM  R3, 0x0
        JC   hz1
        LDM  R3, 0x1
hz1:
        STD  R3, 0xB04(R0)
        MOV  R4, R6
        STD  R2, 0x1(R4)
        ADD  R1, R3, R7
        INC  R1
        STD  R1, 0xB05(R0)
        SHR  R4, 0xE
        NOP
        IADD R2, R7, 0x3E3E
        AND  R7, R4, R5
        STD  R7, 0xB06(R0)
        INC  R1
        MOV  R4, R5
        ADD  R5, R3, R1
        STD  R5, 0xB07(R0)
        LDD  R7, 0xA92(R0)
        STD  R3, 0xC(R7)
        PUSH R6
        POP  R4
        LDD  R5, 0x5(R6)
        LDD  R1, 0x2(R4)
        STD  R1, 0xB08(R0)
        ADD  R3, R7, R7
        LDM  R5, 0x567C
        NOP
        JZ   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB09(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0A(R0)
        IADD R4, R6, 0x1B
        LDD  R7, 0x4(R4)
        STD  R7, 0xB0B(R0)
        AND  R2, R3, R1
        NOP
        MOV  R3, R2
        LDM  R1, 0x0
        JC   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB0C(R0)
        SWAP R1, R3
        SWAP R5, R1
        STD  R5, 0xB0D(R0)
        STD  R1, 0xB0E(R0)
        ADD  R7, R3, R4
        ADD  R3, R2, R3
        NOT  R7
        STD  R7, 0xB0F(R0)
        IN   R7
        STD  R2, 0x4(R7)
        SHR  R1, 0x1F
        LDM  R2, 0x9F2B
        LDM  R1, 0x0
        JZ   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB10(R0)
        INC  R4
        ADD  R3, R4, R5
        STD  R3, 0xB11(R0)
        PUSH R1
        POP  R5
        LDM  R4, 0x169B
        NOP
        NOP
        NOT  R5
        STD  R5, 0xB12(R0)
        IN   R2
        ADD  R5, R1, R3
        MOV  R1, R7
        STD  R2, 0x18(R6)
        INC  R4
        SWAP R3, R4
        STD  R3, 0xB13(R0)
        STD  R4, 0xB14(R0)
        LDM  R1, 0xA211
        CALL hz_add
        STD  R5, 0xB15(R0)
        SHL  R3, 0x6
        LDM  R7, 0xDD96
        LDD  R4, 0xB(R6)
        IADD R4, R3, 0xD304
        STD  R4, 0xB16(R0)
        PUSH R2
        NOP
        POP  R4
        LDD  R1, 0x0(R6)
        NOP
        ADD  R1, R2, R2
        SHL  R4, 0x3
        STD  R4, 0xB17(R0)
        LDM  R3, 0x924
        NOP
        ADD  R7, R1, R7
        LDD  R7, 0x3(R3)
        STD  R7, 0xB18(R0)
        PUSH R6
        IADD R7, R5, 0x698E
        NOP
        POP  R4
        MOV  R3, R5
        NOP
        MOV  R7, R5
        LDD  R7, 0x6(R4)
        STD  R7, 0xB19(R0)
        IADD R1, R4, 0xC16E
        LDM  R3, 0x786E
        SHL  R1, 0x1E
        STD  R1, 0xB1A(R0)
        MOV  R3, R1
        IADD R7, R3, 0xD9BB
        STD  R7, 0xB1B(R0)
        LDM  R1, 0x915
        LDD  R7, 0xF(R1)
        STD  R7, 0xB1C(R0)
        SWAP R4, R5
        IADD R7, R5, 0xCA98
        STD  R7, 0xB1D(R0)
        ADD  R1, R7, R5
        OUT  R1
        SUB  R5, R1, R1
        MOV  R2, R1
        MOV  R4, R7
        LDM  R3, 0x0
        JN   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB1E(R0)
        IADD R2, R6, 0x26
        MOV  R1, R7
        MOV  R3, R5
        STD  R7, 0x0(R2)
        INC  R7
        MOV  R7, R5
        LDM  R3, 0x0
        JN   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB1F(R0)
        NOT  R3
        LDM  R2, 0xF48D
        IADD R1, R5, 0xBA8B
        ADD  R2, R4, R4
        ADD  R1, R3, R1
        STD  R1, 0xB20(R0)
        ADD  R3, R4, R1
        SWAP R2, R3
        STD  R2, 0xB21(R0)
        STD  R3, 0xB22(R0)
        PUSH R2
        LDM  R4, 0xCA39
        LDD  R1, 0x1F(R6)
        POP  R7
        AND  R2, R1, R7
        STD  R2, 0xB23(R0)
        SWAP R4, R5
        INT  1
        AND  R1, R7, R4
        STD  R1, 0xB24(R0)
        IADD R3, R7, 0xD894
        NOP
        LDM  R4, 0x6FF
        NOP
        LDM  R1, 0x0
        JN   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB25(R0)
        SHL  R3, 0x5
        NOP
        INT  1
        JN   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB26(R0)
        MOV  R3, R6
        SWAP R3, R5
        IADD R4, R7, 0x9E2C
        ADD  R7, R7, R2
        LDD  R4, 0x17(R6)
        STD  R2, 0xA(R5)
        ADD  R1, R4, R5
        LDM  R5, 0xB6BC
        INT  1
        JC   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB27(R0)
        INC  R7
        LDM  R2, 0x5E85
        PUSH R7
        POP  R3
        STD  R3, 0xB28(R0)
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
0x00000930
0xBC585F37
0x0000093B
0x590C5248
0x00000904
0xF15069CB
0x0000092E
0x9B6E524C
0x0000093C
0x44876995
0x0000093E
0xE47FA341
0x00000902
0xF0FE891B
0x0000092C
0x75901BCC
0x0000093F
0xBA2B5BB5
0x0000093F
0x22C4E945
0x0000090E
0x83C1F345
0x00000922
0xCF12AAF2
0x0000093E
0x5D16E4ED
0x00000925
0x3183744D
0x00000930
0xB4AAEB39
0x00000909
0x3EDD4EFF
