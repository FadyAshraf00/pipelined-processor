; ==========================================================================
; Program 429: Hazard matrix 69
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=32B2  R2=FFFFFFFF  R3=FFFFF8B8  R4=FFFF9E96  R5=FFFFF8B8  R6=900  R7=1057
;   SP=FFF  Flags(C N Z)=010  OUT(6): 32B2 FFFFFFFF FFFFF8B8 FFFF9E96 FFFFF8B8 1057
;   instructions executed: 273
; ==========================================================================
; Hazard matrix 69
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x548D
        LDM  R2, 0x4987
        LDM  R3, 0x223
        LDM  R4, 0xA04C
        LDM  R5, 0x5FE2
        LDM  R7, 0x3CF7
        NOT  R7
        ADD  R1, R2, R3
        LDM  R4, 0x8206
        SHR  R7, 0x5
        STD  R7, 0xB00(R0)
        LDM  R4, 0x8000
        MOV  R4, R4
        NOT  R4
        MOV  R1, R2
        JC   hz1
        LDM  R4, 0x77
hz1:
        STD  R4, 0xB01(R0)
        PUSH R4
        MOV  R1, R4
        LDD  R5, 0x4(R6)
        POP  R2
        ADD  R5, R1, R4
        SUB  R4, R2, R4
        STD  R4, 0xB02(R0)
        LDM  R5, 0x8000
        LDM  R1, 0x4E3B
        SHR  R5, 0x17
        JZ   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB03(R0)
        LDD  R4, 0xA83(R0)
        LDM  R1, 0xEDCB
        IADD R7, R7, 0xB535
        ADD  R5, R3, R7
        ADD  R7, R4, R3
        STD  R7, 0xB04(R0)
        SHR  R4, 0xD
        LDM  R1, 0x8523
        MOV  R1, R3
        JN   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB05(R0)
        PUSH R6
        NOP
        LDD  R4, 0x18(R6)
        POP  R3
        MOV  R1, R4
        LDD  R5, 0x1A(R6)
        MOV  R2, R4
        LDD  R2, 0xF(R3)
        STD  R2, 0xB06(R0)
        LDD  R2, 0xA85(R0)
        NOP
        ADD  R1, R1, R4
        IADD R5, R7, 0xA184
        SWAP R5, R2
        STD  R5, 0xB07(R0)
        STD  R2, 0xB08(R0)
        MOV  R4, R6
        SWAP R5, R4
        ADD  R2, R1, R2
        LDM  R7, 0x9C3F
        LDD  R2, 0xC(R5)
        STD  R2, 0xB09(R0)
        LDM  R1, 0xFFFF
        LDM  R4, 0xBE0B
        NOT  R1
        LDM  R1, 0x61D2
        JC   hz4
        LDM  R7, 0x77
