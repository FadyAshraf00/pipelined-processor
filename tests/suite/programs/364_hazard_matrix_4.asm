; ==========================================================================
; Program 364: Hazard matrix 4
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=77  R2=B81780D4  R3=2E79  R4=B81780D4  R5=9A0  R6=900  R7=24D9
;   SP=FFF  Flags(C N Z)=000  OUT(6): 77 B81780D4 2E79 B81780D4 9A0 24D9
;   instructions executed: 290
; ==========================================================================
; Hazard matrix 4
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xC84F
        LDM  R2, 0x78B9
        LDM  R3, 0x8AE9
        LDM  R4, 0x3D54
        LDM  R5, 0x64E0
        LDM  R7, 0xF1E9
        SHR  R7, 0x1
        IADD R4, R1, 0xAE70
        IADD R2, R7, 0x2B41
        STD  R2, 0xB00(R0)
        LDM  R2, 0x930
        LDM  R1, 0xD4E5
        IADD R3, R4, 0x91BF
        LDM  R3, 0x5E35
        LDD  R1, 0x4(R2)
        STD  R1, 0xB01(R0)
        MOV  R7, R4
        MOV  R4, R1
        NOP
        ADD  R1, R4, R4
        SUB  R5, R3, R7
        STD  R5, 0xB02(R0)
        IADD R1, R6, 0x38
        LDD  R5, 0xA(R6)
        LDM  R7, 0xAF7A
        LDM  R3, 0x245F
        STD  R2, 0xF(R1)
        LDM  R2, 0x917
        IADD R5, R7, 0xF08B
        IADD R7, R4, 0xB8D8
        LDM  R7, 0x928
        STD  R7, 0x9(R2)
        ADD  R3, R4, R5
        AND  R5, R5, R3
        STD  R5, 0xB03(R0)
        SHR  R1, 0x1F
        MOV  R2, R4
        INT  1
        LDM  R5, 0x0
        JN   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB04(R0)
        IADD R5, R2, 0xDD0E
        MOV  R7, R1
        MOV  R2, R7
        SWAP R4, R5
        STD  R4, 0xB05(R0)
        STD  R5, 0xB06(R0)
        SHR  R3, 0x1D
        INT  1
        AND  R7, R3, R1
        STD  R7, 0xB07(R0)
        NOT  R4
        ADD  R3, R5, R1
        IADD R1, R1, 0x9D0E
        LDM  R5, 0x3306
        SWAP R4, R1
        STD  R1, 0xB08(R0)
        STD  R4, 0xB09(R0)
        LDM  R7, 0x0
        LDM  R7, 0x98ED
        SETC
        MOV  R1, R4
        NOP
        LDM  R5, 0x0
        JC   hz2
        LDM  R5, 0x77
hz2:
        STD  R5, 0xB0A(R0)
        IADD R5, R6, 0x1F
        LDD  R3, 0x3(R5)
        STD  R3, 0xB0B(R0)
        IADD R4, R6, 0x3B
        MOV  R3, R7
        ADD  R1, R2, R5
        STD  R3, 0xE(R4)
        MOV  R3, R6
        SWAP R4, R3
        IADD R1, R2, 0x3CE5
        LDD  R2, 0xB(R4)
        STD  R2, 0xB0C(R0)
        MOV  R1, R2
        NOP
        ADD  R7, R3, R4
        ADD  R4, R2, R1
        STD  R4, 0xB0D(R0)
        MOV  R5, R2
        ADD  R3, R3, R4
        LDM  R4, 0xC87E
        MOV  R3, R2
        IADD R4, R5, 0x497E
        STD  R4, 0xB0E(R0)
        SWAP R5, R1
        IADD R2, R2, 0x6799
        NOP
        MOV  R3, R4
        ADD  R5, R1, R7
        STD  R5, 0xB0F(R0)
        MOV  R1, R7
        ADD  R3, R4, R5
        MOV  R5, R3
        LDM  R4, 0xAF2C
        SUB  R7, R1, R3
        STD  R7, 0xB10(R0)
        PUSH R6
        LDD  R1, 0x7(R6)
        LDM  R4, 0xAE74
        POP  R3
        IADD R5, R1, 0x9D3C
        STD  R1, 0xF(R3)
        NOT  R3
        IADD R4, R3, 0xBF47
        STD  R4, 0xB11(R0)
        SHL  R5, 0x5
        JN   hz3
        LDM  R3, 0x77
