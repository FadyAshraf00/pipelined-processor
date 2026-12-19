; ==========================================================================
; Program 421: Hazard matrix 61
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=C215  R2=FFFFBB28  R3=C215  R4=C6BAA380  R5=7FFF  R6=900  R7=77
;   SP=FFF  Flags(C N Z)=000  OUT(6): C215 FFFFBB28 C215 C6BAA380 7FFF 77
;   instructions executed: 286
; ==========================================================================
; Hazard matrix 61
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x8863
        LDM  R2, 0x74E5
        LDM  R3, 0x1685
        LDM  R4, 0xD96
        LDM  R5, 0x6B41
        LDM  R7, 0xA536
        LDM  R4, 0xF7CA
        NOP
        NOT  R4
        STD  R4, 0xB00(R0)
        SWAP R2, R7
        IADD R5, R5, 0x53AB
        ADD  R7, R4, R5
        MOV  R7, R2
        STD  R7, 0xB01(R0)
        LDM  R5, 0x8000
        LDM  R2, 0x354F
        INC  R5
        MOV  R4, R5
        LDM  R2, 0x8B20
        LDM  R2, 0xD277
        JN   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB02(R0)
        INC  R1
        MOV  R4, R5
        MOV  R5, R4
        LDM  R2, 0x5495
        LDM  R3, 0x0
        JZ   hz2
        LDM  R3, 0x77
