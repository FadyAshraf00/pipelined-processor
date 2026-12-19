; ==========================================================================
; Program 412: Hazard matrix 52
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1F  R2=14A8  R3=0  R4=C605  R5=5BC2  R6=900  R7=9A0
;   SP=FFF  Flags(C N Z)=000  OUT(10): 0 BB0E3BE9 C605 52A078F1 1F 14A8 0 C605 5BC2 9A0
;   instructions executed: 252
; ==========================================================================
; Hazard matrix 52
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x9CD3
        LDM  R2, 0x11F5
        LDM  R3, 0xA571
        LDM  R4, 0xB537
        LDM  R5, 0x36B
        LDM  R7, 0xF59B
        SETC
        NOP
        LDM  R4, 0x69B6
        LDM  R5, 0x0
        JC   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB00(R0)
        LDM  R1, 0x7FFF
        MOV  R3, R1
        NOT  R1
        MOV  R7, R3
        NOP
        LDM  R2, 0x0
        JZ   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB01(R0)
        ADD  R1, R6, R0
        LDD  R7, 0x3(R1)
        STD  R7, 0xB02(R0)
        SUB  R4, R1, R7
        NOP
        SUB  R7, R4, R2
        STD  R7, 0xB03(R0)
        IN   R4
        LDD  R2, 0xB(R4)
        STD  R2, 0xB04(R0)
        INC  R4
        NOP
        ADD  R7, R3, R1
        STD  R4, 0x18(R6)
        LDM  R4, 0x906
        MOV  R1, R3
        LDD  R3, 0x8(R6)
        STD  R5, 0x5(R4)
        SWAP R2, R3
        MOV  R5, R7
        IADD R7, R3, 0xA2CF
        ADD  R5, R5, R5
        SWAP R7, R2
        STD  R7, 0xB05(R0)
        STD  R2, 0xB06(R0)
        SUB  R2, R5, R5
        LDD  R1, 0x15(R6)
        ADD  R4, R7, R7
        LDD  R7, 0xC(R6)
        SUB  R1, R3, R2
        STD  R1, 0xB07(R0)
        INC  R1
        INC  R1
        STD  R1, 0xB08(R0)
        SWAP R2, R4
        MOV  R2, R7
        IADD R5, R2, 0x9054
        OUT  R4
        LDM  R5, 0x0
        MOV  R3, R5
        SHL  R5, 0x15
        NOP
        NOP
        JZ   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB09(R0)
        NOT  R3
        JZ   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB0A(R0)
        IADD R2, R6, 0x26
        LDD  R3, 0x1(R2)
        STD  R3, 0xB0B(R0)
        IADD R3, R1, 0xB4A5
        NOP
        LDM  R4, 0x0
        JN   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB0C(R0)
        AND  R7, R5, R2
        MOV  R7, R5
        MOV  R7, R2
        JN   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB0D(R0)
        SUB  R3, R2, R4
        IADD R2, R2, 0xCFF5
        MOV  R4, R1
        SHR  R3, 0xE
        STD  R3, 0xB0E(R0)
        LDM  R4, 0x8000
        MOV  R4, R4
        CMP  R4, R4
        JN   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB0F(R0)
        SHR  R2, 0x1F
        STD  R2, 0x22(R6)
        IN   R2
        CMP  R3, R2
        LDM  R1, 0x0
        JN   hz8
        LDM  R1, 0x1
