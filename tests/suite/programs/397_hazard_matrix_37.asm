; ==========================================================================
; Program 397: Hazard matrix 37
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4822  R2=6E22  R3=51C2  R4=6E23  R5=FFFFA591  R6=900  R7=9A0
;   SP=FFF  Flags(C N Z)=000  OUT(6): 4822 6E22 51C2 6E23 FFFFA591 9A0
;   instructions executed: 275
; ==========================================================================
; Hazard matrix 37
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xE78
        LDM  R2, 0x316C
        LDM  R3, 0xBD63
        LDM  R4, 0xA173
        LDM  R5, 0xD98A
        LDM  R7, 0xD9B6
        SWAP R5, R1
        LDM  R7, 0xF645
        IADD R4, R7, 0x534B
        MOV  R3, R1
        STD  R3, 0xB00(R0)
        ADD  R3, R5, R3
        MOV  R7, R2
        JZ   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB01(R0)
        SHL  R7, 0x1
        LDM  R4, 0xD60E
        MOV  R3, R4
        LDM  R1, 0x0
        JZ   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB02(R0)
        LDM  R2, 0x1
        MOV  R5, R2
        SUB  R3, R2, R5
        NOP
        LDM  R5, 0x0
        JZ   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB03(R0)
        ADD  R7, R4, R2
        LDM  R4, 0xCF45
        NOP
        IADD R4, R4, 0xA919
        ADD  R1, R3, R7
        STD  R1, 0xB04(R0)
        LDM  R1, 0x13E8
        CALL hz_add
        STD  R5, 0xB05(R0)
        IN   R3
        IADD R2, R7, 0x74C0
        NOT  R3
        STD  R3, 0xB06(R0)
        SWAP R1, R3
        IADD R4, R3, 0x7679
        MOV  R3, R7
        SWAP R4, R1
        STD  R4, 0xB07(R0)
        STD  R1, 0xB08(R0)
        ADD  R2, R1, R4
        SUB  R7, R2, R3
        STD  R7, 0xB09(R0)
        INC  R4
        SUB  R1, R4, R5
        STD  R1, 0xB0A(R0)
        IADD R2, R4, 0xFD25
        MOV  R7, R1
        NOP
        ADD  R3, R1, R3
        SUB  R1, R1, R2
        STD  R1, 0xB0B(R0)
        AND  R4, R3, R3
        NOP
        NOP
        LDM  R1, 0x0
        JC   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB0C(R0)
        SETC
        MOV  R7, R3
        LDM  R4, 0x9C68
        JN   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB0D(R0)
        LDD  R5, 0xA94(R0)
        LDM  R4, 0xC011
        LDD  R1, 0xC(R5)
        STD  R1, 0xB0E(R0)
        SHL  R3, 0xE
        LDM  R2, 0xF627
        MOV  R7, R4
        IADD R5, R3, 0x8D47
        STD  R5, 0xB0F(R0)
        INC  R7
        LDM  R1, 0xF420
        NOP
        LDM  R3, 0x0
        JN   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB10(R0)
        SHR  R4, 0x10
        STD  R4, 0x31(R6)
        LDM  R1, 0x452F
        CALL hz_add
        STD  R5, 0xB11(R0)
        ADD  R1, R5, R5
        ADD  R2, R5, R7
        NOP
        LDD  R3, 0xB(R6)
        SUB  R3, R7, R1
        STD  R3, 0xB12(R0)
        PUSH R3
        POP  R1
        ADD  R3, R2, R4
        LDD  R4, 0x2(R6)
        PUSH R1
        POP  R7
        STD  R7, 0xB13(R0)
        LDM  R4, 0xFFFF
        LDM  R4, 0xBBB8
        SHL  R4, 0x16
        JZ   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB14(R0)
        AND  R7, R7, R3
        MOV  R2, R1
        JZ   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB15(R0)
        LDM  R1, 0x8000
        LDM  R4, 0x1201
        SHL  R1, 0x5
        JZ   hz9
        LDM  R5, 0x77
hz9:
        STD  R5, 0xB16(R0)
        ADD  R3, R1, R4
        LDM  R4, 0xA975
        NOP
        CMP  R4, R3
        LDM  R7, 0x0
        JC   hz10
        LDM  R7, 0x1
