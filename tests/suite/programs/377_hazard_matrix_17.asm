; ==========================================================================
; Program 377: Hazard matrix 17
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=66C5  R2=0  R3=BF27A210  R4=0  R5=22166  R6=900  R7=9A0
;   SP=FFF  Flags(C N Z)=100  OUT(7): FFFFD7EB 66C5 0 BF27A210 0 22166 9A0
;   instructions executed: 278
; ==========================================================================
; Hazard matrix 17
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x46F3
        LDM  R2, 0xD4FD
        LDM  R3, 0xA67B
        LDM  R4, 0xB1AE
        LDM  R5, 0xFC81
        LDM  R7, 0x78E3
        ADD  R7, R2, R3
        LDD  R2, 0x13(R6)
        NOP
        SHL  R7, 0x2
        STD  R7, 0xB00(R0)
        AND  R2, R1, R5
        LDM  R5, 0x298C
        NOP
        MOV  R3, R4
        PUSH R2
        POP  R5
        STD  R5, 0xB01(R0)
        SUB  R1, R2, R2
        LDD  R7, 0xA(R6)
        MOV  R5, R7
        SHR  R1, 0x6
        STD  R1, 0xB02(R0)
        MOV  R2, R7
        LDD  R3, 0xC(R6)
        LDM  R7, 0x90
        MOV  R7, R2
        STD  R7, 0xB03(R0)
        LDD  R5, 0xA8A(R0)
        IADD R7, R1, 0x30C7
        LDD  R4, 0x1(R5)
        STD  R4, 0xB04(R0)
        INC  R7
        NOP
        LDM  R4, 0x69C4
        NOT  R7
        STD  R7, 0xB05(R0)
        LDD  R7, 0xA85(R0)
        ADD  R1, R2, R3
        NOP
        INC  R7
        STD  R7, 0xB06(R0)
        SUB  R2, R5, R4
        IADD R5, R5, 0x16F8
        NOT  R2
        STD  R2, 0xB07(R0)
        LDM  R4, 0xD6D6
        INC  R4
        STD  R4, 0xB08(R0)
        LDM  R3, 0xFFFF
        MOV  R3, R3
        SETC
        LDM  R4, 0xD3D6
        LDM  R5, 0xF85D
        NOP
        LDM  R3, 0x0
        JZ   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB09(R0)
        NOT  R3
        IADD R1, R5, 0xEEEF
        IADD R5, R3, 0xD8CD
        STD  R5, 0xB0A(R0)
        PUSH R2
        POP  R1
        AND  R2, R5, R1
        STD  R2, 0xB0B(R0)
        SHR  R7, 0x13
        ADD  R5, R4, R2
        STD  R7, 0x3D(R6)
        SHL  R3, 0x5
        JZ   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB0C(R0)
        SUB  R5, R1, R4
        NOP
        LDD  R1, 0x19(R6)
        ADD  R3, R1, R3
        SUB  R1, R7, R5
        STD  R1, 0xB0D(R0)
        LDM  R5, 0x0
        LDM  R4, 0x1DFD
        INC  R5
        NOP
        NOP
        INT  1
        JC   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB0E(R0)
        LDM  R1, 0xCA23
        CALL hz_add
        STD  R5, 0xB0F(R0)
        IADD R1, R3, 0xA112
        NOP
        NOT  R1
        STD  R1, 0xB10(R0)
        ADD  R2, R4, R5
        PUSH R2
        POP  R5
        STD  R5, 0xB11(R0)
        AND  R5, R7, R4
        LDD  R7, 0x1F(R6)
        ADD  R1, R2, R7
        MOV  R7, R3
        ADD  R7, R5, R1
        STD  R7, 0xB12(R0)
        AND  R4, R7, R5
        ADD  R1, R5, R5
        AND  R5, R1, R4
        STD  R5, 0xB13(R0)
        SUB  R7, R4, R2
        IADD R2, R1, 0x62FA
        OUT  R7
        PUSH R7
        LDM  R7, 0xC0E0
        POP  R2
        ADD  R7, R4, R7
        LDD  R5, 0x11(R6)
        LDM  R3, 0xC133
        ADD  R7, R7, R2
        STD  R7, 0xB14(R0)
        SWAP R1, R7
        NOP
        LDD  R1, 0x7(R6)
        ADD  R1, R2, R4
        STD  R7, 0x16(R6)
        SHR  R1, 0x1
        INT  0
        JN   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB15(R0)
        LDM  R4, 0xFFFF
        LDM  R5, 0x84DC
        SHR  R4, 0x18
        LDM  R5, 0x3679
        LDM  R1, 0x0
        JZ   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB16(R0)
        IADD R4, R1, 0x34D1
        MOV  R5, R4
        STD  R5, 0xB17(R0)
        LDM  R0, 0x673A
        NOP
        LDD  R4, 0xA(R6)
        ADD  R3, R0, R7
        LDM  R0, 0
        NOT  R3
        STD  R3, 0xB18(R0)
        IN   R7
        IADD R3, R3, 0xC778
        LDD  R2, 0x7(R7)
        STD  R2, 0xB19(R0)
        LDM  R7, 0xD4F7
        NOP
        SHR  R7, 0x1
        STD  R7, 0xB1A(R0)
        LDM  R1, 0x8000
        LDM  R1, 0xF8DC
        SETC
        LDM  R7, 0x0
        JZ   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB1B(R0)
        NOT  R1
        LDM  R3, 0x2E90
        ADD  R3, R5, R7
        SWAP R1, R4
        STD  R4, 0xB1C(R0)
        STD  R1, 0xB1D(R0)
        ADD  R5, R4, R4
        IADD R4, R3, 0xBFE0
        MOV  R3, R2
        SHR  R5, 0x5
        STD  R5, 0xB1E(R0)
        PUSH R4
        POP  R5
        LDD  R7, 0xF(R6)
        MOV  R3, R7
        SWAP R5, R2
        STD  R2, 0xB1F(R0)
        STD  R5, 0xB20(R0)
        NOT  R3
        MOV  R3, R5
        LDM  R1, 0x0
        JN   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB21(R0)
        SWAP R7, R1
        SHR  R7, 0x3
        STD  R7, 0xB22(R0)
        PUSH R7
        ADD  R7, R1, R4
        POP  R3
        ADD  R1, R4, R5
        ADD  R1, R1, R2
        IADD R7, R1, 0xA542
        MOV  R7, R3
        STD  R7, 0xB23(R0)
        LDM  R2, 0xFFFF
        LDM  R2, 0xBAE2
        SUB  R7, R2, R2
        MOV  R3, R5
        NOP
        LDM  R4, 0xDE5D
        LDM  R2, 0x0
        JN   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB24(R0)
        NOT  R3
        LDM  R2, 0x8E39
        IADD R4, R1, 0xCF5C
        LDM  R7, 0x9D2
        AND  R7, R1, R3
        STD  R7, 0xB25(R0)
        ADD  R7, R6, R0
        MOV  R3, R2
        MOV  R5, R3
        LDD  R2, 0x0(R7)
        STD  R2, 0xB26(R0)
        CMP  R3, R2
        MOV  R7, R5
        MOV  R7, R5
        JZ   hz9
        LDM  R3, 0x77
