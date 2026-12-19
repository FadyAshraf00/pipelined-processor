; ==========================================================================
; Program 395: Hazard matrix 35
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=258F  R2=FFFFBC31  R3=7800  R4=FFFF9BA1  R5=258F  R6=900  R7=258F
;   SP=FFF  Flags(C N Z)=000  OUT(10): 63C1FB64 1 1 258F 258F FFFFBC31 7800 FFFF9BA1 258F 258F
;   instructions executed: 290
; ==========================================================================
; Hazard matrix 35
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x2255
        LDM  R2, 0x8295
        LDM  R3, 0xDC57
        LDM  R4, 0x7E81
        LDM  R5, 0x7EF5
        LDM  R7, 0xF7C3
        LDM  R0, 0x1D63
        ADD  R3, R0, R2
        LDM  R0, 0
        SHR  R3, 0x13
        STD  R3, 0xB00(R0)
        PUSH R6
        NOP
        ADD  R2, R7, R5
        POP  R1
        LDD  R3, 0x4(R6)
        LDD  R7, 0xE(R6)
        LDM  R7, 0x24E8
        STD  R3, 0x9(R1)
        LDD  R3, 0xA81(R0)
        IADD R1, R4, 0xA5E6
        LDD  R7, 0x0(R6)
        ADD  R5, R2, R3
        STD  R5, 0xB01(R0)
        IADD R7, R6, 0x11
        ADD  R1, R3, R4
        LDD  R2, 0xC(R6)
        LDD  R2, 0xA(R7)
        STD  R2, 0xB02(R0)
        MOV  R5, R7
        INT  0
        NOT  R5
        STD  R5, 0xB03(R0)
        MOV  R5, R6
        SWAP R5, R4
        MOV  R2, R5
        NOP
        LDD  R3, 0x5(R4)
        STD  R3, 0xB04(R0)
        LDM  R2, 0x1
        LDM  R2, 0x2F1A
        SUB  R2, R2, R2
        LDM  R7, 0x0
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB05(R0)
        LDM  R0, 0x6C19
        ADD  R2, R3, R0
        LDM  R0, 0
        ADD  R7, R4, R5
        NOP
        SWAP R2, R3
        STD  R3, 0xB06(R0)
        STD  R2, 0xB07(R0)
        INC  R1
        OUT  R1
        LDM  R7, 0xFFFF
        MOV  R4, R7
        CMP  R7, R4
        MOV  R4, R5
        JZ   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB08(R0)
        LDM  R7, 0x1
        MOV  R4, R7
        NOT  R7
        NOP
        LDM  R1, 0xE9B0
        JC   hz3
        LDM  R2, 0x77
