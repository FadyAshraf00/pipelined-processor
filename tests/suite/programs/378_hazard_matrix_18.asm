; ==========================================================================
; Program 378: Hazard matrix 18
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=77  R3=900  R4=FFFFFFFF  R5=78  R6=900  R7=1867
;   SP=FFF  Flags(C N Z)=000  OUT(8): 0 5C4B 1 77 900 FFFFFFFF 78 1867
;   instructions executed: 264
; ==========================================================================
; Hazard matrix 18
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xC71E
        LDM  R2, 0xC78C
        LDM  R3, 0xFC3
        LDM  R4, 0xE2CF
        LDM  R5, 0xE26C
        LDM  R7, 0x74EA
        NOT  R7
        IADD R3, R2, 0x5F11
        CMP  R7, R3
        LDM  R4, 0x0
        JZ   hz1
        LDM  R4, 0x1
hz1:
        STD  R4, 0xB00(R0)
        SUB  R3, R1, R7
        STD  R3, 0x2D(R6)
        SWAP R1, R4
        IADD R5, R1, 0x61C8
        LDM  R1, 0x4F02
        INC  R4
        STD  R4, 0xB01(R0)
        SUB  R1, R5, R5
        LDM  R1, 0x6320
        JZ   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB02(R0)
        LDM  R4, 0x1
        LDM  R4, 0xCC1F
        INC  R4
        MOV  R3, R7
        NOP
        LDM  R3, 0x6687
        JZ   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB03(R0)
        LDD  R4, 0xA84(R0)
        MOV  R5, R3
        LDD  R2, 0xF(R6)
        LDM  R5, 0xE402
        LDD  R5, 0x0(R4)
        STD  R5, 0xB04(R0)
        SWAP R2, R3
        NOP
        ADD  R7, R4, R1
        NOT  R2
        STD  R2, 0xB05(R0)
        LDM  R1, 0x0
        LDM  R3, 0xECB8
        SHR  R1, 0x12
        NOP
        NOP
        LDM  R3, 0xC34E
        INT  1
        LDM  R7, 0x0
        JZ   hz4
        LDM  R7, 0x77
hz4:
        STD  R7, 0xB06(R0)
        SWAP R4, R1
        IADD R7, R1, 0xE548
        ADD  R3, R2, R2
        LDD  R1, 0x7(R6)
        OUT  R4
        NOT  R3
        LDM  R2, 0x0
        JN   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB07(R0)
        PUSH R6
        POP  R1
        LDD  R7, 0xF(R1)
        STD  R7, 0xB08(R0)
        PUSH R7
        IADD R3, R7, 0x51F0
        POP  R5
        IADD R7, R7, 0x257E
        SWAP R5, R3
        STD  R3, 0xB09(R0)
        STD  R5, 0xB0A(R0)
        ADD  R1, R7, R2
        MOV  R3, R4
        JC   hz6
        LDM  R2, 0x77
hz6:
        STD  R2, 0xB0B(R0)
        LDM  R4, 0x0
        LDM  R2, 0x88FC
        IADD R7, R4, 0x350A
        MOV  R5, R4
        LDM  R7, 0x0
        JC   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB0C(R0)
        LDM  R5, 0x5C4B
        OUT  R5
        AND  R3, R5, R1
        MOV  R4, R1
        ADD  R2, R3, R7
        STD  R2, 0xB0D(R0)
        MOV  R1, R6
        LDD  R7, 0x1E(R6)
        ADD  R3, R2, R5
        LDD  R5, 0xF(R1)
        STD  R5, 0xB0E(R0)
        IN   R4
        LDD  R7, 0xC(R6)
        AND  R2, R4, R1
        STD  R2, 0xB0F(R0)
        LDD  R7, 0xA89(R0)
        NOP
        IADD R1, R5, 0xA5FF
        SWAP R7, R3
        STD  R3, 0xB10(R0)
        STD  R7, 0xB11(R0)
        MOV  R2, R4
        INC  R2
        STD  R2, 0xB12(R0)
        SUB  R5, R2, R7
        ADD  R7, R4, R5
        STD  R7, 0xB13(R0)
        LDM  R7, 0x0
        MOV  R5, R7
        NOT  R7
        MOV  R3, R5
        LDM  R4, 0x0
        JZ   hz8
        LDM  R4, 0x77