hz3:
        STD  R3, 0xB12(R0)
        IN   R5
        NOP
        IADD R4, R4, 0x1021
        AND  R1, R5, R7
        STD  R1, 0xB13(R0)
        ADD  R5, R6, R0
        LDD  R3, 0xD(R5)
        STD  R3, 0xB14(R0)
        IN   R1
        LDD  R5, 0x11(R6)
        STD  R1, 0x13(R6)
        LDD  R0, 0xA93(R0)
        ADD  R2, R7, R3
        ADD  R4, R3, R0
        LDM  R0, 0
        NOP
        MOV  R5, R7
        INC  R4
        STD  R4, 0xB15(R0)
        LDM  R4, 0x0
        LDM  R5, 0xB7A1
        ADD  R2, R4, R5
        MOV  R2, R4
        NOP
        JN   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB16(R0)
        LDD  R0, 0xA9F(R0)
        ADD  R7, R1, R0
        LDM  R0, 0
        LDM  R3, 0xD0B7
        IADD R1, R4, 0x9D1F
        NOP
        MOV  R2, R7
        STD  R2, 0xB17(R0)
        LDM  R7, 0xA5A0
        LDM  R5, 0x391
        ADD  R4, R3, R4
        ADD  R1, R4, R4
        INC  R7
        STD  R7, 0xB18(R0)
        LDM  R7, 0x8000
        MOV  R3, R7
        AND  R5, R7, R3
        NOP
        LDM  R7, 0xB8B1
        MOV  R4, R3
        LDM  R5, 0x0
        JZ   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB19(R0)
        SWAP R3, R7
        IADD R2, R5, 0x9126
        MOV  R5, R3
        STD  R5, 0xB1A(R0)
        CMP  R2, R3
        JN   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB1B(R0)
        IADD R7, R6, 0x37
        NOP
        ADD  R3, R2, R1
        STD  R5, 0xD(R7)
        PUSH R1
        IADD R3, R3, 0xD686
        POP  R4
        MOV  R5, R3
        MOV  R3, R7
        SHR  R4, 0xC
        STD  R4, 0xB1C(R0)
        SWAP R5, R2
        LDD  R3, 0x2(R6)
        LDD  R3, 0x1B(R6)
        LDD  R5, 0x7(R6)
        SWAP R2, R5
        STD  R5, 0xB1D(R0)
        STD  R2, 0xB1E(R0)
        AND  R1, R1, R2
        NOP
        MOV  R4, R2
        LDM  R1, 0x70BE
        INT  0
        JN   hz7
        LDM  R5, 0x77
hz7:
        STD  R5, 0xB1F(R0)
        ADD  R7, R5, R3
        NOP
        SWAP R4, R7
        STD  R4, 0xB20(R0)
        STD  R7, 0xB21(R0)
        SHL  R2, 0x9
        MOV  R3, R5
        SUB  R5, R2, R1
        STD  R5, 0xB22(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB23(R0)
        IADD R1, R6, 0x36
        ADD  R5, R5, R2
        LDM  R7, 0x53BD
        STD  R4, 0xF(R1)
        SHL  R1, 0x2
        NOP
        PUSH R1
        POP  R2
        STD  R2, 0xB24(R0)
        MOV  R7, R6
        SWAP R7, R2
        ADD  R5, R3, R7
        MOV  R4, R7
        LDD  R5, 0x13(R6)
        STD  R3, 0xF(R2)
        LDD  R4, 0xA8F(R0)
        IADD R1, R1, 0xA0A0
        MOV  R2, R4
        STD  R2, 0xB25(R0)
        IN   R3
        ADD  R2, R4, R7
        MOV  R4, R2
        INC  R3
        STD  R3, 0xB26(R0)
        ADD  R3, R7, R3
        LDM  R1, 0x0
        JZ   hz8
        LDM  R1, 0x77
hz8:
        STD  R1, 0xB27(R0)
        INC  R7
        NOP
        NOP
        JZ   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB28(R0)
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
0x00000904
0xD64791B4
0x00000921
0x514559E8
0x00000919
0xC0B150B4
0x00000911
0xA0108711
0x0000090D
0x305E64EC
0x00000924
0x4030355B
0x0000091A
0xD8713064
0x00000928
0xB8175BFC
0x0000090A
0x10F07DD9
0x00000932
0x90BD2CDA
0x00000924
0x100FEE9C
0x0000091A
0x9D024D99
0x00000904
0x96C727C0
0x00000900
0x0946A767
0x0000093E
0x2D0FF7D1
0x0000091E
0x0C04D544
