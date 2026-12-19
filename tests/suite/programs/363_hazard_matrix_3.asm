; ==========================================================================
; Program 363: Hazard matrix 3
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=BD980000  R2=FFFF87D1  R3=0  R4=0  R5=50F3  R6=900  R7=936
;   SP=FFF  Flags(C N Z)=010  OUT(6): BD980000 FFFF87D1 0 0 50F3 936
;   instructions executed: 249
; ==========================================================================
; Hazard matrix 3
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xCC43
        LDM  R2, 0x65B7
        LDM  R3, 0x6F7B
        LDM  R4, 0xB237
        LDM  R5, 0xB58
        LDM  R7, 0x53E1
        SHR  R4, 0xB
        LDM  R1, 0xEBAA
        AND  R2, R7, R4
        STD  R2, 0xB00(R0)
        LDM  R1, 0xADD4
        CALL hz_add
        STD  R5, 0xB01(R0)
        PUSH R1
        LDD  R5, 0xD(R6)
        POP  R3
        LDD  R2, 0x15(R6)
        AND  R2, R4, R3
        STD  R2, 0xB02(R0)
        SUB  R3, R4, R7
        IADD R5, R4, 0xACA1
        SWAP R1, R3
        STD  R1, 0xB03(R0)
        STD  R3, 0xB04(R0)
        ADD  R5, R2, R3
        MOV  R7, R1
        AND  R7, R1, R5
        STD  R7, 0xB05(R0)
        SUB  R1, R5, R3
        LDD  R3, 0x17(R6)
        SUB  R5, R1, R5
        STD  R5, 0xB06(R0)
        IN   R7
        NOP
        LDD  R1, 0xF(R7)
        STD  R1, 0xB07(R0)
        SHR  R3, 0x1
        LDD  R5, 0xC(R6)
        AND  R2, R7, R3
        STD  R2, 0xB08(R0)
        INC  R2
        IADD R5, R3, 0xE5CC
        LDD  R7, 0x11(R6)
        LDM  R7, 0x538E
        AND  R4, R3, R2
        STD  R4, 0xB09(R0)
        SHL  R3, 0xA
        LDM  R7, 0xF17E
        MOV  R1, R7
        MOV  R2, R1
        SUB  R7, R3, R1
        STD  R7, 0xB0A(R0)
        SWAP R3, R4
        IADD R1, R5, 0xC16A
        IADD R7, R1, 0x4A2E
        INC  R3
        STD  R3, 0xB0B(R0)
        IADD R5, R4, 0x59DE
        LDD  R1, 0x16(R6)
        LDM  R1, 0x5D3C
        MOV  R4, R5
        STD  R4, 0xB0C(R0)
        AND  R2, R3, R4
        LDM  R7, 0xB6BB
        NOP
        SUB  R4, R2, R3
        STD  R4, 0xB0D(R0)
        SWAP R3, R2
        SHL  R3, 0xF
        STD  R3, 0xB0E(R0)
        PUSH R6
        IADD R7, R7, 0xE457
        NOP
        POP  R5
        ADD  R2, R3, R1
        IADD R1, R7, 0xBB5D
        IADD R2, R1, 0xA04C
        STD  R4, 0xC(R5)
        ADD  R2, R1, R5
        MOV  R4, R3
        LDM  R4, 0x9110
        NOT  R2
        STD  R2, 0xB0F(R0)
        IADD R2, R5, 0xF2A8
        IADD R3, R1, 0xD69
        IADD R7, R7, 0xDB0D
        PUSH R2
        POP  R7
        STD  R7, 0xB10(R0)
        IADD R2, R7, 0x417B
        LDM  R5, 0x35E
        CMP  R1, R2
        LDM  R5, 0x0
        JC   hz1
        LDM  R5, 0x1
hz1:
        STD  R5, 0xB11(R0)
        AND  R7, R3, R4
        NOP
        MOV  R4, R2
        LDM  R5, 0xEE84
        PUSH R7
        POP  R1
        STD  R1, 0xB12(R0)
        ADD  R1, R4, R5
        IADD R5, R3, 0x8CC4
        MOV  R2, R3
        IADD R3, R7, 0x7B9D
        CMP  R5, R1
        LDM  R2, 0x0
        JZ   hz2
        LDM  R2, 0x1