hz8:
        STD  R1, 0xB10(R0)
        LDM  R3, 0x93F
        LDD  R2, 0x0(R3)
        STD  R2, 0xB11(R0)
        SWAP R2, R7
        LDM  R5, 0xE143
        IADD R1, R4, 0xF5E4
        IADD R5, R4, 0x464D
        SUB  R3, R4, R7
        STD  R3, 0xB12(R0)
        SHR  R4, 0xD
        SWAP R4, R5
        STD  R5, 0xB13(R0)
        STD  R4, 0xB14(R0)
        LDD  R3, 0xA81(R0)
        LDM  R2, 0xAF53
        IADD R2, R3, 0x26D9
        STD  R2, 0xB15(R0)
        PUSH R3
        MOV  R1, R7
        MOV  R7, R5
        POP  R2
        NOP
        NOP
        LDM  R1, 0x1E2
        IADD R5, R2, 0x9CBB
        STD  R5, 0xB16(R0)
        MOV  R5, R6
        NOP
        STD  R4, 0xF(R5)
        PUSH R6
        IADD R1, R5, 0x8A8C
        POP  R2
        NOP
        STD  R7, 0x0(R2)
        INC  R3
        NOP
        SWAP R7, R3
        STD  R7, 0xB17(R0)
        STD  R3, 0xB18(R0)
        LDD  R0, 0xA8F(R0)
        ADD  R4, R3, R0
        LDM  R0, 0
        MOV  R5, R3
        LDD  R3, 0x19(R6)
        PUSH R4
        POP  R5
        STD  R5, 0xB19(R0)
        ADD  R2, R6, R0
        STD  R1, 0xA(R2)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB1A(R0)
        STD  R4, 0xB1B(R0)
        IADD R7, R4, 0x486E
        ADD  R1, R2, R1
        ADD  R5, R4, R2
        SUB  R3, R5, R7
        STD  R3, 0xB1C(R0)
        MOV  R7, R3
        SHL  R7, 0x1A
        STD  R7, 0xB1D(R0)
        IADD R5, R3, 0xC893
        NOP
        ADD  R2, R4, R4
        SUB  R4, R5, R3
        STD  R4, 0xB1E(R0)
        SWAP R7, R2
        LDD  R4, 0xA(R6)
        MOV  R7, R5
        SHL  R2, 0x1E
        STD  R2, 0xB1F(R0)
        SWAP R2, R5
        ADD  R2, R1, R2
        LDM  R3, 0x8300
        LDD  R2, 0x2(R6)
        SWAP R5, R3
        STD  R3, 0xB20(R0)
        STD  R5, 0xB21(R0)
        LDD  R1, 0xA95(R0)
        OUT  R1
        IN   R3
        ADD  R5, R5, R7
        MOV  R1, R7
        ADD  R1, R1, R2
        LDD  R2, 0xA(R3)
        STD  R2, 0xB22(R0)
        IADD R7, R4, 0xF4DF
        NOP
        JZ   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB23(R0)
        ADD  R7, R6, R0
        STD  R3, 0xC(R7)
        NOT  R5
        MOV  R1, R4
        IADD R3, R4, 0x3E9F
        ADD  R7, R3, R2
        PUSH R5
        POP  R1
        STD  R1, 0xB24(R0)
        ADD  R4, R3, R1
        LDD  R5, 0x17(R6)
        NOP
        OUT  R4
        LDD  R0, 0xA8F(R0)
        ADD  R2, R5, R7
        LDD  R7, 0xC(R6)
        ADD  R1, R7, R0
        LDM  R0, 0
        INT  1
        OUT  R1
        SHR  R1, 0x12
        IADD R3, R1, 0xBCF3
        STD  R3, 0xB25(R0)
        SHR  R2, 0x1B
        LDD  R3, 0xD(R6)
        IADD R5, R7, 0x5222
        SWAP R2, R1
        STD  R1, 0xB26(R0)
        STD  R2, 0xB27(R0)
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
0x0000092E
0x8ECE3A87
0x00000924
0x130C0C1B
0x0000090F
0x09FBF783
0x00000919
0x59836E19
0x00000926
0x569E5C44
0x00000905
0xBFD8EE99
0x0000092B
0x910CA988
0x0000090F
0x52A06F51
0x00000905
0x7BACB1F0
0x00000904
0x76051BBB
0x0000093B
0xBB0E3BE9
0x0000093E
0x889C1771
0x00000922
0xBE6D990B
0x00000935
0xE65F2E9B
0x00000927
0x86CED51E
0x00000926
0x1B0D843E
