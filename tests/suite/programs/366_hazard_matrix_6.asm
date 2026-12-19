; ==========================================================================
; Program 366: Hazard matrix 6
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FF316800  R2=FF317A34  R3=77  R4=FFFFE62D  R5=1234  R6=900  R7=4D000000
;   SP=FFF  Flags(C N Z)=010  OUT(7): 0 FF316800 FF317A34 77 FFFFE62D 1234 4D000000
;   instructions executed: 301
; ==========================================================================
; Hazard matrix 6
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF338
        LDM  R2, 0x9D91
        LDM  R3, 0x37EB
        LDM  R4, 0x114F
        LDM  R5, 0xDC21
        LDM  R7, 0x5178
        LDM  R2, 0x0
        LDM  R7, 0xCD4B
        SHL  R2, 0x1B
        JZ   hz1
        LDM  R2, 0x77
hz1:
        STD  R2, 0xB00(R0)
        SWAP R1, R7
        NOP
        NOP
        ADD  R3, R7, R1
        STD  R3, 0xB01(R0)
        SUB  R4, R7, R5
        MOV  R2, R5
        LDM  R5, 0xC57F
        MOV  R5, R2
        JC   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB02(R0)
        PUSH R5
        NOP
        POP  R3
        MOV  R4, R2
        MOV  R2, R1
        NOP
        SHR  R3, 0x17
        STD  R3, 0xB03(R0)
        LDD  R0, 0xA83(R0)
        NOP
        ADD  R3, R2, R0
        LDM  R0, 0
        MOV  R5, R4
        IADD R4, R2, 0xF7F4
        ADD  R1, R4, R3
        STD  R1, 0xB04(R0)
        IADD R7, R5, 0xCA30
        LDM  R5, 0x4A3F
        LDM  R1, 0xF376
        LDM  R4, 0x0
        JZ   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB05(R0)
        IN   R3
        LDM  R5, 0xD25E
        NOP
        LDD  R7, 0x2(R6)
        SHL  R3, 0x9
        STD  R3, 0xB06(R0)
        NOT  R5
        MOV  R4, R7
        ADD  R7, R5, R2
        STD  R7, 0xB07(R0)
        LDD  R5, 0xA9C(R0)
        LDD  R7, 0x4(R6)
        MOV  R2, R7
        STD  R4, 0xC(R5)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB08(R0)
        MOV  R7, R6
        SWAP R1, R7
        NOP
        NOP
        NOP
        LDD  R7, 0x3(R1)
        STD  R7, 0xB09(R0)
        SWAP R1, R3
        IADD R1, R2, 0x2C94
        AND  R5, R4, R3
        STD  R5, 0xB0A(R0)
        SWAP R3, R2
        MOV  R4, R3
        ADD  R3, R2, R7
        STD  R3, 0xB0B(R0)
        INC  R3
        IADD R7, R4, 0xB484
        SUB  R5, R4, R3
        STD  R5, 0xB0C(R0)
        SWAP R3, R7
        IADD R2, R2, 0xE3BB
        MOV  R5, R1
        INC  R3
        STD  R3, 0xB0D(R0)
        LDD  R4, 0xA97(R0)
        NOP
        LDD  R2, 0x9(R6)
        MOV  R3, R4
        STD  R3, 0xB0E(R0)
        LDD  R4, 0xA8B(R0)
        ADD  R3, R1, R2
        ADD  R2, R3, R5
        ADD  R5, R4, R1
        STD  R5, 0xB0F(R0)
        LDM  R5, 0x0
        LDM  R3, 0x63C7
        IADD R4, R5, 0x3B98
        NOP
        LDM  R7, 0xC70A
        MOV  R5, R3
        LDM  R2, 0x0
        JZ   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB10(R0)
        ADD  R7, R4, R3
        NOP
        MOV  R3, R4
        MOV  R2, R7
        STD  R2, 0xB11(R0)
        IADD R2, R1, 0xC677
        MOV  R4, R5
        LDD  R1, 0x19(R6)
        MOV  R7, R3
        IADD R4, R2, 0x255
        STD  R4, 0xB12(R0)
        LDM  R4, 0x1
        LDM  R7, 0x8351
        AND  R4, R4, R7
        LDM  R7, 0xF2C9
        LDM  R4, 0x69CF
        LDM  R3, 0xCA5
        INT  0
        JZ   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB13(R0)
        IN   R4
        AND  R7, R4, R2
        STD  R7, 0xB14(R0)
        INC  R3
        INT  1
        ADD  R1, R3, R7
        STD  R1, 0xB15(R0)
        MOV  R7, R6
        STD  R4, 0xB(R7)
        LDM  R5, 0x4CC7
        LDM  R4, 0x46B7
        IADD R7, R4, 0x6001
        AND  R1, R5, R2
        STD  R1, 0xB16(R0)
        LDD  R0, 0xA99(R0)
        ADD  R3, R0, R2
        LDM  R0, 0
        LDD  R4, 0x1(R6)
        ADD  R1, R5, R1
        ADD  R1, R4, R3
        STD  R1, 0xB17(R0)
        LDD  R0, 0xA9D(R0)
        ADD  R7, R0, R1
        LDM  R0, 0
        SUB  R3, R7, R2
        STD  R3, 0xB18(R0)
        SHL  R3, 0x17
        LDD  R7, 0xA(R6)
        CMP  R5, R3
        LDM  R2, 0x0
        JC   hz6
        LDM  R2, 0x1
