; ==========================================================================
; Program 374: Hazard matrix 14
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=9A0  R2=77  R3=900  R4=FFFFE275  R5=FFFF8796  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(8): 3E63 860ACAE5 9A0 77 900 FFFFE275 FFFF8796 0
;   instructions executed: 266
; ==========================================================================
; Hazard matrix 14
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x6EE8
        LDM  R2, 0x3563
        LDM  R3, 0xA587
        LDM  R4, 0xF7ED
        LDM  R5, 0x4C24
        LDM  R7, 0x57DD
        ADD  R1, R3, R5
        ADD  R7, R5, R7
        CMP  R1, R3
        LDM  R1, 0x0
        JN   hz1
        LDM  R1, 0x1
hz1:
        STD  R1, 0xB00(R0)
        LDM  R4, 0x8000
        MOV  R5, R4
        INC  R4
        JC   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB01(R0)
        MOV  R4, R6
        ADD  R5, R2, R5
        LDM  R5, 0x3173
        LDM  R1, 0x11BF
        STD  R7, 0x0(R4)
        SHR  R3, 0x18
        STD  R3, 0x28(R6)
        SHR  R7, 0xB
        LDD  R1, 0xB(R6)
        LDM  R4, 0xA09
        AND  R5, R7, R2
        STD  R5, 0xB02(R0)
        LDD  R3, 0xA84(R0)
        ADD  R5, R5, R1
        MOV  R7, R2
        LDM  R1, 0xBB5D
        STD  R5, 0xF(R3)
        ADD  R4, R6, R0
        MOV  R1, R2
        ADD  R1, R3, R1
        LDD  R3, 0xA(R4)
        STD  R3, 0xB03(R0)
        ADD  R2, R4, R7
        IADD R3, R3, 0x404A
        IADD R3, R7, 0x92D0
        ADD  R3, R3, R7
        OUT  R2
        MOV  R1, R6
        STD  R7, 0x2(R1)
        LDM  R1, 0x83F6
        ADD  R7, R5, R4
        LDD  R7, 0xA(R6)
        CMP  R3, R1
        LDM  R4, 0x0
        JN   hz3
        LDM  R4, 0x1
hz3:
        STD  R4, 0xB04(R0)
        SWAP R3, R1
        IADD R5, R4, 0xFB4B
        INC  R1
        STD  R1, 0xB05(R0)
        LDD  R0, 0xA81(R0)
        IADD R4, R4, 0x851E
        IADD R4, R7, 0xB4C6
        ADD  R3, R0, R2
        LDM  R0, 0
        LDD  R1, 0x15(R6)
        ADD  R1, R7, R1
        NOT  R3
        STD  R3, 0xB06(R0)
        LDM  R1, 0x2E28
        SUB  R3, R4, R1
        STD  R3, 0xB07(R0)
        MOV  R7, R6
        SWAP R3, R7
        IADD R5, R1, 0xD38D
        LDD  R7, 0x8(R3)
        STD  R7, 0xB08(R0)
        SUB  R3, R1, R4
        LDD  R4, 0x1B(R6)
        INC  R3
        STD  R3, 0xB09(R0)
        IADD R4, R7, 0x93EE
        LDD  R3, 0x1E(R6)
        NOP
        SWAP R4, R3
        STD  R3, 0xB0A(R0)
        STD  R4, 0xB0B(R0)
        SWAP R3, R5
        SUB  R2, R5, R3
        STD  R2, 0xB0C(R0)
        IN   R5
        LDD  R3, 0x4(R5)
        STD  R3, 0xB0D(R0)
        INC  R5
        LDM  R1, 0x272
        LDM  R3, 0x4FCE
        NOP
        STD  R5, 0x12(R6)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0E(R0)
        MOV  R7, R6
        SWAP R1, R7
        IADD R4, R7, 0x2A14
        NOP
        LDD  R3, 0x9(R6)
        STD  R3, 0x3(R1)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0F(R0)
        NOT  R3
        JN   hz4
        LDM  R7, 0x77
