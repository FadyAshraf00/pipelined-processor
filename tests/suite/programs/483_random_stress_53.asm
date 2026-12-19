; ==========================================================================
; Program 483: Random stress 53
; Family: random   variant: -
; IN.PORT = 6DFB9B78
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=BB2E37EE  R2=920E0ACF  R3=7F5BC240  R4=906  R5=FFFFF700  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(6): 26BE0000 BB2E37EE 920E0ACF 7F5BC240 906 FFFFF700
;   instructions executed: 309
; ==========================================================================
; Random stress 53
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBE37
        LDM  R2, 0xD65D
        LDM  R3, 0xD1B4
        LDM  R4, 0x7E92
        LDM  R5, 0xAD51
        INT  0
        PUSH R2
        NOP
        POP  R2
        INC  R2
        CALL rs1
        LDD  R4, 0x2B(R6)
        STD  R7, 0xC(R6)
        INT  1
        JZ   rn1
        STD  R1, 0x36(R6)
        SHL  R1, 0x10
rn1:
        LDM  R7, 0x5
rn2:
        NOT  R1
        NOT  R5
        PUSH R3
        CMP  R2, R7
        ADD  R2, R4, R1
        INC  R2
        POP  R3
        ADD  R2, R3, R4
        JC   rn4
        OUT  R3
        STD  R4, 0x24(R6)
        SWAP R5, R5
rn4:
        PUSH R7
        INC  R1
        IN   R3
        SETC
        POP  R2
        LDD  R2, 0x23(R6)
        MOV  R5, R0
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        PUSH R7
        STD  R5, 0x3D(R6)
        LDM  R4, 0xB7C1
        POP  R4
        NOP
        ADD  R2, R7, R5
        CMP  R1, R5
        AND  R4, R3, R5
        IADD R2, R6, 0x4
        LDD  R3, 0xD(R2)
        IN   R2
        MOV  R2, R2
        IN   R5
        NOP
        NOP
        INC  R5
        JN   rn5
        SWAP R2, R5
        OUT  R1
        ADD  R2, R2, R6
        INC  R1
rn5:
        JC   rn6
        SETC
        LDD  R3, 0x11(R6)
        LDM  R5, 0x1843
rn6:
        LDD  R1, 0x3A(R6)
        LDM  R5, 0x2A4B
        NOP
        PUSH R7
        NOT  R3
        POP  R1
        JN   rn7
        SHR  R2, 0x8
        SUB  R5, R3, R5
rn7:
        IADD R5, R6, 0x1F
        LDM  R3, 0x7
        LDD  R5, 0xC(R5)
        NOT  R4
        CALL rs1
        INT  0
        CALL rs1
        NOP
        PUSH R1
        INC  R2
        POP  R4
        JC   rn8
        INC  R4
        IADD R3, R1, 0xD385
rn8:
        LDM  R1, 0xC432
        IADD R4, R6, 0x2D
        LDM  R5, 0x19
        STD  R5, 0x3(R4)
        AND  R1, R7, R6
        SUB  R1, R7, R6
        SUB  R4, R0, R6
        LDM  R4, 0x2715
        PUSH R2
        POP  R1
        LDD  R1, 0x37(R6)
        JZ   rn9
        ADD  R5, R5, R2
        NOP
rn9:
        ADD  R5, R6, R7
        INC  R1
        STD  R3, 0x5(R6)
        ADD  R1, R1, R3
        SUB  R3, R7, R5
        IADD R2, R6, 0x18
        LDD  R5, 0x6(R2)
        SWAP R3, R5
        SETC
        IADD R4, R6, 0x6
        LDD  R2, 0xE(R4)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        AND  R1, R4, R5
        PUSH R2
        NOT  R1
        IADD R5, R1, 0x2483
        POP  R2
        PUSH R5
        ADD  R1, R1, R3
        CMP  R4, R4
        POP  R1
        LDM  R4, 0x1641
        INT  0
        SUB  R1, R3, R1
        IADD R3, R6, 0x28
        LDM  R4, 0xFFC4
        LDM  R5, 0xFFEC
        LDD  R3, 0xA(R3)
        SUB  R2, R6, R2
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
.ORG 900
0xE03F2D60
0x0D526F6A
0xACEAE051
0xD37184B6
0x7215482F
0xC96B74F2
0x3F7335F4
0x51C0B62E
0x8188EC82
0x0AB8A8DF
0x07E789EF
0x192963F9
0xDFB7771A
0x1E5D6CC7
0xA0ECDFB7
0xF8C45A5A
0x496D5E5D
0x8CC69172
0x6C9E19D5
0x647732DA
0x920E0ACF
0x1891F638
0x160F3D2D
0x91AC99AB
0xBED9EF9A
0xDD4527CC
0x89499318
0xDFAF0199
0xA7B4DC8D
0x1DAC73E5
0x7F5BC240
0x1BDB522B
0xA45EB669
0x928A8B58
0x92C6D1D5
0x005B3762
0x44E14828
0xB066122B
0xEABBC8F1
0x73B51F9A
0x10D3ED51
0x6116870F
0x6857E86C
0xD5AE906E
0xF82C9636
0x35385B16
0xC3B2815B
0x39E1E2F5
0x27C12D5F
0x5171D217
0xA7B23F43
0x515558CB
0xCF7B516A
0x5387F647
0xA23C9F36
0x137C49E3
0x47835A47
0x91378414
0x5C0FD213
0x11C8F5E2
0xCA673405
0xDEF20BB8
0xCCD469F4
0xE4EFB1E9
