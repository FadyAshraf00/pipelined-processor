; ==========================================================================
; Program 428: Hazard matrix 68
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=66F5  R2=0  R3=A07  R4=77  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(10): 3D62F071 0 9A0 0 66F5 0 A07 77 0 0
;   instructions executed: 259
; ==========================================================================
; Hazard matrix 68
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x15D0
        LDM  R2, 0x41C3
        LDM  R3, 0xADD2
        LDM  R4, 0x667A
        LDM  R5, 0x3594
        LDM  R7, 0x1BB
        LDD  R4, 0xA91(R0)
        NOP
        NOP
        OUT  R4
        LDM  R7, 0xFFFF
        MOV  R1, R7
        SETC
        NOP
        NOP
        LDM  R4, 0x5854
        JC   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB00(R0)
        AND  R7, R3, R2
        LDD  R2, 0x1C(R6)
        LDD  R1, 0x1F(R6)
        SWAP R4, R7
        STD  R4, 0xB01(R0)
        STD  R7, 0xB02(R0)
        IADD R3, R2, 0xA5F1
        LDM  R4, 0xF55C
        LDM  R7, 0xE874
        LDM  R1, 0xB9B2
        LDM  R5, 0x0
        JC   hz2
        LDM  R5, 0x77
hz2:
        STD  R5, 0xB03(R0)
        LDM  R1, 0x3A85
        CALL hz_add
        STD  R5, 0xB04(R0)
        LDM  R3, 0x900
        STD  R4, 0x0(R3)
        SWAP R3, R2
        ADD  R5, R5, R2
        ADD  R1, R4, R4
        NOT  R3
        STD  R3, 0xB05(R0)
        SHL  R3, 0x8
        LDM  R1, 0xD1D5
        NOP
        STD  R3, 0x18(R6)
        LDM  R5, 0xE750
        MOV  R7, R5
        STD  R7, 0xB06(R0)
        MOV  R3, R1
        SWAP R3, R7
        STD  R7, 0xB07(R0)
        STD  R3, 0xB08(R0)
        INC  R4
        LDD  R7, 0x0(R6)
        SUB  R3, R7, R4
        STD  R3, 0xB09(R0)
        LDM  R2, 0x1
        LDM  R7, 0x1A72
        AND  R3, R2, R7
        LDM  R5, 0x8944
        LDM  R4, 0xE7F0
        INT  1
        LDM  R3, 0x0
        JN   hz3
        LDM  R3, 0x77
