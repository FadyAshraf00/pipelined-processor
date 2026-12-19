; ==========================================================================
; Program 403: Hazard matrix 43
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5535  R2=FFFFFFFF  R3=FFFFEB19  R4=926  R5=3FFFEA  R6=900  R7=FFFFFFFF
;   SP=FFF  Flags(C N Z)=100  OUT(7): 900 5535 FFFFFFFF FFFFEB19 926 3FFFEA FFFFFFFF
;   instructions executed: 256
; ==========================================================================
; Hazard matrix 43
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xCDB2
        LDM  R2, 0x25CE
        LDM  R3, 0xF9A3
        LDM  R4, 0x43E5
        LDM  R5, 0x74F8
        LDM  R7, 0xC09
        LDM  R4, 0x0
        MOV  R4, R4
        SETC
        LDM  R1, 0x1C3
        LDM  R5, 0x803D
        LDM  R7, 0x0
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB00(R0)
        SHL  R1, 0xC
        STD  R1, 0xB(R6)
        SUB  R4, R1, R1
        LDD  R7, 0x2(R6)
        MOV  R2, R4
        STD  R2, 0xB01(R0)
        LDM  R0, 0x8902
        MOV  R7, R4
        ADD  R2, R5, R0
        LDM  R0, 0
        LDD  R7, 0x15(R6)
        MOV  R1, R4
        ADD  R1, R1, R2
        STD  R1, 0xB02(R0)
        SETC
        NOP
        NOP
        MOV  R7, R5
        LDM  R1, 0x0
        JZ   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB03(R0)
        PUSH R7
        MOV  R4, R7
        LDM  R7, 0xE2C
        POP  R3
        LDM  R2, 0x5284
        CMP  R3, R2
        LDM  R2, 0x0
        JN   hz3
        LDM  R2, 0x1
hz3:
        STD  R2, 0xB04(R0)
        MOV  R3, R6
        NOP
        STD  R7, 0x6(R3)
        SHR  R3, 0x3
        MOV  R1, R5
        NOT  R3
        STD  R3, 0xB05(R0)
        LDD  R3, 0xA92(R0)
        NOP
        LDM  R5, 0x611B
        LDD  R2, 0x10(R6)
        STD  R2, 0x3(R3)
        INC  R3
        IADD R7, R5, 0x805F
        IADD R2, R1, 0x4B2A
        NOP
        STD  R3, 0xF(R6)
        SUB  R1, R5, R5
        MOV  R2, R1
        STD  R2, 0xB06(R0)
        SWAP R7, R1
        NOP
        SWAP R1, R2
        STD  R2, 0xB07(R0)
        STD  R1, 0xB08(R0)
        IADD R1, R6, 0x12
        ADD  R5, R3, R2
        IADD R5, R4, 0x4DB7
        LDD  R7, 0xF(R1)
        STD  R7, 0xB09(R0)
        INC  R5
        LDM  R4, 0x5312
        NOP
        SUB  R7, R7, R5
        STD  R7, 0xB0A(R0)
        SWAP R4, R3
        LDD  R1, 0x19(R6)
        ADD  R5, R1, R2
        SWAP R3, R2
        STD  R2, 0xB0B(R0)
        STD  R3, 0xB0C(R0)
        LDM  R2, 0x8000
        MOV  R7, R2
        SHL  R2, 0x15
        MOV  R1, R2
        MOV  R3, R1
        LDM  R2, 0x9B4D
        JZ   hz4
        LDM  R4, 0x77
