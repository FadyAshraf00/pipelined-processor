; ==========================================================================
; Program 376: Hazard matrix 16
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=EF0  R2=1  R3=FFFFC0DC  R4=20E  R5=900  R6=900  R7=2F0C
;   SP=FFF  Flags(C N Z)=010  OUT(7): 1 EF0 1 FFFFC0DC 20E 900 2F0C
;   instructions executed: 326
; ==========================================================================
; Hazard matrix 16
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x718E
        LDM  R2, 0x6C25
        LDM  R3, 0xE60C
        LDM  R4, 0xC6C0
        LDM  R5, 0x43F7
        LDM  R7, 0x378B
        SWAP R7, R1
        AND  R3, R4, R1
        STD  R3, 0xB00(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB01(R0)
        STD  R4, 0xB02(R0)
        INC  R3
        NOP
        JN   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB03(R0)
        LDM  R1, 0x0
        LDM  R7, 0xCD58
        SHL  R1, 0x2
        LDM  R1, 0x0
        JC   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB04(R0)
        PUSH R1
        IADD R3, R5, 0x6215
        LDD  R3, 0x12(R6)
        POP  R2
        ADD  R1, R7, R1
        MOV  R4, R2
        STD  R4, 0xB05(R0)
        ADD  R7, R1, R5
        MOV  R4, R5
        MOV  R1, R7
        LDM  R1, 0xA660
        LDM  R3, 0x0
        JN   hz3
        LDM  R3, 0x77
hz3:
        STD  R3, 0xB06(R0)
        SWAP R2, R1
        LDD  R3, 0x1B(R6)
        LDD  R7, 0x11(R6)
        IADD R1, R7, 0xBBD
        PUSH R2
        POP  R7
        STD  R7, 0xB07(R0)
        PUSH R6
        POP  R3
        STD  R4, 0xC(R3)
        SHR  R1, 0x7
        LDD  R7, 0x18(R6)
        ADD  R2, R7, R7
        LDD  R4, 0xC(R6)
        CMP  R3, R1
        LDM  R5, 0x0
        JN   hz4
        LDM  R5, 0x1
hz4:
        STD  R5, 0xB08(R0)
        PUSH R2
        POP  R5
        MOV  R1, R3
        SHL  R5, 0x16
        STD  R5, 0xB09(R0)
        SUB  R4, R1, R5
        NOP
        ADD  R3, R3, R1
        LDD  R5, 0x1A(R6)
        AND  R7, R4, R5
        STD  R7, 0xB0A(R0)
        NOT  R2
        NOP
        AND  R5, R5, R2
        STD  R5, 0xB0B(R0)
        LDM  R3, 0x920
        IADD R5, R1, 0xEEF
        LDD  R2, 0x13(R6)
        LDD  R2, 0x9(R6)
        STD  R7, 0xC(R3)
        INC  R7
        ADD  R5, R1, R1
        SWAP R3, R7
        STD  R3, 0xB0C(R0)
        STD  R7, 0xB0D(R0)
        LDM  R2, 0x8000
        LDM  R4, 0x84EB
        CMP  R2, R4
        MOV  R7, R2
        NOP
        INT  0
        LDM  R1, 0x0
        JN   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB0E(R0)
        IADD R7, R6, 0x10
        STD  R2, 0xA(R7)
        PUSH R7
        IADD R2, R4, 0x9D7B
        POP  R1
        ADD  R4, R5, R2
        ADD  R5, R7, R7
        ADD  R7, R3, R2
        PUSH R1
        POP  R2
        STD  R2, 0xB0F(R0)
        LDD  R7, 0xA84(R0)
        NOP
        MOV  R5, R4
        LDM  R4, 0x7802
        STD  R4, 0xB(R7)
        INC  R4
        INT  1
        LDM  R7, 0x0
        JC   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB10(R0)
        LDM  R7, 0x9434
        IADD R3, R3, 0xA466
        ADD  R3, R5, R5
        LDM  R5, 0x54C2
        SUB  R5, R7, R2
        STD  R5, 0xB11(R0)
        IADD R3, R7, 0xF51B
        LDM  R7, 0x0
        JC   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB12(R0)
        SHR  R4, 0x2
        INT  0
        SWAP R1, R4
        STD  R1, 0xB13(R0)
        STD  R4, 0xB14(R0)
        AND  R2, R1, R5
        NOP
        IADD R1, R7, 0xDCD3
        MOV  R4, R3
        SWAP R1, R2
        STD  R1, 0xB15(R0)
        STD  R2, 0xB16(R0)
        IADD R4, R7, 0x780E
        PUSH R4
        POP  R1
        STD  R1, 0xB17(R0)
        LDM  R2, 0x0
        LDM  R7, 0xE8D8
        SHR  R2, 0xC
        INT  0
        LDM  R1, 0x0
        JC   hz8
        LDM  R1, 0x77
hz8:
        STD  R1, 0xB18(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB19(R0)
        STD  R4, 0xB1A(R0)
        IN   R5
        ADD  R7, R2, R7
        INC  R5
        STD  R5, 0xB1B(R0)
        IADD R4, R2, 0xCD00
        ADD  R2, R2, R7
        LDD  R2, 0x1B(R6)
        SUB  R2, R4, R2
        STD  R2, 0xB1C(R0)
        LDD  R0, 0xA97(R0)
        LDM  R2, 0x62B3
        NOP
        ADD  R4, R3, R0
        LDM  R0, 0
        AND  R3, R4, R3
        STD  R3, 0xB1D(R0)
        AND  R2, R7, R1
        SUB  R3, R2, R5
        STD  R3, 0xB1E(R0)
        MOV  R1, R6
        SWAP R2, R1
        LDD  R3, 0x1A(R6)
        LDD  R1, 0x1(R2)
        STD  R1, 0xB1F(R0)
        LDM  R4, 0x8000
        LDM  R5, 0xB473
        IADD R7, R4, 0x4AC0
        LDM  R5, 0x0
        JC   hz9
        LDM  R5, 0x77
hz9:
        STD  R5, 0xB20(R0)
        ADD  R3, R4, R7
        NOT  R3
        STD  R3, 0xB21(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB22(R0)
        SHR  R7, 0x10
        MOV  R3, R7
        STD  R3, 0xB23(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB24(R0)
        ADD  R1, R6, R0
        NOP
        LDD  R4, 0x1(R1)
        STD  R4, 0xB25(R0)
        LDM  R2, 0x0
        LDM  R4, 0x20E
        SETC
        LDM  R1, 0x2E0F
        NOP
        LDM  R7, 0x0
        JZ   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB26(R0)
        INC  R7
        LDM  R5, 0x3ED8
        MOV  R3, R5
        NOP
        INT  0
        LDM  R7, 0x0
        JC   hz11
        LDM  R7, 0x77
hz11:
        STD  R7, 0xB27(R0)
        ADD  R7, R3, R1
        ADD  R5, R2, R1
        NOP
        SUB  R3, R1, R7
        STD  R3, 0xB28(R0)
        PUSH R4
        POP  R1
        ADD  R7, R1, R5
        STD  R7, 0xB29(R0)
        SHR  R5, 0x7
        LDM  R3, 0x0
        JZ   hz12
        LDM  R3, 0x77
hz12:
        STD  R3, 0xB2A(R0)
        ADD  R3, R6, R0
        IADD R1, R5, 0xE94
        IADD R7, R2, 0x2F0C
        LDD  R2, 0x7(R3)
        STD  R2, 0xB2B(R0)
        INC  R2
        LDM  R5, 0x3F23
        OUT  R2
        NOT  R5
        SWAP R3, R5
        STD  R3, 0xB2C(R0)
        STD  R5, 0xB2D(R0)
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
0x00000932
0x59BE7C12
0x0000090C
0x7FBBE169
0x00000905
0x4CB1ABD7
0x00000911
0xC428F34C
0x0000091E
0xC36DE8ED
0x00000934
0x75D97D2E
0x0000092E
0xB5709FA0
0x00000910
0x3FB54BEF
0x00000933
0x3F3D36E4
0x00000926
0x78E9BE53
0x00000918
0x6676B21B
0x00000912
0xB5F003A5
0x00000933
0x6C140CFE
0x00000909
0x91B33CF5
0x0000092A
0x81C47608
0x0000093B
0xCBDC4EDD