hz3:
        STD  R3, 0xB0A(R0)
        LDM  R3, 0xFFFF
        MOV  R7, R3
        SETC
        MOV  R2, R1
        LDM  R5, 0xE922
        JC   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB0B(R0)
        LDM  R5, 0x7FFF
        LDM  R5, 0x6376
        SHL  R5, 0x14
        LDM  R3, 0xD740
        NOP
        LDM  R2, 0x0
        JZ   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB0C(R0)
        SHL  R2, 0x1D
        IADD R3, R4, 0x9ECB
        LDD  R3, 0x17(R6)
        PUSH R2
        POP  R1
        STD  R1, 0xB0D(R0)
        LDM  R4, 0x915
        NOP
        LDD  R5, 0xC(R4)
        STD  R5, 0xB0E(R0)
        LDD  R2, 0xA96(R0)
        IADD R4, R1, 0xE698
        ADD  R1, R5, R5
        ADD  R1, R7, R4
        STD  R5, 0xA(R2)
        LDM  R1, 0xE3
        IADD R7, R7, 0xB23A
        SWAP R1, R3
        STD  R3, 0xB0F(R0)
        STD  R1, 0xB10(R0)
        LDM  R4, 0x7FFF
        LDM  R1, 0x2210
        SHR  R4, 0xA
        LDM  R3, 0x5E2E
        LDM  R3, 0xDCAB
        JC   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB11(R0)
        PUSH R7
        POP  R1
        MOV  R4, R7
        IADD R7, R1, 0xAE37
        STD  R7, 0xB12(R0)
        ADD  R2, R2, R3
        LDM  R5, 0x1882
        NOP
        JN   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB13(R0)
        ADD  R2, R6, R0
        STD  R4, 0xE(R2)
        SUB  R3, R1, R5
        MOV  R2, R7
        NOP
        JN   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB14(R0)
        LDD  R5, 0xA8F(R0)
        IADD R3, R3, 0xE6FB
        LDM  R2, 0x83B8
        LDD  R1, 0xF(R6)
        SWAP R7, R5
        STD  R7, 0xB15(R0)
        STD  R5, 0xB16(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB17(R0)
        STD  R4, 0xB18(R0)
        SUB  R2, R7, R5
        NOP
        ADD  R3, R1, R2
        STD  R3, 0xB19(R0)
        SUB  R4, R5, R5
        OUT  R4
        ADD  R2, R6, R0
        LDD  R3, 0xA(R2)
        STD  R3, 0xB1A(R0)
        MOV  R1, R6
        LDD  R7, 0x17(R6)
        NOP
        NOP
        LDD  R4, 0x7(R1)
        STD  R4, 0xB1B(R0)
        LDM  R0, 0x6122
        ADD  R5, R0, R2
        LDM  R0, 0
        SWAP R5, R4
        STD  R4, 0xB1C(R0)
        STD  R5, 0xB1D(R0)
        SHR  R3, 0x12
        PUSH R3
        POP  R2
        STD  R2, 0xB1E(R0)
        SETC
        LDM  R1, 0x0
        JZ   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB1F(R0)
        SWAP R3, R1
        ADD  R7, R7, R7
        IADD R5, R3, 0xBEB3
        AND  R3, R2, R1
        STD  R3, 0xB20(R0)
        ADD  R2, R5, R3
        SUB  R3, R3, R2
        STD  R3, 0xB21(R0)
        MOV  R3, R6
        ADD  R2, R7, R7
        ADD  R1, R7, R1
        LDD  R4, 0x16(R6)
        STD  R5, 0x8(R3)
        SHL  R7, 0x8
        LDD  R2, 0x0(R6)
        LDD  R4, 0x19(R6)
        NOP
        MOV  R2, R7
        STD  R2, 0xB22(R0)
        LDM  R3, 0x5FEC
        LDD  R4, 0xA(R6)
        MOV  R4, R5
        LDD  R7, 0xD(R6)
        SWAP R3, R1
        STD  R1, 0xB23(R0)
        STD  R3, 0xB24(R0)
        IN   R1
        OUT  R1
        SUB  R7, R5, R5
        IADD R4, R5, 0x540
        OUT  R7
        NOT  R7
        MOV  R7, R3
        NOP
        NOP
        LDM  R2, 0x0
        JZ   hz10
        LDM  R2, 0x77
hz10:
        STD  R2, 0xB25(R0)
        IADD R4, R5, 0x163B
        LDM  R4, 0x1806
        LDM  R5, 0x0
        JN   hz11
        LDM  R5, 0x77
hz11:
        STD  R5, 0xB26(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB27(R0)
        ADD  R3, R7, R2
        SWAP R3, R1
        STD  R1, 0xB28(R0)
        STD  R3, 0xB29(R0)
        SUB  R4, R1, R5
        IADD R3, R2, 0x990
        SUB  R1, R4, R7
        STD  R1, 0xB2A(R0)
        LDM  R1, 0x66F5
        AND  R2, R5, R1
        STD  R2, 0xB2B(R0)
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
0x00000917
0x12D3385D
0x00000915
0x3540CE2A
0x00000912
0x4469B4A7
0x0000090B
0xF74691AE
0x00000907
0x2E403C24
0x00000926
0x02F3020D
0x0000093F
0xEE5BE543
0x00000913
0x248A0141
0x00000919
0x3D62F071
0x0000093C
0xCCD94E61
0x00000902
0x8F90D79E
0x0000091F
0x6457FB47
0x00000931
0x6BB5C410
0x00000904
0x2002CBC0
0x00000907
0xFA1F066A
0x00000929
0x3E3F59D6
