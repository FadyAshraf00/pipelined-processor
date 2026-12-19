; ==========================================================================
; Program 386: Hazard matrix 26
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFE9E  R2=FFFFE670  R3=154B  R4=0  R5=0  R6=900  R7=77
;   SP=FFF  Flags(C N Z)=000  OUT(6): FFFFFE9E FFFFE670 154B 0 0 77
;   instructions executed: 272
; ==========================================================================
; Hazard matrix 26
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x2BD7
        LDM  R2, 0xFF20
        LDM  R3, 0xFD61
        LDM  R4, 0x94CC
        LDM  R5, 0x2936
        LDM  R7, 0xE501
        MOV  R5, R6
        LDD  R4, 0x17(R6)
        ADD  R1, R7, R3
        LDD  R1, 0xA(R5)
        STD  R1, 0xB00(R0)
        PUSH R6
        POP  R5
        NOP
        MOV  R1, R7
        LDD  R1, 0xF(R5)
        STD  R1, 0xB01(R0)
        IN   R3
        ADD  R4, R7, R4
        LDD  R7, 0x4(R6)
        STD  R1, 0x9(R3)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB02(R0)
        MOV  R5, R3
        PUSH R5
        POP  R4
        STD  R4, 0xB03(R0)
        MOV  R5, R6
        STD  R7, 0xB(R5)
        ADD  R1, R6, R0
        STD  R7, 0xD(R1)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB04(R0)
        STD  R4, 0xB05(R0)
        LDM  R1, 0xE099
        IADD R7, R3, 0x428B
        NOP
        MOV  R4, R5
        CMP  R5, R1
        LDM  R5, 0x0
        JZ   hz1
        LDM  R5, 0x1
hz1:
        STD  R5, 0xB06(R0)
        CMP  R2, R3
        LDM  R4, 0x6F96
        LDM  R2, 0x0
        JC   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB07(R0)
        AND  R7, R5, R3
        IADD R4, R2, 0xC70A
        ADD  R5, R1, R7
        STD  R5, 0xB08(R0)
        SHR  R4, 0x5
        LDD  R3, 0x1B(R6)
        LDM  R7, 0x2099
        IADD R1, R2, 0x5DB9
        ADD  R1, R7, R4
        STD  R1, 0xB09(R0)
        LDM  R1, 0xEDB4
        NOP
        NOT  R1
        STD  R1, 0xB0A(R0)
        SWAP R7, R2
        IADD R2, R1, 0x755A
        ADD  R5, R4, R7
        STD  R5, 0xB0B(R0)
        CMP  R5, R3
        NOP
        NOP
        JN   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB0C(R0)
        LDM  R3, 0x9569
        ADD  R7, R5, R5
        LDD  R1, 0xC(R6)
        PUSH R3
        POP  R7
        STD  R7, 0xB0D(R0)
        AND  R2, R5, R4
        LDM  R7, 0xB547
        NOP
        STD  R2, 0x2D(R6)
        INC  R4
        LDM  R5, 0xBD34
        MOV  R5, R7
        NOP
        SUB  R5, R4, R1
        STD  R5, 0xB0E(R0)
        SUB  R2, R5, R7
        IADD R7, R4, 0xD1D8
        MOV  R1, R4
        IADD R3, R3, 0x2317
        MOV  R5, R2
        STD  R5, 0xB0F(R0)
        SETC
        JC   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB10(R0)
        PUSH R1
        MOV  R4, R5
        POP  R3
        ADD  R5, R5, R4
        MOV  R7, R4
        ADD  R1, R3, R5
        STD  R1, 0xB11(R0)
        IADD R5, R1, 0x2475
        NOP
        ADD  R4, R5, R7
        STD  R4, 0xB12(R0)
        IN   R2
        ADD  R4, R1, R3
        LDD  R3, 0x1A(R6)
        NOT  R2
        STD  R2, 0xB13(R0)
        PUSH R2
        LDM  R2, 0x7294
        POP  R4
        ADD  R1, R7, R7
        NOP
        ADD  R3, R2, R3
        IADD R2, R4, 0xB923
        STD  R2, 0xB14(R0)
        ADD  R1, R7, R2
        NOT  R1
        STD  R1, 0xB15(R0)
        SHR  R5, 0x3
        SWAP R7, R5
        STD  R7, 0xB16(R0)
        STD  R5, 0xB17(R0)
        LDD  R1, 0xA8B(R0)
        LDM  R2, 0x9BD0
        LDM  R5, 0xFB6D
        STD  R1, 0x2C(R6)
        MOV  R7, R6
        SWAP R7, R3
        LDM  R2, 0x4BE5
        IADD R7, R7, 0xD3DF
        LDD  R2, 0xA(R3)
        STD  R2, 0xB18(R0)
        ADD  R4, R5, R3
        LDD  R7, 0x18(R6)
        ADD  R5, R7, R2
        IADD R5, R3, 0x8558
        SWAP R3, R4
        STD  R3, 0xB19(R0)
        STD  R4, 0xB1A(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB1B(R0)
        STD  R4, 0xB1C(R0)
        SHL  R4, 0x9
        SWAP R7, R4
        STD  R7, 0xB1D(R0)
        STD  R4, 0xB1E(R0)
        SWAP R4, R5
        IADD R3, R1, 0x7DD4
        NOT  R4
        STD  R4, 0xB1F(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB20(R0)
        STD  R4, 0xB21(R0)
        SETC
        NOP
        NOP
        JC   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB22(R0)
        IADD R4, R5, 0x86C8
        JZ   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB23(R0)
        LDM  R7, 0x7FFF
        MOV  R4, R7
        CMP  R7, R4
        LDM  R3, 0xC06D
        NOP
        MOV  R1, R5
        LDM  R7, 0x0
        JZ   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB24(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB25(R0)
        STD  R4, 0xB26(R0)
        SHL  R5, 0x10
        SWAP R4, R5
        STD  R4, 0xB27(R0)
        STD  R5, 0xB28(R0)
        SHR  R7, 0xE
        LDM  R5, 0x1D9
        SUB  R2, R7, R3
        STD  R2, 0xB29(R0)
        ADD  R3, R6, R0
        LDM  R7, 0xAC68
        LDM  R2, 0x4B7B
        LDD  R7, 0xD(R3)
        STD  R7, 0xB2A(R0)
        SUB  R1, R1, R5
        NOP
        JZ   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB2B(R0)
        MOV  R3, R7
        LDM  R5, 0x154A
        NOP
        NOT  R3
        STD  R3, 0xB2C(R0)
        PUSH R1
        LDM  R2, 0xCBF9
        POP  R3
        LDM  R4, 0xFADC
        MOV  R1, R3
        STD  R1, 0xB2D(R0)
        MOV  R1, R6
        SWAP R1, R5
        NOP
        LDD  R4, 0xA(R5)
        STD  R4, 0xB2E(R0)
        SWAP R1, R3
        LDM  R2, 0x21A7
        IADD R2, R5, 0xDD70
        LDD  R5, 0x0(R6)
        INC  R3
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
0x0000090A
0xC792E83C
0x00000905
0xE4E8A9E7
0x0000092B
0xBC2D6800
0x00000940
0xC21C285B
0x0000091A
0x4B743CF9
0x0000092A
0x787CB6AC
0x00000901
0x38108E6C
0x00000929
0xC9BD5ACE
0x0000093A
0x1769866D
0x00000906
0x0C09929D
0x0000092D
0x6867E715
0x00000908
0x6078A398
0x00000901
0xFA6029AB
0x00000906
0xA00E38B3
0x00000939
0x710DDE18
0x00000929
0xAD721B57