hz8:
        STD  R4, 0xB14(R0)
        LDM  R2, 0x1
        LDM  R5, 0x702B
        CMP  R2, R5
        MOV  R5, R2
        LDM  R7, 0xA4C0
        MOV  R7, R2
        LDM  R4, 0x0
        JC   hz9
        LDM  R4, 0x77
hz9:
        STD  R4, 0xB15(R0)
        PUSH R4
        LDM  R5, 0xBC09
        IADD R7, R5, 0xDA7E
        POP  R2
        NOP
        IADD R1, R2, 0xB761
        STD  R1, 0xB16(R0)
        ADD  R2, R6, R0
        ADD  R3, R4, R1
        LDD  R4, 0x9(R6)
        STD  R3, 0x0(R2)
        SWAP R3, R2
        MOV  R5, R3
        STD  R5, 0xB17(R0)
        INC  R5
        IADD R1, R3, 0x55DA
        SHL  R5, 0x3
        STD  R5, 0xB18(R0)
        ADD  R5, R6, R0
        LDD  R4, 0xB(R5)
        STD  R4, 0xB19(R0)
        SHL  R5, 0xB
        NOP
        IADD R3, R4, 0x22C2
        AND  R2, R7, R5
        STD  R2, 0xB1A(R0)
        AND  R3, R7, R4
        LDM  R5, 0xE574
        NOP
        AND  R5, R4, R3
        STD  R5, 0xB1B(R0)
        ADD  R4, R5, R7
        LDM  R3, 0x9761
        ADD  R3, R1, R2
        LDM  R3, 0xBC7F
        AND  R1, R1, R4
        STD  R1, 0xB1C(R0)
        ADD  R4, R6, R0
        ADD  R1, R2, R2
        ADD  R5, R3, R3
        LDD  R1, 0xB(R4)
        STD  R1, 0xB1D(R0)
        ADD  R3, R7, R1
        MOV  R4, R5
        JC   hz10
        LDM  R3, 0x77
hz10:
        STD  R3, 0xB1E(R0)
        LDM  R3, 0x1F69
        IADD R2, R1, 0x9AF5
        SUB  R1, R4, R3
        STD  R1, 0xB1F(R0)
        AND  R5, R4, R1
        LDD  R7, 0x12(R6)
        SHR  R5, 0x1
        STD  R5, 0xB20(R0)
        SWAP R2, R4
        LDD  R5, 0xA(R6)
        AND  R1, R2, R3
        STD  R1, 0xB21(R0)
        MOV  R4, R6
        SWAP R5, R4
        LDD  R2, 0x4(R5)
        STD  R2, 0xB22(R0)
        SHR  R5, 0x19
        LDD  R4, 0x11(R6)
        LDD  R2, 0x1D(R6)
        SWAP R5, R1
        STD  R1, 0xB23(R0)
        STD  R5, 0xB24(R0)
        LDD  R3, 0xA92(R0)
        LDD  R4, 0x1(R3)
        STD  R4, 0xB25(R0)
        CMP  R2, R4
        INT  1
        JZ   hz11
        LDM  R5, 0x77
hz11:
        STD  R5, 0xB26(R0)
        MOV  R2, R6
        SWAP R7, R2
        NOP
        LDD  R1, 0xD(R7)
        STD  R1, 0xB27(R0)
        INC  R1
        NOP
        LDD  R2, 0x7(R6)
        SUB  R7, R5, R1
        STD  R7, 0xB28(R0)
        IADD R5, R4, 0x3C54
        LDM  R2, 0x0
        JZ   hz12
        LDM  R2, 0x77
hz12:
        STD  R2, 0xB29(R0)
        NOT  R4
        LDM  R5, 0xD74B
        ADD  R5, R1, R2
        AND  R5, R4, R5
        STD  R5, 0xB2A(R0)
        MOV  R3, R6
        STD  R5, 0xA(R3)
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
0x00000928
0xF55A6A17
0x0000093C
0xD36D7A8F
0x00000926
0x5D9A0416
0x00000929
0xA0E95E9E
0x00000918
0xBB305699
0x00000927
0xC23A30AA
0x00000940
0x53ABFF40
0x00000931
0xDC74D4B6
0x0000091A
0xD35ED790
0x0000091C
0x4303ED99
0x00000940
0x66F8B46B
0x00000922
0x7F270E46
0x00000914
0x46FDB769
0x0000093D
0x75B558E3
0x0000093D
0xAF9B5B04
0x00000908
0x2599C9DA
