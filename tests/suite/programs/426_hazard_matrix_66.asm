; ==========================================================================
; Program 426: Hazard matrix 66
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFCB81  R2=FFFE3003  R3=0  R4=FFFE4E28  R5=0  R6=900  R7=900
;   SP=FFF  Flags(C N Z)=000  OUT(7): EE FFFFCB81 FFFE3003 0 FFFE4E28 0 900
;   instructions executed: 297
; ==========================================================================
; Hazard matrix 66
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xE19A
        LDM  R2, 0x2060
        LDM  R3, 0xA184
        LDM  R4, 0x82AA
        LDM  R5, 0xFFE9
        LDM  R7, 0x91BC
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB00(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB01(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB02(R0)
        STD  R4, 0xB03(R0)
        SHR  R4, 0x14
        LDD  R5, 0x12(R6)
        MOV  R1, R7
        ADD  R3, R5, R7
        SWAP R4, R1
        STD  R1, 0xB04(R0)
        STD  R4, 0xB05(R0)
        LDD  R0, 0xA99(R0)
        ADD  R3, R2, R2
        ADD  R5, R1, R0
        LDM  R0, 0
        NOP
        ADD  R4, R2, R4
        SUB  R3, R2, R5
        STD  R3, 0xB06(R0)
        SHL  R3, 0xF
        LDM  R4, 0x3799
        LDM  R3, 0x0
        JZ   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB07(R0)
        AND  R7, R4, R5
        MOV  R4, R5
        SUB  R2, R7, R3
        STD  R2, 0xB08(R0)
        LDD  R3, 0xA85(R0)
        NOP
        LDM  R7, 0x5B3E
        SWAP R3, R1
        STD  R1, 0xB09(R0)
        STD  R3, 0xB0A(R0)
        NOT  R7
        MOV  R1, R3
        AND  R2, R2, R7
        STD  R2, 0xB0B(R0)
        SWAP R4, R3
        ADD  R5, R1, R2
        ADD  R4, R4, R1
        LDM  R5, 0xB04A
        SUB  R7, R5, R3
        STD  R7, 0xB0C(R0)
        LDM  R3, 0x79C
        ADD  R1, R5, R5
        LDD  R1, 0x1E(R6)
        LDD  R2, 0x1B(R6)
        NOT  R3
        STD  R3, 0xB0D(R0)
        INC  R7
        MOV  R4, R2
        ADD  R5, R2, R3
        STD  R7, 0x13(R6)
        LDM  R5, 0xA306
        IADD R7, R2, 0xDC1F
        SHR  R5, 0x14
        STD  R5, 0xB0E(R0)
        LDM  R4, 0x1
        MOV  R3, R4
        SHR  R4, 0x4
        MOV  R1, R2
        MOV  R1, R3
        LDM  R2, 0x7639
        LDM  R5, 0x0
        JN   hz2
        LDM  R5, 0x77
hz2:
        STD  R5, 0xB0F(R0)
        ADD  R2, R3, R5
        MOV  R7, R5
        SUB  R4, R2, R5
        STD  R4, 0xB10(R0)
        INC  R5
        IADD R3, R3, 0x8B8A
        LDM  R4, 0xE772
        ADD  R2, R1, R5
        STD  R2, 0xB11(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB12(R0)
        STD  R4, 0xB13(R0)
        LDM  R2, 0x7FFF
        LDM  R1, 0x6E34
        ADD  R7, R2, R1
        LDM  R7, 0xFD5A
        NOP
        LDM  R1, 0x90CB
        INT  1
        JC   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB14(R0)
        CMP  R3, R4
        LDM  R2, 0xBB39
        LDM  R5, 0x0
        JN   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB15(R0)
        LDM  R1, 0x1
        MOV  R1, R1
        INC  R1
        LDM  R2, 0xD18B
        JC   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB16(R0)
        LDM  R5, 0x1
        MOV  R1, R5
        NOT  R5
        INT  0
        JC   hz6
        LDM  R4, 0x77
hz6:
        STD  R4, 0xB17(R0)
        LDM  R1, 0xF1F8
        CALL hz_add
        STD  R5, 0xB18(R0)
        LDD  R0, 0xA9D(R0)
        LDM  R2, 0x5727
        ADD  R7, R5, R0
        LDM  R0, 0
        ADD  R3, R3, R2
        ADD  R3, R2, R1
        LDD  R2, 0xB(R6)
        SWAP R5, R7
        STD  R5, 0xB19(R0)
        STD  R7, 0xB1A(R0)
        INC  R5
        LDM  R1, 0xA1CF
        LDM  R2, 0x0
        JZ   hz7
        LDM  R2, 0x77
hz7:
        STD  R2, 0xB1B(R0)
        SHL  R3, 0x1F
        NOP
        LDM  R7, 0x6682
        LDD  R2, 0x6(R6)
        IADD R5, R3, 0xEC54
        STD  R5, 0xB1C(R0)
        LDM  R4, 0x2844
        SHR  R4, 0x5
        STD  R4, 0xB1D(R0)
        MOV  R4, R1
        MOV  R1, R7
        NOP
        AND  R5, R1, R4
        STD  R5, 0xB1E(R0)
        ADD  R5, R7, R4
        LDM  R4, 0x4407
        IADD R1, R2, 0x35C0
        MOV  R4, R2
        NOT  R5
        STD  R5, 0xB1F(R0)
        NOT  R7
        NOP
        LDM  R1, 0x3B52
        NOP
        JC   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB20(R0)
        LDD  R1, 0xA8F(R0)
        MOV  R7, R5
        MOV  R3, R1
        STD  R3, 0xB21(R0)
        NOT  R5
        AND  R1, R4, R5
        STD  R1, 0xB22(R0)
        SHR  R7, 0xE
        JN   hz9
        LDM  R4, 0x77
hz9:
        STD  R4, 0xB23(R0)
        ADD  R5, R6, R0
        LDM  R7, 0x5A3
        ADD  R3, R7, R4
        ADD  R7, R4, R3
        STD  R7, 0x6(R5)
        SWAP R5, R3
        AND  R5, R4, R3
        STD  R5, 0xB24(R0)
        ADD  R3, R2, R2
        NOP
        LDD  R2, 0x18(R6)
        MOV  R1, R2
        OUT  R3
        MOV  R5, R1
        LDM  R1, 0x7D07
        SUB  R4, R5, R1
        STD  R4, 0xB25(R0)
        LDM  R1, 0x39FB
        CALL hz_add
        STD  R5, 0xB26(R0)
        NOT  R7
        PUSH R7
        POP  R5
        STD  R5, 0xB27(R0)
        MOV  R3, R2
        IADD R4, R5, 0x67DE
        NOP
        SHR  R3, 0x3
        STD  R3, 0xB28(R0)
        SWAP R1, R5
        MOV  R1, R7
        IADD R7, R2, 0x96CA
        LDM  R4, 0xCA10
        ADD  R3, R1, R5
        STD  R3, 0xB29(R0)
        AND  R5, R7, R1
        MOV  R1, R5
        STD  R1, 0xB2A(R0)
        NOT  R5
        LDD  R4, 0x1A(R6)
        ADD  R4, R1, R7
        SUB  R3, R5, R2
        STD  R3, 0xB2B(R0)
        LDD  R2, 0xA87(R0)
        LDM  R7, 0x2DD6
        ADD  R4, R4, R4
        NOP
        SHL  R2, 0x1C
        STD  R2, 0xB2C(R0)
        LDM  R3, 0xCB81
        MOV  R7, R2
        IADD R2, R4, 0xE1DB
        SWAP R1, R3
        STD  R1, 0xB2D(R0)
        STD  R3, 0xB2E(R0)
        ADD  R7, R6, R0
        LDD  R3, 0x2(R6)
        LDD  R5, 0x4(R7)
        STD  R5, 0xB2F(R0)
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
0x0000092E
0x0AE36D89
0x00000923
0x67223BF6
0x00000929
0xC6520DB7
0x0000092F
0x4D532274
0x00000921
0x778C1B45
0x00000923
0xB516F00A
0x00000913
0x454F1342
0x00000918
0x6E631C30
0x00000937
0x9318095F
0x0000090F
0x09576EA5
0x00000932
0xDF001BD5
0x00000926
0x549B6338
0x00000913
0xBCEE48A0
0x00000903
0x4A0DBFF0
0x00000939
0x61CAD3B1
0x0000092D
0x54A45428