hz9:
        STD  R3, 0xB27(R0)
        SHL  R3, 0xA
        LDD  R5, 0x1F(R6)
        LDM  R1, 0x66C5
        LDD  R5, 0x14(R6)
        SUB  R2, R3, R4
        STD  R2, 0xB28(R0)
        LDD  R3, 0xA87(R0)
        LDM  R7, 0x67B
        LDD  R4, 0x18(R6)
        LDM  R7, 0x6D9A
        NOT  R3
        STD  R3, 0xB29(R0)
        IN   R7
        ADD  R5, R5, R2
        NOP
        LDD  R2, 0x2(R7)
        STD  R2, 0xB2A(R0)
        CMP  R2, R7
        JN   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB2B(R0)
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
0x00000926
0x6F232CF1
0x00000903
0x5190C8D6
0x00000921
0x641EBE51
0x00000923
0x40D85DEF
0x00000918
0xA872FA02
0x00000914
0xF3AEDF23
0x0000090A
0xB31CEDA1
0x00000902
0xCB114BE4
0x00000912
0x02D6A270
0x0000092A
0xCA42B4A2
0x0000093A
0x0BF60DE9
0x0000090D
0x0D9E050E
0x00000923
0x798E2325
0x0000091A
0x172C5A52
0x00000908
0x16CBC7BB
0x00000901
0x798A719C