hz4:
        STD  R4, 0xB0D(R0)
        LDM  R3, 0xFFFF
        MOV  R1, R3
        AND  R1, R3, R1
        LDM  R7, 0xEB1E
        LDM  R7, 0xCB2
        MOV  R4, R7
        JN   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB0E(R0)
        LDM  R4, 0x9671
        LDM  R1, 0x402B
        NOP
        MOV  R7, R2
        SHR  R4, 0x6
        STD  R4, 0xB0F(R0)
        IN   R1
        LDD  R5, 0x16(R6)
        LDD  R2, 0xC(R6)
        LDM  R7, 0x1ADA
        AND  R5, R4, R1
        STD  R5, 0xB10(R0)
        SWAP R2, R4
        NOP
        ADD  R4, R4, R1
        ADD  R1, R2, R4
        STD  R1, 0xB11(R0)
        IN   R1
        ADD  R7, R7, R4
        LDM  R7, 0x84C5
        STD  R1, 0x0(R6)
        PUSH R6
        LDD  R5, 0x19(R6)
        IADD R3, R3, 0x19E2
        POP  R4
        STD  R1, 0x6(R4)
        INC  R4
        ADD  R5, R3, R3
        NOP
        IADD R3, R4, 0x1BEE
        STD  R3, 0xB12(R0)
        LDD  R5, 0xA8D(R0)
        MOV  R2, R3
        NOP
        LDM  R3, 0x1FB0
        STD  R5, 0x2B(R6)
        MOV  R2, R6
        SWAP R5, R2
        STD  R7, 0x6(R5)
        INC  R2
        INT  1
        SHL  R2, 0x5
        STD  R2, 0xB13(R0)
        LDM  R7, 0x937
        IADD R1, R2, 0x1761
        ADD  R2, R2, R1
        LDM  R2, 0x5DC1
        STD  R2, 0x4(R7)
        SUB  R1, R4, R5
        LDD  R2, 0xA(R6)
        ADD  R7, R2, R4
        NOP
        ADD  R5, R1, R4
        STD  R5, 0xB14(R0)
        SUB  R3, R7, R1
        OUT  R3
        LDM  R4, 0x61EC
        MOV  R1, R4
        STD  R1, 0xB15(R0)
        LDD  R7, 0xA98(R0)
        LDD  R4, 0x1F(R6)
        MOV  R3, R1
        STD  R4, 0xF(R7)
        LDD  R4, 0xA97(R0)
        LDD  R5, 0x16(R6)
        AND  R3, R4, R7
        STD  R3, 0xB16(R0)
        SHL  R1, 0xA
        SUB  R7, R4, R1
        STD  R7, 0xB17(R0)
        SWAP R5, R1
        MOV  R7, R2
        IADD R3, R2, 0x248E
        NOP
        NOT  R1
        STD  R1, 0xB18(R0)
        SHR  R3, 0x18
        INC  R3
        STD  R3, 0xB19(R0)
        IN   R5
        STD  R2, 0x9(R5)
        INC  R4
        NOP
        IADD R2, R5, 0xD062
        SWAP R7, R4
        STD  R7, 0xB1A(R0)
        STD  R4, 0xB1B(R0)
        PUSH R1
        ADD  R7, R4, R1
        LDM  R5, 0xCA9B
        POP  R2
        IADD R4, R7, 0xAACA
        LDD  R3, 0x17(R6)
        MOV  R3, R2
        STD  R3, 0xB1C(R0)
        MOV  R7, R4
        INC  R7
        STD  R7, 0xB1D(R0)
        SETC
        NOP
        LDM  R4, 0x4A76
        JC   hz6
        LDM  R1, 0x77
hz6:
        STD  R1, 0xB1E(R0)
        SUB  R1, R1, R7
        NOP
        LDM  R5, 0x50DF
        NOP
        LDM  R3, 0x0
        JZ   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB1F(R0)
        LDM  R3, 0x8000
        MOV  R3, R3
        NOT  R3
        MOV  R5, R2
        LDM  R4, 0xFF0D
        LDM  R3, 0x0
        JN   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB20(R0)
        AND  R4, R2, R2
        NOP
        NOP
        NOP
        JN   hz9
        LDM  R7, 0x77
hz9:
        STD  R7, 0xB21(R0)
        SWAP R5, R7
        IADD R3, R4, 0xEB1A
        SHR  R5, 0xA
        STD  R5, 0xB22(R0)
        LDD  R4, 0xA9E(R0)
        STD  R1, 0x9(R4)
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
0x0000091F
0xB9A59B49
0x0000092F
0xED09F65C
0x0000093E
0x8DB94CFC
0x0000093A
0x01F8C5E3
0x00000908
0x73E62287
0x0000091F
0x7E04985B
0x00000923
0x5FF4D1BD
0x00000939
0x0A8FFFDF
0x00000935
0xBB60F902
0x00000906
0x1D13FC5A
0x00000933
0x1F08036A
0x0000091C
0xF1CE69BB
0x0000091B
0xA412755E
0x0000092A
0x915429D9
0x0000093E
0x98DA57E6
0x00000926
0xD4D8B1AB