hz2:
        STD  R3, 0xB03(R0)
        NOT  R3
        NOP
        LDM  R7, 0x50F9
        LDM  R5, 0x51E7
        SWAP R7, R3
        STD  R7, 0xB04(R0)
        STD  R3, 0xB05(R0)
        SHR  R7, 0x1F
        LDM  R1, 0x6769
        NOP
        LDM  R3, 0x5028
        INT  1
        LDM  R7, 0x0
        JC   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB06(R0)
        LDM  R0, 0x6A62
        ADD  R4, R0, R3
        LDM  R0, 0
        MOV  R3, R2
        LDD  R1, 0x19(R6)
        SHL  R4, 0x9
        STD  R4, 0xB07(R0)
        IADD R2, R4, 0xA49A
        NOP
        MOV  R3, R2
        STD  R3, 0xB08(R0)
        ADD  R2, R3, R7
        LDD  R7, 0x8(R6)
        LDD  R7, 0x1(R6)
        PUSH R2
        POP  R1
        STD  R1, 0xB09(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0A(R0)
        AND  R7, R1, R4
        PUSH R7
        POP  R2
        STD  R2, 0xB0B(R0)
        SHR  R4, 0x13
        LDM  R1, 0xF54C
        NOP
        MOV  R7, R2
        INT  0
        LDM  R5, 0x0
        JN   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB0C(R0)
        MOV  R5, R1
        MOV  R1, R7
        ADD  R1, R1, R7
        MOV  R4, R3
        ADD  R7, R3, R5
        STD  R7, 0xB0D(R0)
        LDM  R4, 0x7DD2
        MOV  R7, R5
        INC  R4
        STD  R4, 0xB0E(R0)
        IADD R7, R5, 0x931B
        LDM  R2, 0xD3C5
        MOV  R4, R2
        NOP
        JC   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB0F(R0)
        LDM  R2, 0x2ED4
        ADD  R3, R2, R4
        STD  R3, 0xB10(R0)
        IADD R3, R1, 0xC950
        LDM  R2, 0x116
        MOV  R2, R5
        LDD  R5, 0x5(R6)
        NOT  R3
        STD  R3, 0xB11(R0)
        SWAP R5, R1
        MOV  R7, R1
        STD  R7, 0xB12(R0)
        PUSH R2
        POP  R7
        PUSH R7
        POP  R3
        STD  R3, 0xB13(R0)
        IN   R7
        SUB  R3, R5, R7
        STD  R3, 0xB14(R0)
        IADD R3, R2, 0xA859
        JZ   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB15(R0)
        LDM  R4, 0x6130
        IADD R7, R4, 0xBED6
        STD  R7, 0xB16(R0)
        LDM  R4, 0x8000
        MOV  R3, R4
        ADD  R7, R4, R3
        MOV  R2, R3
        LDM  R3, 0x72CB
        LDM  R2, 0x339C
        JC   hz7
        LDM  R5, 0x77
hz7:
        STD  R5, 0xB17(R0)
        PUSH R2
        LDD  R3, 0x15(R6)
        IADD R2, R4, 0x4A4C
        POP  R1
        ADD  R5, R3, R5
        ADD  R2, R7, R2
        SWAP R2, R1
        STD  R2, 0xB18(R0)
        STD  R1, 0xB19(R0)
        ADD  R2, R4, R7
        LDM  R1, 0xA6CC
        PUSH R2
        POP  R1
        STD  R1, 0xB1A(R0)
        LDD  R7, 0xA88(R0)
        NOP
        ADD  R1, R4, R1
        LDD  R4, 0x8(R7)
        STD  R4, 0xB1B(R0)
        SHR  R3, 0x2
        LDD  R4, 0x17(R6)
        SUB  R7, R3, R2
        STD  R7, 0xB1C(R0)
        LDM  R3, 0xA989
        LDD  R7, 0x17(R6)
        SHR  R3, 0x1D
        STD  R3, 0xB1D(R0)
        IN   R7
        IADD R5, R3, 0x7EA
        ADD  R1, R5, R3
        IADD R3, R4, 0x4014
        CMP  R7, R5
        LDM  R3, 0x0
        JC   hz8
        LDM  R3, 0x1
hz8:
        STD  R3, 0xB1E(R0)
        CMP  R3, R7
        JC   hz9
        LDM  R3, 0x77
hz9:
        STD  R3, 0xB1F(R0)
        LDD  R0, 0xA95(R0)
        MOV  R5, R1
        ADD  R3, R0, R5
        LDM  R0, 0
        NOP
        LDD  R4, 0x13(R6)
        NOT  R3
        STD  R3, 0xB20(R0)
        MOV  R7, R6
        SWAP R2, R7
        STD  R3, 0xE(R2)
        SHR  R7, 0xB
        NOP
        MOV  R3, R1
        NOP
        LDM  R7, 0x0
        JZ   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB21(R0)
        IN   R3
        LDD  R5, 0xE(R3)
        STD  R5, 0xB22(R0)
        SWAP R7, R3
        SUB  R2, R3, R7
        STD  R2, 0xB23(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB24(R0)
        ADD  R2, R6, R0
        LDM  R4, 0x2BD
        IADD R1, R4, 0x920B
        STD  R4, 0x3(R2)
        ADD  R1, R5, R3
        LDM  R1, 0x21AD
        NOP
        NOP
        LDM  R2, 0x0
        JC   hz11
        LDM  R2, 0x77
hz11:
        STD  R2, 0xB25(R0)
        AND  R7, R2, R1
        IADD R2, R4, 0x32E8
        IADD R4, R7, 0xA4F4
        STD  R4, 0xB26(R0)
        MOV  R3, R6
        SWAP R1, R3
        ADD  R4, R7, R3
        IADD R7, R2, 0xC349
        LDD  R5, 0x7(R1)
        STD  R5, 0xB27(R0)
        IN   R2
        IADD R7, R5, 0x1FD3
        LDD  R3, 0x3(R6)
        ADD  R1, R2, R1
        STD  R1, 0xB28(R0)
        LDM  R2, 0xFFFF
        LDM  R7, 0x49F4
        SETC
        MOV  R2, R7
        LDM  R2, 0x94EE
        LDM  R3, 0x0
        JC   hz12
        LDM  R3, 0x77
hz12:
        STD  R3, 0xB29(R0)
        AND  R3, R2, R5
        MOV  R1, R7
        IADD R4, R1, 0x6443
        SHL  R3, 0x15
        STD  R3, 0xB2A(R0)
        LDD  R4, 0xA97(R0)
        LDD  R7, 0x1C(R6)
        LDD  R2, 0x13(R6)
        SHL  R4, 0x7
        STD  R4, 0xB2B(R0)
        LDM  R5, 0x7FFF
        LDM  R2, 0xBB28
        IADD R1, R5, 0x4216
        MOV  R3, R1
        NOP
        LDM  R7, 0x0
        JN   hz13
        LDM  R7, 0x77
hz13:
        STD  R7, 0xB2C(R0)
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
0xCA435470
0x00000936
0x59D029E3
0x00000909
0x1C23AD20
0x0000091A
0x67CE7C89
0x00000930
0x12C25026
0x0000091D
0x4DF4EC4B
0x00000917
0x52DDDF37
0x0000090F
0x74CE3D6C
0x0000091C
0xFD09A192
0x00000920
0xA972B891
0x00000923
0x62361008
0x0000092F
0xB98D7547
0x00000901
0x157671D1
0x00000934
0x04AB03F4
0x00000937
0xAF788143
0x00000936
0x0E1E15CB
