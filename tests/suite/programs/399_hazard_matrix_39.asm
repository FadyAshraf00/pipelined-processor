; ==========================================================================
; Program 399: Hazard matrix 39
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=FFFFC91B  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(6): 0 0 0 FFFFC91B 0 0
;   instructions executed: 258
; ==========================================================================
; Hazard matrix 39
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x1148
        LDM  R2, 0x4EDC
        LDM  R3, 0x2D99
        LDM  R4, 0x3257
        LDM  R5, 0xF4DF
        LDM  R7, 0xA3E9
        IN   R3
        IADD R4, R2, 0x8E27
        MOV  R5, R4
        MOV  R1, R3
        STD  R1, 0xB00(R0)
        SHL  R7, 0x6
        LDM  R5, 0x3D74
        LDM  R2, 0x4FD0
        JN   hz1
        LDM  R4, 0x77
hz1:
        STD  R4, 0xB01(R0)
        ADD  R1, R6, R0
        NOP
        LDM  R5, 0x86B4
        LDD  R5, 0xA(R1)
        STD  R5, 0xB02(R0)
        MOV  R5, R2
        MOV  R3, R4
        NOP
        IADD R3, R7, 0x62ED
        SUB  R1, R1, R5
        STD  R1, 0xB03(R0)
        SUB  R4, R5, R3
        LDM  R1, 0x9A91
        LDM  R7, 0x2BFA
        LDM  R2, 0x0
        JZ   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB04(R0)
        IADD R4, R5, 0x33B6
        IADD R3, R2, 0xCC7B
        LDM  R7, 0x2925
        NOP
        NOT  R4
        STD  R4, 0xB05(R0)
        NOT  R2
        LDM  R7, 0x0
        JZ   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB06(R0)
        AND  R2, R1, R4
        LDD  R5, 0x8(R6)
        IADD R1, R4, 0x8321
        PUSH R2
        POP  R7
        STD  R7, 0xB07(R0)
        ADD  R2, R1, R3
        JZ   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB08(R0)
        IN   R4
        LDD  R3, 0xF(R4)
        STD  R3, 0xB09(R0)
        IADD R5, R7, 0xCBF9
        LDM  R1, 0x0
        JN   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB0A(R0)
        LDD  R5, 0xA82(R0)
        LDD  R7, 0x1E(R6)
        LDM  R7, 0x9B53
        STD  R1, 0x5(R5)
        INC  R2
        ADD  R5, R1, R1
        NOP
        SUB  R4, R1, R2
        STD  R4, 0xB0B(R0)
        LDM  R1, 0xCC9
        CALL hz_add
        STD  R5, 0xB0C(R0)
        AND  R7, R2, R2
        IADD R1, R1, 0x5024
        MOV  R5, R1
        SUB  R5, R3, R7
        STD  R5, 0xB0D(R0)
        SHR  R3, 0x1B
        NOP
        ADD  R5, R1, R1
        NOP
        SUB  R5, R3, R2
        STD  R5, 0xB0E(R0)
        ADD  R3, R4, R2
        IADD R1, R2, 0x9DF
        SHR  R3, 0x11
        STD  R3, 0xB0F(R0)
        SWAP R1, R7
        LDD  R4, 0x1(R6)
        NOP
        SHR  R7, 0x1F
        STD  R7, 0xB10(R0)
        MOV  R5, R6
        SWAP R5, R4
        ADD  R1, R2, R7
        NOP
        LDD  R2, 0x0(R6)
        STD  R1, 0x4(R4)
        LDM  R1, 0xC195
        CALL hz_add
        STD  R5, 0xB11(R0)
        IN   R3
        ADD  R2, R2, R3
        STD  R2, 0xB12(R0)
        LDM  R4, 0xCF30
        LDD  R3, 0xD(R6)
        ADD  R3, R1, R4
        STD  R3, 0xB13(R0)
        SUB  R5, R2, R2
        IADD R7, R1, 0x975D
        IADD R4, R2, 0x73B9
        ADD  R3, R3, R4
        SWAP R5, R7
        STD  R7, 0xB14(R0)
        STD  R5, 0xB15(R0)
        NOT  R3
        LDD  R2, 0x1F(R6)
        IADD R1, R5, 0xAB04
        IADD R2, R4, 0xFDD1
        AND  R1, R3, R4
        STD  R1, 0xB16(R0)
        IN   R1
        IADD R7, R7, 0x1E8A
        NOP
        LDD  R4, 0x3(R1)
        STD  R4, 0xB17(R0)
        SWAP R5, R3
        MOV  R4, R1
        SWAP R3, R4
        STD  R4, 0xB18(R0)
        STD  R3, 0xB19(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB1A(R0)
        STD  R4, 0xB1B(R0)
        LDM  R1, 0x8000
        LDM  R7, 0x94DC
        SHL  R1, 0x10
        LDM  R5, 0xF251
        MOV  R4, R1
        MOV  R2, R1
        INT  0
        JN   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB1C(R0)
        LDM  R2, 0x92A
        LDD  R4, 0xA(R2)
        STD  R4, 0xB1D(R0)
        IADD R4, R1, 0x3EC1
        AND  R1, R2, R4
        STD  R1, 0xB1E(R0)
        MOV  R4, R6
        SWAP R1, R4
        MOV  R3, R5
        STD  R4, 0xE(R1)
        ADD  R2, R5, R3
        MOV  R2, R3
        MOV  R7, R3
        JZ   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB1F(R0)
        ADD  R1, R6, R0
        NOP
        LDD  R2, 0x18(R6)
        LDD  R2, 0xC(R1)
        STD  R2, 0xB20(R0)
        SETC
        LDM  R5, 0x0
        JZ   hz8
        LDM  R5, 0x77
hz8:
        STD  R5, 0xB21(R0)
        ADD  R7, R6, R0
        IADD R4, R3, 0x1690
        LDM  R4, 0xE070
        IADD R3, R5, 0xDACE
        STD  R4, 0x4(R7)
        IN   R4
        LDD  R2, 0xF(R4)
        STD  R2, 0xB22(R0)
        AND  R3, R2, R7
        LDD  R5, 0x17(R6)
        IADD R1, R4, 0xA297
        NOP
        MOV  R4, R3
        STD  R4, 0xB23(R0)
        SWAP R7, R1
        NOP
        LDD  R7, 0x1F(R6)
        MOV  R4, R3
        PUSH R1
        POP  R4
        STD  R4, 0xB24(R0)
        LDM  R1, 0xCADF
        CALL hz_add
        STD  R5, 0xB25(R0)
        IN   R7
        MOV  R4, R7
        STD  R4, 0xB26(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB27(R0)
        LDM  R3, 0x90B
        LDD  R4, 0x14(R6)
        LDD  R1, 0x10(R6)
        MOV  R5, R1
        STD  R5, 0xF(R3)
        SHR  R3, 0x19
        MOV  R4, R7
        JZ   hz9
        LDM  R5, 0x77
hz9:
        STD  R5, 0xB28(R0)
        ADD  R5, R6, R0
        MOV  R3, R1
        LDD  R4, 0xC(R6)
        LDD  R7, 0xA(R6)
        LDD  R3, 0x2(R5)
        STD  R3, 0xB29(R0)
        SWAP R5, R4
        ADD  R4, R4, R7
        MOV  R2, R3
        MOV  R4, R7
        IADD R4, R5, 0xC91B
        STD  R4, 0xB2A(R0)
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
0x102A9643
0x0000093E
0xCC8A43A4
0x00000930
0xEAF95D97
0x00000924
0xD5356D7D
0x0000091A
0x6D0A1E1D
0x00000926
0xAB02C38A
0x0000090A
0x95E4B405
0x00000918
0xCA7336F2
0x0000092B
0x33195703
0x0000091B
0xE566414A
0x0000093D
0xF0A33DEE
0x00000910
0xB22B359F
0x00000916
0xF8935FEB
0x00000924
0xBBD30C82
0x00000915
0x361E1C7F
0x0000090D
0x40292D3B