hz4:
        STD  R7, 0xB0A(R0)
        MOV  R5, R6
        SWAP R7, R5
        STD  R3, 0x8(R7)
        AND  R1, R7, R3
        SHR  R1, 0x4
        STD  R1, 0xB0B(R0)
        LDM  R5, 0xD53F
        MOV  R4, R5
        STD  R4, 0xB0C(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0D(R0)
        LDD  R1, 0xA9C(R0)
        ADD  R5, R3, R4
        IADD R3, R3, 0x939D
        STD  R2, 0xE(R1)
        LDM  R1, 0xD392
        LDD  R7, 0xC(R6)
        LDM  R5, 0x1A5D
        LDD  R3, 0x8(R6)
        AND  R2, R1, R7
        STD  R2, 0xB0E(R0)
        PUSH R4
        NOP
        NOP
        POP  R5
        MOV  R2, R7
        IADD R7, R3, 0x2FEF
        LDD  R2, 0x0(R6)
        AND  R7, R5, R2
        STD  R7, 0xB0F(R0)
        LDD  R7, 0xA80(R0)
        MOV  R5, R1
        NOP
        LDD  R2, 0x5(R7)
        STD  R2, 0xB10(R0)
        SWAP R1, R3
        LDM  R4, 0xFA5B
        LDD  R2, 0x12(R6)
        ADD  R5, R5, R1
        PUSH R3
        POP  R7
        STD  R7, 0xB11(R0)
        IADD R7, R1, 0xE9F
        AND  R3, R5, R7
        STD  R3, 0xB12(R0)
        LDM  R5, 0x47E4
        SUB  R4, R3, R5
        STD  R4, 0xB13(R0)
        AND  R3, R7, R5
        LDD  R2, 0x6(R6)
        MOV  R5, R4
        IADD R4, R4, 0xAA1E
        SHL  R3, 0x10
        STD  R3, 0xB14(R0)
        MOV  R1, R6
        MOV  R4, R5
        IADD R5, R5, 0xC1BA
        LDM  R5, 0xB87B
        LDD  R4, 0x3(R1)
        STD  R4, 0xB15(R0)
        MOV  R1, R6
        NOP
        STD  R2, 0x5(R1)
        SHL  R5, 0x8
        MOV  R3, R7
        MOV  R2, R7
        STD  R5, 0x33(R6)
        LDM  R1, 0x5D2B
        LDM  R5, 0x43B0
        ADD  R3, R1, R7
        STD  R3, 0xB16(R0)
        LDM  R3, 0x926
        LDD  R5, 0x2(R6)
        STD  R7, 0xC(R3)
        IN   R5
        LDD  R4, 0x9(R6)
        SHR  R5, 0x11
        STD  R5, 0xB17(R0)
        LDM  R5, 0x0
        LDM  R7, 0xF375
        AND  R1, R5, R7
        JN   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB18(R0)
        LDD  R0, 0xA9B(R0)
        LDD  R1, 0x3(R6)
        ADD  R3, R0, R2
        LDM  R0, 0
        MOV  R4, R2
        MOV  R7, R1
        LDD  R1, 0x4(R6)
        MOV  R7, R3
        STD  R7, 0xB19(R0)
        LDM  R1, 0x8000
        LDM  R7, 0xA338
        SUB  R5, R1, R7
        INT  1
        JC   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB1A(R0)
        SHR  R4, 0xE
        MOV  R5, R4
        STD  R5, 0xB1B(R0)
        SUB  R7, R4, R2
        MOV  R5, R2
        AND  R1, R5, R7
        STD  R1, 0xB1C(R0)
        LDD  R5, 0xA91(R0)
        LDD  R1, 0x12(R6)
        MOV  R2, R1
        ADD  R4, R5, R3
        STD  R4, 0xB1D(R0)
        LDM  R1, 0xFDB8
        CALL hz_add
        STD  R5, 0xB1E(R0)
        LDM  R4, 0x931
        MOV  R5, R7
        LDD  R3, 0x2(R4)
        STD  R3, 0xB1F(R0)
        LDM  R1, 0x1
        LDM  R2, 0x6406
        IADD R1, R1, 0x1B4
        INT  0
        LDM  R1, 0x0
        JZ   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB20(R0)
        MOV  R3, R1
        ADD  R1, R4, R7
        INC  R3
        STD  R3, 0xB21(R0)
        MOV  R2, R6
        SWAP R2, R3
        IADD R1, R2, 0x536C
        LDM  R7, 0x7FE5
        STD  R5, 0xA(R3)
        SHR  R1, 0x12
        JZ   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB22(R0)
        LDM  R7, 0x9596
        IADD R2, R3, 0x864A
        ADD  R4, R3, R7
        STD  R4, 0xB23(R0)
        SWAP R1, R3
        ADD  R2, R7, R2
        SWAP R2, R1
        STD  R2, 0xB24(R0)
        STD  R1, 0xB25(R0)
        ADD  R7, R5, R3
        LDM  R2, 0xC8A8
        IADD R5, R5, 0x3F95
        ADD  R5, R5, R7
        STD  R5, 0xB26(R0)
        NOT  R3
        LDD  R2, 0xC(R6)
        IADD R1, R2, 0x32B2
        ADD  R2, R5, R7
        SWAP R2, R3
        STD  R2, 0xB27(R0)
        STD  R3, 0xB28(R0)
        SWAP R5, R3
        MOV  R7, R5
        NOP
        SWAP R7, R3
        STD  R7, 0xB29(R0)
        STD  R3, 0xB2A(R0)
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
0xC6BE2C09
0x0000093D
0x089097A8
0x0000093A
0xD5C6C1A0
0x00000929
0x277BC9B1
0x00000940
0x358F0704
0x00000932
0x6A444252
0x0000093D
0x41DA959C
0x0000091B
0x1D73635A
0x00000916
0x0501F48B
0x0000091E
0x83F3AC27
0x00000922
0xC8AF7D18
0x00000935
0x32724D1F
0x0000091A
0x855BA119
0x00000916
0x53AEBF1D
0x00000920
0x56467C2E
0x0000090A
0x208DD033