hz4:
        STD  R7, 0xB10(R0)
        IN   R3
        SHL  R3, 0xB
        STD  R3, 0xB11(R0)
        LDM  R1, 0x9CE2
        IADD R5, R2, 0x6EE5
        STD  R1, 0x38(R6)
        SHL  R5, 0x7
        SUB  R4, R3, R5
        STD  R4, 0xB12(R0)
        IADD R2, R6, 0x17
        LDM  R7, 0x5316
        LDM  R5, 0x9EB8
        IADD R4, R7, 0x67F3
        LDD  R7, 0xA(R2)
        STD  R7, 0xB13(R0)
        LDD  R4, 0xA85(R0)
        IADD R1, R3, 0x5224
        LDM  R3, 0x8CDA
        LDD  R3, 0x10(R6)
        INC  R4
        STD  R4, 0xB14(R0)
        INC  R7
        INT  0
        AND  R3, R3, R7
        STD  R3, 0xB15(R0)
        IADD R2, R4, 0xA023
        IADD R7, R7, 0xB061
        SWAP R4, R2
        STD  R4, 0xB16(R0)
        STD  R2, 0xB17(R0)
        AND  R4, R5, R3
        MOV  R1, R3
        MOV  R5, R4
        STD  R5, 0xB18(R0)
        ADD  R7, R2, R3
        NOP
        MOV  R4, R3
        JZ   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB19(R0)
        SHL  R1, 0x3
        NOT  R1
        STD  R1, 0xB1A(R0)
        SWAP R7, R2
        OUT  R7
        SWAP R5, R3
        IADD R3, R2, 0xA4C1
        ADD  R4, R4, R3
        IADD R3, R2, 0xC566
        ADD  R4, R5, R7
        STD  R4, 0xB1B(R0)
        ADD  R4, R7, R4
        LDM  R4, 0x6FB8
        NOP
        LDM  R5, 0x70E3
        INT  1
        JN   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB1C(R0)
        LDM  R5, 0x8000
        MOV  R1, R5
        SUB  R2, R5, R1
        NOP
        MOV  R5, R2
        JN   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB1D(R0)
        CMP  R3, R2
        LDM  R4, 0xB7A8
        LDM  R4, 0x5ADF
        INT  0
        LDM  R5, 0x0
        JC   hz8
        LDM  R5, 0x77
hz8:
        STD  R5, 0xB1E(R0)
        LDM  R1, 0x9649
        CALL hz_add
        STD  R5, 0xB1F(R0)
        LDM  R1, 0xF0A5
        CALL hz_add
        STD  R5, 0xB20(R0)
        IADD R7, R2, 0x9342
        MOV  R1, R2
        SHL  R7, 0x11
        STD  R7, 0xB21(R0)
        ADD  R2, R5, R5
        MOV  R3, R7
        MOV  R1, R7
        SUB  R5, R2, R7
        STD  R5, 0xB22(R0)
        ADD  R3, R6, R0
        LDD  R1, 0x13(R6)
        MOV  R7, R1
        STD  R2, 0xB(R3)
        CMP  R2, R7
        LDM  R1, 0x8796
        MOV  R5, R1
        LDM  R2, 0x0
        JC   hz9
        LDM  R2, 0x77
hz9:
        STD  R2, 0xB23(R0)
        IN   R1
        ADD  R4, R4, R5
        STD  R4, 0x6(R1)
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
0x0000090E
0xFCEFAF2D
0x0000093F
0x720E1D6E
0x0000090A
0x860ACAE4
0x00000938
0xDBEFAFB9
0x00000919
0x3619BAE0
0x00000920
0xC797A40C
0x00000925
0x503F4E95
0x0000090D
0x9F9F2478
0x0000093D
0xF116F157
0x00000934
0x39EC3F2C
0x00000917
0xD5BE2BF8
0x00000913
0x0831594E
0x0000091A
0x5AB7182E
0x00000902
0xD4C09E3A
0x00000902
0x278A8B37
0x0000092C
0x7D78705F
