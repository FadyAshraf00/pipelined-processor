; ==========================================================================
; Program 396: Hazard matrix 36
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=FE014800  R3=9080537F  R4=90800000  R5=FE014800  R6=900  R7=537F
;   SP=FFF  Flags(C N Z)=010  OUT(8): C822ED13 37DD12EC 1 FE014800 9080537F 90800000 FE014800 537F
;   instructions executed: 270
; ==========================================================================
; Hazard matrix 36
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x9834
        LDM  R2, 0x16F7
        LDM  R3, 0x94D3
        LDM  R4, 0x8AAB
        LDM  R5, 0x2DB9
        LDM  R7, 0x3088
        SUB  R2, R3, R5
        MOV  R1, R4
        LDM  R5, 0x0
        JC   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB00(R0)
        LDD  R0, 0xA87(R0)
        ADD  R4, R0, R1
        LDM  R0, 0
        ADD  R1, R5, R2
        SWAP R4, R7
        STD  R7, 0xB01(R0)
        STD  R4, 0xB02(R0)
        AND  R4, R1, R7
        LDD  R7, 0x8(R6)
        NOP
        SWAP R3, R4
        STD  R3, 0xB03(R0)
        STD  R4, 0xB04(R0)
        LDM  R7, 0x92A
        LDM  R1, 0xB8BE
        ADD  R4, R5, R3
        MOV  R4, R3
        STD  R4, 0xB(R7)
        SHR  R2, 0xF
        LDM  R3, 0x9961
        LDM  R7, 0x9B50
        SUB  R5, R2, R4
        STD  R5, 0xB05(R0)
        SHR  R7, 0xB
        NOP
        MOV  R1, R2
        LDM  R4, 0x0
        JZ   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB06(R0)
        LDM  R2, 0xA70E
        MOV  R3, R4
        SWAP R2, R4
        STD  R4, 0xB07(R0)
        STD  R2, 0xB08(R0)
        LDD  R7, 0xA93(R0)
        ADD  R5, R3, R7
        STD  R5, 0xB09(R0)
        PUSH R4
        POP  R5
        NOP
        AND  R4, R1, R5
        STD  R4, 0xB0A(R0)
        LDM  R2, 0x1
        MOV  R2, R2
        SHR  R2, 0x6
        MOV  R3, R7
        LDM  R7, 0xCF93
        MOV  R1, R4
        JC   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB0B(R0)
        SUB  R7, R3, R2
        LDM  R2, 0xCF36
        INC  R7
        STD  R7, 0xB0C(R0)
        IADD R7, R6, 0x29
        ADD  R3, R5, R5
        MOV  R4, R5
        LDM  R5, 0x39FA
        LDD  R3, 0xD(R7)
        STD  R3, 0xB0D(R0)
        SHL  R4, 0x15
        NOP
        LDM  R4, 0x3DA4
        JC   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB0E(R0)
        IN   R5
        LDD  R7, 0x3(R6)
        ADD  R3, R4, R7
        LDD  R7, 0x16(R6)
        SWAP R4, R5
        STD  R4, 0xB0F(R0)
        STD  R5, 0xB10(R0)
        IN   R2
        NOP
        NOP
        SWAP R3, R2
        STD  R3, 0xB11(R0)
        STD  R2, 0xB12(R0)
        SWAP R5, R7
        INT  0
        AND  R5, R5, R7
        STD  R5, 0xB13(R0)
        SHR  R7, 0xF
        LDD  R2, 0x17(R6)
        ADD  R3, R2, R4
        ADD  R4, R4, R3
        SWAP R5, R7
        STD  R5, 0xB14(R0)
        STD  R7, 0xB15(R0)
        MOV  R5, R6
        LDD  R4, 0x3(R5)
        STD  R4, 0xB16(R0)
        AND  R2, R7, R5
        ADD  R3, R2, R5
        STD  R3, 0xB17(R0)
        LDD  R7, 0xA81(R0)
        IADD R4, R1, 0x7B46
        PUSH R7
        POP  R4
        STD  R4, 0xB18(R0)
        LDD  R4, 0xA8D(R0)
        IADD R3, R7, 0xE370
        IADD R3, R3, 0x606B
        SUB  R5, R2, R4
        STD  R5, 0xB19(R0)
        INC  R5
        NOP
        ADD  R4, R5, R4
        STD  R4, 0xB1A(R0)
        LDM  R4, 0xFFFF
        LDM  R4, 0x298E
        CMP  R4, R4
        INT  1
        LDM  R7, 0x0
        JC   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB1B(R0)
        IADD R1, R4, 0xFAC1
        LDM  R2, 0x952B
        NOP
        MOV  R4, R3
        LDM  R1, 0x0
        JZ   hz6
        LDM  R1, 0x77