hz2:
        STD  R2, 0xB13(R0)
        LDD  R5, 0xA81(R0)
        ADD  R4, R3, R2
        MOV  R1, R3
        LDM  R7, 0xDACA
        ADD  R2, R5, R7
        STD  R2, 0xB14(R0)
        ADD  R2, R1, R7
        PUSH R2
        POP  R1
        STD  R1, 0xB15(R0)
        IADD R3, R4, 0xD9DF
        LDM  R5, 0xAC6F
        IADD R2, R1, 0x7A2F
        NOP
        AND  R1, R3, R1
        STD  R1, 0xB16(R0)
        SUB  R1, R1, R5
        LDM  R5, 0x0
        JC   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB17(R0)
        PUSH R6
        NOP
        POP  R3
        ADD  R4, R4, R2
        IADD R1, R5, 0x5AD9
        LDD  R5, 0xC(R3)
        STD  R5, 0xB18(R0)
        IADD R5, R1, 0x503B
        IADD R4, R3, 0x2A54
        ADD  R4, R3, R3
        SHL  R5, 0x3
        STD  R5, 0xB19(R0)
        PUSH R6
        ADD  R1, R5, R1
        MOV  R3, R5
        POP  R2
        NOP
        LDD  R1, 0x4(R2)
        STD  R1, 0xB1A(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB1B(R0)
        LDM  R4, 0x90F
        LDD  R1, 0x0(R6)
        IADD R7, R5, 0x8279
        STD  R3, 0x4(R4)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB1C(R0)
        STD  R4, 0xB1D(R0)
        LDM  R0, 0x7D13
        LDM  R7, 0x29F4
        ADD  R7, R5, R4
        ADD  R1, R0, R4
        LDM  R0, 0
        MOV  R4, R2
        MOV  R3, R4
        LDD  R2, 0x19(R6)
        SHL  R1, 0x13
        STD  R1, 0xB1E(R0)
        ADD  R2, R6, R0
        ADD  R5, R7, R3
        NOP
        LDM  R4, 0x294F
        STD  R7, 0x7(R2)
        IADD R4, R6, 0x3
        NOP
        IADD R2, R7, 0x785D
        NOP
        STD  R2, 0x8(R4)
        SUB  R3, R1, R7
        SHL  R3, 0x18
        STD  R3, 0xB1F(R0)
        SHL  R5, 0x10
        MOV  R4, R3
        AND  R2, R5, R2
        STD  R2, 0xB20(R0)
        PUSH R6
        IADD R5, R2, 0x17B3
        LDM  R7, 0x2F16
        POP  R4
        ADD  R7, R3, R5
        ADD  R1, R7, R5
        LDD  R2, 0x6(R6)
        LDD  R2, 0x4(R4)
        STD  R2, 0xB21(R0)
        IADD R1, R6, 0x1B
        ADD  R5, R2, R7
        STD  R5, 0xB(R1)
        IN   R3
        STD  R1, 0x9(R3)
        AND  R4, R2, R5
        SUB  R2, R4, R1
        STD  R2, 0xB22(R0)
        MOV  R1, R7
        SHL  R1, 0x13
        STD  R1, 0xB23(R0)
        LDD  R7, 0xA9D(R0)
        STD  R7, 0x15(R6)
        AND  R7, R1, R1
        IADD R2, R3, 0x2900
        STD  R7, 0xB(R6)
        MOV  R7, R6
        SWAP R7, R2
        ADD  R5, R3, R4
        STD  R7, 0xA(R2)
        SHL  R3, 0x7
        LDM  R5, 0x50F3
        SWAP R3, R4
        STD  R4, 0xB24(R0)
        STD  R3, 0xB25(R0)
        LDM  R7, 0x936
        ADD  R2, R1, R2
        LDM  R2, 0x87D1
        LDD  R4, 0x14(R6)
        STD  R4, 0xB(R7)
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
0x0000091C
0x6D620F75
0x00000915
0x5C43B0D2
0x00000920
0xFD254DC4
0x0000092A
0xA9222585
0x00000908
0xE56A3B2E
0x0000090A
0xB4150B1E
0x00000904
0x496BD30C
0x00000930
0x273A242C
0x0000090D
0x859B3233
0x00000934
0x523FB6B6
0x0000090B
0x8E090FE3
0x00000907
0x75C09F68
0x0000093C
0x0CD2638D
0x00000909
0x3DE5B223
0x0000092A
0x1A74A0C4
0x00000914
0x92727F03
