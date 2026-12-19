; ==========================================================================
; Program 404: Hazard matrix 44
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=4BC9  R3=0  R4=FFFF0000  R5=0  R6=900  R7=FFFF8000
;   SP=FFF  Flags(C N Z)=010  OUT(7): FFFFA645 0 4BC9 0 FFFF0000 0 FFFF8000
;   instructions executed: 297
; ==========================================================================
; Hazard matrix 44
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x49E1
        LDM  R2, 0x3510
        LDM  R3, 0xBC1E
        LDM  R4, 0xFB84
        LDM  R5, 0x5C38
        LDM  R7, 0x2334
        SWAP R4, R7
        AND  R1, R4, R5
        STD  R1, 0xB00(R0)
        INC  R5
        NOP
        LDD  R7, 0x12(R6)
        PUSH R5
        POP  R3
        STD  R3, 0xB01(R0)
        PUSH R6
        LDD  R3, 0x6(R6)
        POP  R4
        LDD  R7, 0x17(R6)
        LDM  R5, 0xC9C1
        LDD  R1, 0x2(R6)
        LDD  R5, 0xA(R4)
        STD  R5, 0xB02(R0)
        PUSH R6
        POP  R1
        NOP
        MOV  R3, R5
        STD  R7, 0x4(R1)
        IN   R7
        MOV  R3, R4
        STD  R3, 0xE(R7)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB03(R0)
        STD  R4, 0xB04(R0)
        MOV  R4, R6
        SWAP R4, R1
        STD  R5, 0x8(R1)
        IADD R4, R6, 0x33
        NOP
        LDD  R2, 0x5(R4)
        STD  R2, 0xB05(R0)
        SHL  R4, 0xD
        NOT  R4
        STD  R4, 0xB06(R0)
        LDM  R1, 0x1
        LDM  R7, 0x7521
        SETC
        NOP
        NOP
        JC   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB07(R0)
        MOV  R1, R4
        PUSH R1
        POP  R4
        STD  R4, 0xB08(R0)
        SHL  R7, 0x2
        ADD  R4, R7, R5
        STD  R4, 0xB09(R0)
        NOT  R7
        ADD  R1, R2, R1
        STD  R7, 0x26(R6)
        SHL  R3, 0x8
        INC  R3
        STD  R3, 0xB0A(R0)
        LDD  R4, 0xA97(R0)
        SHL  R4, 0x19
        STD  R4, 0xB0B(R0)
        LDD  R5, 0xA8B(R0)
        STD  R5, 0x1(R6)
        IN   R4
        LDD  R2, 0x1E(R6)
        LDD  R2, 0x0(R4)
        STD  R2, 0xB0C(R0)
        LDM  R5, 0x7FFF
        LDM  R1, 0xC10D
        ADD  R1, R5, R1
        MOV  R5, R3
        NOP
        INT  0
        LDM  R1, 0x0
        JN   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB0D(R0)
        LDM  R2, 0xC0B1
        SHR  R2, 0x17
        STD  R2, 0xB0E(R0)
        INC  R4
        LDM  R1, 0xEE07
        LDM  R2, 0xA0D
        ADD  R2, R3, R3
        SHR  R4, 0x15
        STD  R4, 0xB0F(R0)
        IADD R1, R6, 0x6
        LDD  R7, 0x3(R6)
        STD  R7, 0xA(R1)
        MOV  R3, R6
        MOV  R7, R1
        NOP
        LDD  R5, 0x1A(R6)
        LDD  R5, 0x8(R3)
        STD  R5, 0xB10(R0)
        SHR  R7, 0x4
        INT  0
        LDM  R7, 0x0
        JN   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB11(R0)
        IN   R3
        IADD R7, R4, 0x4FE3
        LDD  R5, 0x11(R6)
        LDD  R1, 0x3(R6)
        IADD R1, R3, 0x4C3D
        STD  R1, 0xB12(R0)
        LDM  R7, 0x3342
        ADD  R1, R1, R2
        IADD R2, R1, 0xFF16
        ADD  R1, R1, R2
        SUB  R2, R7, R3
        STD  R2, 0xB13(R0)
        SHR  R3, 0x15
        MOV  R1, R7
        MOV  R1, R4
        ADD  R7, R2, R5
        SHL  R3, 0xD
        STD  R3, 0xB14(R0)
        IN   R7
        LDM  R1, 0xAC76
        LDD  R2, 0x6(R6)
        LDM  R4, 0xA02F
        STD  R3, 0xE(R7)
        LDD  R3, 0xA9F(R0)
        SHL  R3, 0xF
        STD  R3, 0xB15(R0)
        ADD  R4, R6, R0
        STD  R3, 0xC(R4)
        PUSH R4
        IADD R4, R4, 0x2F6A
        POP  R3
        ADD  R2, R4, R7
        LDD  R5, 0x17(R6)
        LDM  R2, 0xDE35
        STD  R3, 0x38(R6)
        INC  R7
        MOV  R1, R7
        STD  R1, 0xB16(R0)
        INC  R7
        MOV  R1, R3
        LDM  R2, 0x0
        JN   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB17(R0)
        SWAP R7, R4
        ADD  R3, R5, R1
        PUSH R4
        POP  R1
        STD  R1, 0xB18(R0)
        MOV  R1, R6
        SWAP R1, R4
        ADD  R1, R2, R1
        IADD R1, R3, 0xB9D2
        LDD  R5, 0xF(R4)
        STD  R5, 0xB19(R0)
        LDD  R0, 0xA93(R0)
        LDD  R4, 0x18(R6)
        ADD  R3, R5, R0
        LDM  R0, 0
        NOP
        SHR  R3, 0xD
        STD  R3, 0xB1A(R0)
        LDM  R0, 0xF7D9
        ADD  R3, R0, R1
        LDM  R0, 0
        ADD  R2, R5, R5
        STD  R3, 0x3E(R6)
        LDD  R1, 0xA81(R0)
        MOV  R7, R5
        NOP
        ADD  R2, R3, R2
        SWAP R5, R1
        STD  R5, 0xB1B(R0)
        STD  R1, 0xB1C(R0)
        SUB  R5, R3, R1
        NOP
        MOV  R5, R7
        INT  0
        LDM  R4, 0x0
        JC   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB1D(R0)
        IADD R2, R1, 0xA645
        MOV  R5, R1
        IADD R1, R4, 0xB3BF
        IADD R3, R7, 0x90A4
        OUT  R2
        NOT  R1
        LDM  R2, 0x6E07
        PUSH R1
        POP  R2
        STD  R2, 0xB1E(R0)
        LDD  R5, 0xA93(R0)
        IADD R4, R1, 0xA545
        SWAP R1, R5
        STD  R1, 0xB1F(R0)
        STD  R5, 0xB20(R0)
        MOV  R5, R6
        LDD  R1, 0x6(R6)
        ADD  R7, R4, R3
        STD  R1, 0xD(R5)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB21(R0)
        STD  R4, 0xB22(R0)
        SWAP R3, R4
        LDM  R4, 0xDDA3
        LDD  R5, 0x7(R6)
        CMP  R7, R3
        LDM  R7, 0x0
        JZ   hz6
        LDM  R7, 0x1
hz6:
        STD  R7, 0xB23(R0)
        LDM  R4, 0x8000
        MOV  R7, R4
        ADD  R4, R4, R7
        INT  1
        LDM  R3, 0x0
        JC   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB24(R0)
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
0x0000091E
0x2CCAD87B
0x0000091B
0x771962BF
0x0000092B
0xC02B1D49
0x00000915
0x4B2B64B5
0x0000091B
0xFB48666A
0x00000926
0x9A8E23DB
0x0000092A
0x3CBECD95
0x00000936
0xE5CF6540
0x00000939
0x326115A6
0x00000932
0xD8AAB0AB
0x00000907
0x49311C38
0x00000920
0x758345E4
0x00000919
0xE380E9BD
0x0000090E
0xF3A7BF4C
0x00000901
0x718165CA
0x00000936
0x2A547442