hz6:
        STD  R1, 0xB1C(R0)
        AND  R7, R1, R4
        NOT  R7
        STD  R7, 0xB1D(R0)
        MOV  R1, R4
        PUSH R1
        POP  R2
        STD  R2, 0xB1E(R0)
        SHR  R7, 0xF
        ADD  R2, R7, R5
        STD  R2, 0xB1F(R0)
        SWAP R2, R1
        NOT  R2
        STD  R2, 0xB20(R0)
        SWAP R1, R4
        LDM  R2, 0x3AFB
        LDD  R2, 0x19(R6)
        ADD  R5, R3, R7
        AND  R2, R7, R4
        STD  R2, 0xB21(R0)
        INC  R4
        ADD  R3, R7, R7
        NOP
        LDD  R1, 0x1E(R6)
        OUT  R4
        NOT  R4
        IADD R2, R7, 0xD1FE
        ADD  R1, R7, R2
        LDD  R2, 0xD(R6)
        OUT  R4
        LDM  R2, 0x1
        LDM  R2, 0x34FC
        SUB  R1, R2, R2
        LDM  R3, 0xA8B8
        MOV  R2, R3
        NOP
        LDM  R4, 0x0
        JC   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB22(R0)
        ADD  R3, R7, R7
        ADD  R2, R3, R1
        STD  R2, 0xB23(R0)
        MOV  R1, R6
        LDD  R2, 0x4(R1)
        STD  R2, 0xB24(R0)
        INC  R3
        LDM  R7, 0xD7E9
        ADD  R1, R5, R5
        LDD  R1, 0x1A(R6)
        SUB  R2, R3, R4
        STD  R2, 0xB25(R0)
        SHR  R5, 0x5
        ADD  R7, R7, R7
        SWAP R3, R5
        STD  R3, 0xB26(R0)
        STD  R5, 0xB27(R0)
        SWAP R4, R7
        LDD  R7, 0x6(R6)
        ADD  R1, R1, R7
        ADD  R1, R3, R1
        SHL  R4, 0x8
        STD  R4, 0xB28(R0)
        MOV  R5, R4
        LDM  R4, 0xE2D1
        IADD R2, R2, 0x20A8
        ADD  R3, R7, R1
        SUB  R3, R7, R5
        STD  R3, 0xB29(R0)
        LDM  R4, 0x919
        IADD R2, R5, 0x70F1
        STD  R3, 0x6(R4)
        LDM  R7, 0x921
        LDD  R3, 0x13(R6)
        LDD  R4, 0xD(R7)
        STD  R4, 0xB2A(R0)
        SUB  R4, R1, R7
        LDM  R2, 0x65A3
        CMP  R1, R4
        LDM  R1, 0x0
        JZ   hz8
        LDM  R1, 0x1
hz8:
        STD  R1, 0xB2B(R0)
        SWAP R7, R4
        LDD  R2, 0x8(R6)
        MOV  R2, R7
        SHL  R4, 0x16
        STD  R4, 0xB2C(R0)
        AND  R5, R4, R2
        AND  R2, R5, R3
        STD  R2, 0xB2D(R0)
        IADD R2, R5, 0x8052
        MOV  R7, R3
        SHL  R2, 0xA
        STD  R2, 0xB2E(R0)
        SHL  R4, 0x1
        IADD R7, R1, 0x537E
        MOV  R5, R2
        ADD  R3, R7, R4
        STD  R3, 0xB2F(R0)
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
0x0000092C
0x5DB23D4F
0x00000940
0x8B350214
0x00000910
0x01E29873
0x00000939
0x8480C21E
0x00000909
0x14923755
0x0000090F
0xE97AD1A8
0x0000092F
0x37DF12EE
0x0000090B
0x2FBF54D4
0x00000920
0x42BE904E
0x00000900
0xEC74A3AE
0x00000914
0xBEF7013F
0x0000092C
0x0D2DD5D5
0x0000090B
0x8E40280A
0x00000921
0xD145670A
0x0000090A
0x845EFAC8
0x00000905
0xAA8F4C9A