hz10:
        STD  R7, 0xB17(R0)
        IN   R2
        NOP
        IADD R5, R7, 0xA9BF
        LDD  R3, 0x5(R2)
        STD  R3, 0xB18(R0)
        LDM  R3, 0xFFFF
        MOV  R1, R3
        ADD  R1, R3, R1
        MOV  R1, R3
        LDM  R1, 0x858A
        MOV  R4, R3
        INT  1
        JZ   hz11
        LDM  R7, 0x77
hz11:
        STD  R7, 0xB19(R0)
        NOT  R3
        SHL  R3, 0x15
        STD  R3, 0xB1A(R0)
        LDM  R4, 0x8000
        LDM  R7, 0x1E63
        NOT  R4
        LDM  R4, 0x5541
        LDM  R1, 0x76E1
        JC   hz12
        LDM  R7, 0x77
hz12:
        STD  R7, 0xB1B(R0)
        NOT  R2
        LDM  R3, 0x83E3
        LDM  R4, 0x3458
        ADD  R5, R5, R1
        IADD R3, R2, 0xA492
        STD  R3, 0xB1C(R0)
        SHL  R3, 0xC
        NOP
        NOP
        NOP
        CMP  R4, R3
        LDM  R1, 0x0
        JN   hz13
        LDM  R1, 0x1
hz13:
        STD  R1, 0xB1D(R0)
        IADD R4, R3, 0x6585
        LDM  R3, 0x2C29
        LDM  R1, 0x2CF5
        AND  R5, R4, R2
        STD  R5, 0xB1E(R0)
        ADD  R4, R6, R0
        MOV  R5, R3
        NOP
        LDD  R2, 0x2(R4)
        STD  R2, 0xB1F(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB20(R0)
        STD  R4, 0xB21(R0)
        LDM  R1, 0xFDCE
        CALL hz_add
        STD  R5, 0xB22(R0)
        IADD R2, R5, 0xCE1C
        SWAP R4, R2
        STD  R4, 0xB23(R0)
        STD  R2, 0xB24(R0)
        AND  R5, R4, R1
        LDM  R3, 0x5093
        NOP
        LDD  R7, 0xC(R6)
        ADD  R1, R7, R5
        STD  R1, 0xB25(R0)
        SHR  R2, 0x1C
        ADD  R7, R5, R5
        ADD  R4, R7, R1
        SUB  R4, R2, R3
        STD  R4, 0xB26(R0)
        LDD  R1, 0xA90(R0)
        LDM  R3, 0xC977
        STD  R2, 0x7(R1)
        LDM  R4, 0x92F
        LDM  R1, 0x8D5F
        STD  R3, 0x3(R4)
        LDM  R1, 0xFFFF
        LDM  R4, 0xF6AD
        ADD  R1, R1, R4
        LDM  R4, 0x6E23
        MOV  R5, R4
        JN   hz14
        LDM  R3, 0x77
hz14:
        STD  R3, 0xB27(R0)
        SHL  R5, 0x15
        LDM  R5, 0xA591
        LDM  R1, 0x7B8B
        NOP
        JZ   hz15
        LDM  R7, 0x77
hz15:
        STD  R7, 0xB28(R0)
        SHR  R2, 0x8
        NOP
        LDM  R7, 0x0
        JZ   hz16
        LDM  R7, 0x77
hz16:
        STD  R7, 0xB29(R0)
        NOT  R7
        ADD  R2, R2, R4
        LDD  R1, 0x12(R6)
        ADD  R1, R7, R2
        STD  R1, 0xB2A(R0)
        SWAP R2, R1
        AND  R1, R2, R3
        STD  R1, 0xB2B(R0)
        IN   R7
        ADD  R3, R7, R1
        STD  R3, 0xB2C(R0)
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
0x00000910
0x9B39D4CD
0x00000901
0x30F446F7
0x00000913
0xC57BFEAB
0x0000091C
0xC625F4D9
0x0000093F
0x1B666A85
0x00000911
0xDD65F43D
0x00000918
0x5E186DC4
0x00000931
0x00C4AA89
0x00000903
0xDB13B52F
0x00000913
0x24EDBED4
0x0000093A
0x07ED7FDA
0x0000093A
0x6E275E79
0x00000901
0x903C60EC
0x00000901
0x12FFA852
0x00000919
0xD16BADBD
0x0000093B
0x8B21547D
