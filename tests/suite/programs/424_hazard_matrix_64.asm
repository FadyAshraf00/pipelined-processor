; ==========================================================================
; Program 424: Hazard matrix 64
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=91D  R3=90E6  R4=77  R5=87C9  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): FFFFE171 0 91D 90E6 77 87C9 0
;   instructions executed: 257
; ==========================================================================
; Hazard matrix 64
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x4160
        LDM  R2, 0x9760
        LDM  R3, 0xA546
        LDM  R4, 0x5AF8
        LDM  R5, 0x1415
        LDM  R7, 0x566E
        ADD  R4, R2, R7
        LDM  R5, 0x303C
        LDD  R1, 0x6(R6)
        ADD  R7, R4, R5
        STD  R7, 0xB00(R0)
        NOT  R3
        IADD R2, R1, 0x3F1E
        NOP
        LDD  R5, 0xC(R6)
        SWAP R4, R3
        STD  R4, 0xB01(R0)
        STD  R3, 0xB02(R0)
        INC  R1
        MOV  R5, R3
        MOV  R7, R5
        LDD  R2, 0x14(R6)
        MOV  R7, R1
        STD  R7, 0xB03(R0)
        LDD  R0, 0xA97(R0)
        ADD  R7, R0, R4
        LDM  R0, 0
        LDD  R1, 0x1D(R6)
        MOV  R4, R5
        LDM  R1, 0x3D3A
        SHL  R7, 0x2
        STD  R7, 0xB04(R0)
        LDM  R7, 0x7FFF
        LDM  R2, 0x6945
        AND  R7, R7, R2
        MOV  R4, R1
        MOV  R1, R7
        LDM  R4, 0x75C
        JZ   hz1
        LDM  R2, 0x77
hz1:
        STD  R2, 0xB05(R0)
        SHL  R4, 0x15
        LDM  R7, 0x145F
        MOV  R1, R2
        AND  R3, R5, R4
        STD  R3, 0xB06(R0)
        LDD  R2, 0xA8B(R0)
        MOV  R1, R4
        IADD R1, R4, 0x7349
        MOV  R5, R7
        NOT  R2
        STD  R2, 0xB07(R0)
        SWAP R4, R1
        LDM  R7, 0x4FCA
        LDM  R4, 0x877E
        SHR  R1, 0x5
        STD  R1, 0xB08(R0)
        LDM  R1, 0x7CE4
        CALL hz_add
        STD  R5, 0xB09(R0)
        LDM  R2, 0xCCA1
        NOP
        LDM  R3, 0xAFE9
        MOV  R4, R3
        SHL  R2, 0x12
        STD  R2, 0xB0A(R0)
        LDM  R4, 0x1
        LDM  R2, 0x7E61
        SHR  R4, 0xA
        LDM  R3, 0x0
        JN   hz2
        LDM  R3, 0x77
hz2:
        STD  R3, 0xB0B(R0)
        PUSH R4
        IADD R3, R1, 0x462B
        POP  R7
        LDD  R1, 0x11(R6)
        ADD  R2, R4, R5
        SUB  R2, R7, R4
        STD  R2, 0xB0C(R0)
        SWAP R2, R4
        LDM  R3, 0x71B
        NOP
        NOP
        STD  R2, 0x18(R6)
        INC  R5
        MOV  R3, R7
        CMP  R5, R7
        LDM  R4, 0x0
        JC   hz3
        LDM  R4, 0x1
hz3:
        STD  R4, 0xB0D(R0)
        SETC
        LDM  R7, 0x8DFD
        LDM  R1, 0x0
        JC   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB0E(R0)
        LDM  R4, 0x90B
        LDD  R5, 0x14(R6)
        IADD R3, R3, 0x9CE1
        STD  R5, 0x3(R4)
        NOT  R1
        LDD  R7, 0x15(R6)
        NOP
        SWAP R4, R1
        STD  R4, 0xB0F(R0)
        STD  R1, 0xB10(R0)
        AND  R1, R5, R2
        LDM  R7, 0xFEC8
        LDD  R5, 0x6(R6)
        INC  R1
        STD  R1, 0xB11(R0)
        IADD R1, R2, 0x3F90
        ADD  R5, R3, R1
        STD  R5, 0xB12(R0)
        PUSH R2
        LDM  R5, 0xA2BC
        POP  R4
        LDM  R1, 0x52BF
        LDM  R1, 0x2041
        LDD  R3, 0x1(R6)
        AND  R7, R5, R4
        STD  R7, 0xB13(R0)
        LDM  R1, 0xFFFF
        MOV  R1, R1
        NOT  R1
        LDM  R4, 0x0
        JN   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB14(R0)
        LDM  R1, 0x8000
        LDM  R1, 0xFA50
        SHR  R1, 0x8
        MOV  R3, R2
        MOV  R4, R2
        JZ   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB15(R0)
        MOV  R4, R5
        LDM  R5, 0x9CDA
        ADD  R2, R7, R7
        SUB  R1, R4, R5
        STD  R1, 0xB16(R0)
        IADD R7, R1, 0x446B
        ADD  R5, R1, R3
        SHL  R7, 0x1E
        STD  R7, 0xB17(R0)
        LDM  R5, 0x8000
        MOV  R7, R5
        NOT  R5
        LDM  R1, 0xBC2C
        JZ   hz7
        LDM  R5, 0x77