hz6:
        STD  R2, 0xB19(R0)
        SWAP R7, R5
        ADD  R1, R4, R3
        AND  R3, R3, R5
        STD  R3, 0xB1A(R0)
        LDM  R5, 0x8C59
        ADD  R2, R2, R3
        LDD  R1, 0xF(R6)
        LDD  R7, 0x1C(R6)
        STD  R5, 0x5(R6)
        MOV  R2, R1
        LDM  R5, 0xB208
        ADD  R5, R4, R3
        NOP
        AND  R1, R5, R2
        STD  R1, 0xB1B(R0)
        SHR  R3, 0x17
        LDM  R5, 0x61B8
        LDD  R5, 0x1D(R6)
        OUT  R3
        IADD R7, R6, 0x3
        LDD  R4, 0x6(R7)
        STD  R4, 0xB1C(R0)
        LDD  R0, 0xA8D(R0)
        ADD  R5, R0, R1
        LDM  R0, 0
        LDD  R3, 0x10(R6)
        IADD R1, R3, 0x6B26
        NOT  R5
        STD  R5, 0xB1D(R0)
        IN   R1
        LDM  R5, 0x7980
        LDM  R7, 0x21AA
        IADD R7, R3, 0xB764
        LDD  R7, 0x2(R1)
        STD  R7, 0xB1E(R0)
        SUB  R5, R2, R2
        ADD  R3, R2, R7
        ADD  R3, R4, R7
        MOV  R4, R3
        SHR  R5, 0xF
        STD  R5, 0xB1F(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB20(R0)
        IADD R7, R3, 0x2FE8
        IADD R2, R3, 0x88DC
        LDD  R2, 0x16(R6)
        STD  R7, 0x14(R6)
        AND  R4, R7, R5
        MOV  R7, R5
        JN   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB21(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB22(R0)
        STD  R4, 0xB23(R0)
        LDM  R7, 0x1
        MOV  R2, R7
        NOT  R7
        MOV  R7, R2
        LDM  R2, 0xA899
        LDM  R2, 0xE8EA
        INT  0
        LDM  R3, 0x0
        JC   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB24(R0)
        SETC
        LDM  R1, 0xE62D
        JZ   hz9
        LDM  R7, 0x77
hz9:
        STD  R7, 0xB25(R0)
        SHL  R2, 0xA
        LDM  R2, 0x0
        JZ   hz10
        LDM  R2, 0x77
hz10:
        STD  R2, 0xB26(R0)
        IN   R7
        LDM  R2, 0x67F1
        LDM  R4, 0x22B2
        MOV  R4, R1
        SHL  R7, 0x13
        STD  R7, 0xB27(R0)
        SHL  R1, 0xB
        ADD  R2, R1, R5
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
0x00000917
0x6AB59F79
0x00000922
0x3EEE3306
0x00000902
0xCA09E4EA
0x00000907
0x377BFD48
0x00000904
0xEC1A519D
0x00000905
0x25952434
0x00000925
0xDD45E1FF
0x0000093F
0xE2A73F7E
0x0000092C
0xC26C78E4
0x0000093E
0x064D6599
0x0000091D
0x68B9E9E8
0x00000930
0xA63D8A1C
0x00000935
0x086FF94E
0x00000937
0x19E5268E
0x0000092C
0x2D1FF4E8
0x00000934
0x1953B62F