hz3:
        STD  R2, 0xB09(R0)
        MOV  R7, R6
        SWAP R3, R7
        MOV  R5, R7
        ADD  R7, R5, R5
        NOP
        LDD  R1, 0xB(R3)
        STD  R1, 0xB0A(R0)
        IADD R3, R1, 0x9429
        ADD  R5, R7, R7
        MOV  R4, R5
        ADD  R5, R1, R3
        STD  R5, 0xB0B(R0)
        LDM  R1, 0x906
        LDD  R2, 0x6(R1)
        STD  R2, 0xB0C(R0)
        LDD  R3, 0xA98(R0)
        LDD  R2, 0x1B(R6)
        STD  R4, 0x7(R3)
        IADD R4, R6, 0x1F
        LDM  R3, 0xF5D4
        LDD  R2, 0xF(R4)
        STD  R2, 0xB0D(R0)
        LDM  R2, 0xAE3E
        IADD R1, R7, 0x1934
        LDM  R1, 0x6107
        SWAP R1, R2
        STD  R1, 0xB0E(R0)
        STD  R2, 0xB0F(R0)
        LDD  R4, 0xA82(R0)
        IADD R5, R7, 0x3C60
        LDD  R7, 0xE(R4)
        STD  R7, 0xB10(R0)
        LDD  R0, 0xA99(R0)
        ADD  R1, R5, R0
        LDM  R0, 0
        MOV  R7, R2
        IADD R2, R4, 0x8AE0
        LDD  R7, 0x1B(R6)
        SUB  R4, R1, R7
        STD  R4, 0xB11(R0)
        INC  R7
        OUT  R7
        LDM  R3, 0x57F1
        INC  R3
        STD  R3, 0xB12(R0)
        SWAP R5, R1
        ADD  R2, R7, R4
        IADD R1, R4, 0x1F65
        AND  R1, R5, R1
        STD  R1, 0xB13(R0)
        PUSH R7
        IADD R3, R3, 0xFDA5
        LDM  R4, 0x476F
        POP  R5
        LDD  R1, 0xB(R6)
        OUT  R5
        NOT  R5
        MOV  R1, R2
        MOV  R2, R1
        AND  R2, R3, R5
        STD  R2, 0xB14(R0)
        LDD  R7, 0xA9E(R0)
        IADD R2, R4, 0x5192
        LDD  R2, 0x5(R7)
        STD  R2, 0xB15(R0)
        PUSH R6
        POP  R5
        NOP
        ADD  R7, R2, R1
        MOV  R7, R1
        LDD  R4, 0x0(R5)
        STD  R4, 0xB16(R0)
        SHR  R1, 0x18
        MOV  R3, R4
        IADD R7, R1, 0xEF1F
        STD  R7, 0xB17(R0)
        IADD R7, R1, 0x3866
        LDD  R3, 0x5(R6)
        SWAP R7, R1
        STD  R1, 0xB18(R0)
        STD  R7, 0xB19(R0)
        LDM  R1, 0x7FFF
        LDM  R5, 0x3944
        SUB  R1, R1, R5
        JN   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB1A(R0)
        MOV  R5, R1
        IADD R4, R7, 0x8996
        IADD R1, R4, 0xFA02
        SUB  R3, R5, R4
        STD  R3, 0xB1B(R0)
        ADD  R1, R6, R0
        NOP
        ADD  R7, R4, R4
        IADD R7, R7, 0xA2D4
        LDD  R5, 0x1(R1)
        STD  R5, 0xB1C(R0)
        ADD  R4, R3, R5
        IADD R7, R3, 0x136D
        ADD  R7, R4, R1
        STD  R7, 0xB1D(R0)
        MOV  R7, R6
        SWAP R7, R3
        LDM  R1, 0x2F2D
        LDD  R7, 0x9(R3)
        STD  R7, 0xB1E(R0)
        SETC
        MOV  R7, R4
        INT  0
        JN   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB1F(R0)
        PUSH R2
        POP  R3
        IADD R4, R2, 0xA4FA
        LDM  R2, 0xCAD3
        AND  R4, R3, R7
        STD  R4, 0xB20(R0)
        PUSH R2
        POP  R3
        IADD R1, R5, 0x1A39
        MOV  R5, R7
        SWAP R3, R1
        STD  R1, 0xB21(R0)
        STD  R3, 0xB22(R0)
        ADD  R7, R6, R0
        LDM  R1, 0xF029
        STD  R4, 0x1(R7)
        MOV  R7, R6
        LDD  R5, 0x8(R6)
        STD  R2, 0x8(R7)
        LDM  R1, 0x8000
        LDM  R2, 0x135B
        AND  R4, R1, R2
        MOV  R7, R2
        NOP
        MOV  R1, R5
        JZ   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB23(R0)
        SUB  R7, R2, R3
        INT  1
        JC   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB24(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB25(R0)
        STD  R4, 0xB26(R0)
        INC  R1
        JZ   hz8
        LDM  R4, 0x77
hz8:
        STD  R4, 0xB27(R0)
        PUSH R6
        LDM  R2, 0xDEEF
        POP  R3
        LDD  R7, 0x15(R6)
        ADD  R4, R1, R7
        MOV  R4, R7
        LDD  R1, 0x2(R3)
        STD  R1, 0xB28(R0)
        MOV  R1, R5
        IADD R3, R5, 0x5271
        ADD  R2, R4, R1
        STD  R2, 0xB29(R0)
        PUSH R5
        LDM  R2, 0xECE4
        LDM  R2, 0xBC31
        POP  R7
        LDM  R4, 0x9BA1
        OUT  R7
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
0x0000092F
0x63C17CE2
0x00000901
0xEEDB7D12
0x00000917
0x93C84B72
0x00000905
0x5755F523
0x00000937
0x10B08BBD
0x00000931
0xE60F4AE6
0x00000915
0x6634D590
0x00000937
0x27271D81
0x00000908
0xE13AFF89
0x00000919
0x89E89A0C
0x00000937
0x31A4289B
0x00000912
0xD3EAFD4A
0x0000090A
0x02DD8539
0x00000927
0x202960D5
0x00000914
0x466413CF
0x00000934
0x3AB5AA6C