hz7:
        STD  R5, 0xB18(R0)
        MOV  R7, R6
        STD  R2, 0x4(R7)
        SHR  R4, 0x15
        LDM  R2, 0x1E8E
        LDD  R3, 0xC(R6)
        SHL  R4, 0x1D
        STD  R4, 0xB19(R0)
        NOT  R2
        NOP
        NOP
        OUT  R2
        NOT  R1
        IADD R4, R5, 0x52D7
        IADD R4, R7, 0xBB80
        SHR  R1, 0x18
        STD  R1, 0xB1A(R0)
        SHR  R1, 0xC
        ADD  R2, R4, R2
        MOV  R4, R3
        SHR  R1, 0xF
        STD  R1, 0xB1B(R0)
        PUSH R7
        LDD  R7, 0x12(R6)
        POP  R1
        IADD R4, R1, 0x6574
        STD  R4, 0xB1C(R0)
        NOT  R4
        SHL  R4, 0x1D
        STD  R4, 0xB1D(R0)
        MOV  R5, R6
        SWAP R1, R5
        IADD R3, R3, 0x5E79
        LDD  R3, 0x14(R6)
        LDD  R4, 0x1(R1)
        STD  R4, 0xB1E(R0)
        IADD R2, R6, 0x2B
        LDD  R5, 0x12(R6)
        LDD  R3, 0x0(R2)
        STD  R3, 0xB1F(R0)
        IADD R3, R6, 0xC
        STD  R5, 0x1(R3)
        MOV  R2, R6
        SWAP R2, R5
        STD  R4, 0xD(R5)
        LDM  R7, 0x0
        LDM  R4, 0x215
        AND  R7, R7, R4
        NOP
        NOP
        JC   hz8
        LDM  R5, 0x77
hz8:
        STD  R5, 0xB20(R0)
        NOT  R4
        MOV  R1, R4
        STD  R1, 0xB21(R0)
        LDM  R1, 0x926
        NOP
        NOP
        STD  R3, 0xC(R1)
        MOV  R7, R2
        NOP
        MOV  R5, R4
        LDD  R4, 0x12(R6)
        ADD  R1, R7, R1
        STD  R1, 0xB22(R0)
        ADD  R5, R5, R1
        MOV  R5, R4
        MOV  R1, R4
        NOP
        LDM  R3, 0x0
        JN   hz9
        LDM  R3, 0x77
hz9:
        STD  R3, 0xB23(R0)
        IADD R2, R6, 0x1D
        IADD R7, R3, 0xB4F6
        LDD  R7, 0xE(R2)
        STD  R7, 0xB24(R0)
        SHR  R1, 0xD
        MOV  R4, R2
        JC   hz10
        LDM  R1, 0x77
hz10:
        STD  R1, 0xB25(R0)
        LDM  R4, 0x8153
        LDM  R1, 0x1AF0
        MOV  R1, R7
        NOT  R4
        STD  R4, 0xB26(R0)
        ADD  R5, R4, R2
        LDM  R4, 0xD892
        LDD  R1, 0x17(R6)
        ADD  R4, R3, R1
        ADD  R3, R2, R5
        STD  R3, 0xB27(R0)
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
0xA994F4D9
0x0000091F
0x58DA3934
0x0000091F
0x5E215C72
0x00000912
0x29E92CA4
0x00000919
0x76BC4B9E
0x0000090F
0xEA6A9A32
0x0000093E
0x7BFED9C9
0x0000091F
0xEB668EFA
0x0000092C
0x550581D7
0x00000914
0xB7467107
0x00000918
0x7692DDC7
0x00000919
0xB67D804E
0x00000910
0xBA896600
0x00000924
0x6DAA0218
0x00000900
0xFD83EFEF
0x00000932
0xAF6D7B83
