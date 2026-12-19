; ==========================================================================
; Program 394: Hazard matrix 34
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFF838B  R2=A01E  R3=DEA  R4=0  R5=0  R6=900  R7=FFFF838B
;   SP=FFF  Flags(C N Z)=100  OUT(6): FFFF838B A01E DEA 0 0 FFFF838B
;   instructions executed: 263
; ==========================================================================
; Hazard matrix 34
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xB32F
        LDM  R2, 0x2475
        LDM  R3, 0x8829
        LDM  R4, 0x50CD
        LDM  R5, 0xC68E
        LDM  R7, 0x52FC
        MOV  R5, R7
        NOT  R5
        STD  R5, 0xB00(R0)
        INC  R4
        MOV  R3, R7
        MOV  R2, R7
        NOP
        SHL  R4, 0xB
        STD  R4, 0xB01(R0)
        AND  R5, R3, R7
        LDM  R2, 0xECB3
        MOV  R3, R4
        MOV  R3, R4
        PUSH R5
        POP  R7
        STD  R7, 0xB02(R0)
        MOV  R4, R6
        SWAP R4, R1
        STD  R3, 0x4(R1)
        LDM  R7, 0x1
        MOV  R5, R7
        SHR  R7, 0x1D
        LDM  R3, 0xC07F
        MOV  R4, R3
        LDM  R4, 0xAF0A
        LDM  R5, 0x0
        JZ   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB03(R0)
        LDD  R7, 0xA8C(R0)
        LDD  R4, 0xE(R7)
        STD  R4, 0xB04(R0)
        SHL  R5, 0x14
        NOP
        MOV  R1, R3
        LDM  R2, 0xDB53
        LDM  R4, 0x0
        JZ   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB05(R0)
        PUSH R6
        POP  R1
        IADD R4, R4, 0xBDA5
        STD  R2, 0x5(R1)
        PUSH R6
        NOP
        POP  R1
        LDD  R3, 0x2(R1)
        STD  R3, 0xB06(R0)
        LDM  R7, 0x0
        LDM  R1, 0x29
        SHL  R7, 0x19
        NOP
        MOV  R1, R3
        JN   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB07(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB08(R0)
        IADD R3, R6, 0x28
        MOV  R1, R2
        LDD  R1, 0x6(R3)
        STD  R1, 0xB09(R0)
        LDD  R3, 0xA9E(R0)
        MOV  R2, R4
        STD  R1, 0xB(R3)
        PUSH R4
        ADD  R4, R2, R4
        POP  R1
        LDM  R7, 0x9A56
        PUSH R1
        POP  R5
        STD  R5, 0xB0A(R0)
        MOV  R3, R4
        SWAP R7, R3
        STD  R7, 0xB0B(R0)
        STD  R3, 0xB0C(R0)
        AND  R5, R7, R3
        ADD  R7, R4, R5
        STD  R7, 0xB0D(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0E(R0)
        LDM  R3, 0xE5C8
        SUB  R5, R1, R3
        STD  R5, 0xB0F(R0)
        LDM  R0, 0x65D6
        ADD  R4, R5, R4
        ADD  R1, R0, R5
        LDM  R0, 0
        INT  0
        IADD R4, R1, 0x3CCE
        STD  R4, 0xB10(R0)
        MOV  R4, R6
        LDD  R7, 0x1C(R6)
        LDM  R2, 0xFA94
        NOP
        STD  R2, 0x3(R4)
        IADD R7, R5, 0x4DBB
        NOP
        LDM  R3, 0x9C79
        IADD R5, R3, 0x19ED
        SWAP R4, R7
        STD  R4, 0xB11(R0)
        STD  R7, 0xB12(R0)
        ADD  R1, R7, R3
        LDM  R4, 0x67E0
        ADD  R7, R7, R2
        LDD  R4, 0x6(R6)
        ADD  R5, R1, R5
        STD  R5, 0xB13(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB14(R0)
        LDM  R1, 0x990F
        CALL hz_add
        STD  R5, 0xB15(R0)
        SHL  R1, 0x18
        IADD R5, R3, 0x13AD
        ADD  R2, R5, R4
        SUB  R7, R2, R1
        STD  R7, 0xB16(R0)
        LDD  R1, 0xA81(R0)
        LDM  R7, 0x3033
        MOV  R2, R5
        MOV  R2, R5
        NOT  R1
        STD  R1, 0xB17(R0)
        LDM  R7, 0x7FFF
        LDM  R3, 0x27B6
        SETC
        JZ   hz4
        LDM  R4, 0x77
hz4:
        STD  R4, 0xB18(R0)
        AND  R2, R1, R7
        MOV  R7, R4
        MOV  R4, R7
        LDM  R1, 0x0
        JZ   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB19(R0)
        ADD  R7, R5, R4
        LDM  R5, 0xFA5B
        ADD  R4, R2, R4
        STD  R7, 0x1C(R6)
        LDM  R7, 0x925
        IADD R4, R1, 0x69DB
        LDM  R4, 0xBDD4
        STD  R2, 0x2(R7)
        IN   R3
        LDM  R1, 0x7044
        MOV  R5, R1
        NOP
        SHL  R3, 0x17
        STD  R3, 0xB1A(R0)
        SUB  R4, R3, R1
        IADD R3, R5, 0xFEC
        NOP
        ADD  R5, R2, R4
        STD  R5, 0xB1B(R0)
        LDM  R3, 0x93D
        LDM  R4, 0xEBBC
        LDD  R1, 0xD(R3)
        STD  R1, 0xB1C(R0)
        AND  R1, R7, R5
        NOP
        NOP
        ADD  R2, R7, R7
        SWAP R3, R1
        STD  R3, 0xB1D(R0)
        STD  R1, 0xB1E(R0)
        IADD R1, R2, 0xA495
        INT  0
        STD  R1, 0x1A(R6)
        MOV  R5, R3
        IADD R2, R5, 0x461A
        STD  R2, 0xB1F(R0)
        PUSH R6
        POP  R7
        LDD  R2, 0xB(R6)
        MOV  R2, R3
        MOV  R5, R4
        LDD  R5, 0x8(R7)
        STD  R5, 0xB20(R0)
        INC  R3
        MOV  R4, R3
        STD  R4, 0xB21(R0)
        SHL  R4, 0x14
        SHR  R4, 0x13
        STD  R4, 0xB22(R0)
        AND  R1, R2, R7
        ADD  R7, R3, R7
        SHR  R1, 0x19
        STD  R1, 0xB23(R0)
        MOV  R1, R6
        IADD R3, R7, 0x19A3
        STD  R7, 0x5(R1)
        ADD  R2, R3, R5
        MOV  R1, R7
        LDM  R7, 0xDEA
        LDM  R4, 0x0
        JC   hz6
        LDM  R4, 0x77
hz6:
        STD  R4, 0xB24(R0)
        PUSH R2
        POP  R4
        ADD  R1, R5, R3
        SUB  R3, R4, R5
        STD  R3, 0xB25(R0)
        LDM  R4, 0x838B
        LDM  R2, 0xC27D
        PUSH R4
        POP  R1
        STD  R1, 0xB26(R0)
        SUB  R2, R3, R1
        MOV  R3, R7
        LDM  R7, 0xFCF0
        MOV  R7, R1
        CMP  R5, R2
        LDM  R4, 0x0
        JN   hz7
        LDM  R4, 0x1
hz7:
        STD  R4, 0xB27(R0)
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
0x00000909
0x080CB8AC
0x0000092B
0x61363A63
0x00000933
0x20BC77AC
0x0000090B
0x0ECE4380
0x0000091B
0x7A29D53E
0x00000911
0xD67B481A
0x00000913
0x75B7A916
0x00000911
0x2DC95EB8
0x00000907
0x477544E7
0x00000903
0x29D91A66
0x0000090F
0x33A50501
0x00000917
0xA7F0AD13
0x00000905
0xE264B154
0x00000928
0x4B8746CA
0x00000914
0x1C6E1336
0x00000919
0x6E7C29CB
