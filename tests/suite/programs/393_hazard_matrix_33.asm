; ==========================================================================
; Program 393: Hazard matrix 33
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=C8268D87  R2=29A9  R3=77  R4=1BD4  R5=0  R6=900  R7=29A9
;   SP=FFF  Flags(C N Z)=010  OUT(7): CF4A C8268D87 29A9 77 1BD4 0 29A9
;   instructions executed: 286
; ==========================================================================
; Hazard matrix 33
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xE629
        LDM  R2, 0x763B
        LDM  R3, 0x64E2
        LDM  R4, 0x2CFD
        LDM  R5, 0xFEEC
        LDM  R7, 0xDE26
        LDD  R1, 0xA85(R0)
        CMP  R7, R1
        LDM  R4, 0x0
        JN   hz1
        LDM  R4, 0x1
hz1:
        STD  R4, 0xB00(R0)
        IADD R7, R3, 0xD764
        LDM  R2, 0xF0F5
        MOV  R5, R4
        IADD R4, R7, 0xB246
        STD  R4, 0xB01(R0)
        LDM  R2, 0x9F0B
        MOV  R4, R3
        LDD  R3, 0x19(R6)
        ADD  R1, R7, R4
        SHL  R2, 0x3
        STD  R2, 0xB02(R0)
        MOV  R3, R6
        LDD  R4, 0xA(R3)
        STD  R4, 0xB03(R0)
        LDM  R7, 0xFFFF
        LDM  R2, 0xB0EF
        SHR  R7, 0x1D
        LDM  R1, 0x0
        JN   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB04(R0)
        LDM  R4, 0x7FFF
        MOV  R7, R4
        AND  R2, R4, R7
        MOV  R5, R4
        JC   hz3
        LDM  R3, 0x77
hz3:
        STD  R3, 0xB05(R0)
        SWAP R1, R7
        NOP
        NOP
        SUB  R5, R1, R4
        STD  R5, 0xB06(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB07(R0)
        NOT  R7
        LDD  R3, 0xE(R6)
        MOV  R3, R2
        PUSH R7
        POP  R5
        STD  R5, 0xB08(R0)
        SWAP R4, R1
        LDM  R3, 0xC3CE
        SUB  R7, R2, R4
        STD  R7, 0xB09(R0)
        ADD  R1, R2, R2
        IADD R2, R4, 0x8E3F
        NOP
        SHR  R1, 0x1D
        STD  R1, 0xB0A(R0)
        LDM  R0, 0x81EE
        ADD  R2, R0, R5
        LDM  R0, 0
        AND  R3, R1, R2
        STD  R3, 0xB0B(R0)
        AND  R5, R1, R7
        MOV  R2, R7
        IADD R2, R1, 0xD315
        STD  R5, 0x32(R6)
        LDM  R1, 0x7FFF
        MOV  R4, R1
        CMP  R1, R4
        LDM  R3, 0xE2D2
        JZ   hz4
        LDM  R4, 0x77
hz4:
        STD  R4, 0xB0C(R0)
        LDD  R1, 0xA84(R0)
        STD  R4, 0xC(R1)
        LDM  R3, 0xFFFF
        MOV  R3, R3
        IADD R1, R3, 0xC78C
        INT  0
        LDM  R3, 0x0
        JN   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB0D(R0)
        NOT  R2
        MOV  R7, R4
        LDD  R3, 0xD(R6)
        AND  R4, R1, R2
        STD  R4, 0xB0E(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0F(R0)
        STD  R4, 0xB10(R0)
        AND  R7, R1, R4
        SUB  R5, R1, R7
        STD  R5, 0xB11(R0)
        LDM  R0, 0xF5D2
        NOP
        ADD  R3, R1, R1
        ADD  R4, R0, R1
        LDM  R0, 0
        ADD  R5, R3, R5
        ADD  R7, R7, R1
        IADD R7, R4, 0xB8DE
        STD  R7, 0xB12(R0)
        SHR  R7, 0x13
        LDD  R2, 0x0(R6)
        AND  R5, R7, R5
        STD  R5, 0xB13(R0)
        PUSH R3
        POP  R2
        LDD  R3, 0x10(R6)
        NOP
        ADD  R1, R5, R2
        STD  R1, 0xB14(R0)
        LDM  R1, 0x6B9A
        CALL hz_add
        STD  R5, 0xB15(R0)
        IN   R5
        ADD  R7, R2, R7
        LDM  R3, 0xBAE1
        MOV  R7, R1
        MOV  R7, R5
        STD  R7, 0xB16(R0)
        SETC
        MOV  R4, R5
        JZ   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB17(R0)
        IN   R3
        NOP
        IADD R5, R2, 0x1EEA
        SWAP R3, R5
        STD  R5, 0xB18(R0)
        STD  R3, 0xB19(R0)
        LDM  R7, 0xDBF0
        ADD  R5, R4, R1
        STD  R7, 0x10(R6)
        LDM  R3, 0x648F
        MOV  R5, R2
        IADD R7, R4, 0xD34
        NOP
        ADD  R1, R2, R3
        STD  R1, 0xB1A(R0)
        LDM  R3, 0x90A
        LDM  R4, 0x29AD
        STD  R5, 0x4(R3)
        SHR  R3, 0x10
        INT  1
        SHL  R3, 0x1
        STD  R3, 0xB1B(R0)
        ADD  R1, R4, R2
        IADD R4, R3, 0x78E5
        AND  R7, R4, R1
        STD  R7, 0xB1C(R0)
        NOT  R3
        IADD R5, R2, 0xF044
        MOV  R4, R1
        ADD  R1, R4, R3
        STD  R1, 0xB1D(R0)
        IN   R2
        LDM  R1, 0x80A6
        STD  R7, 0x5(R2)
        IADD R4, R6, 0x16
        STD  R5, 0x1(R4)
        LDM  R7, 0x921
        ADD  R5, R3, R3
        NOP
        MOV  R3, R5
        STD  R4, 0x0(R7)
        LDM  R5, 0x7F4A
        LDM  R3, 0x888A
        LDM  R3, 0x781F
        INC  R5
        STD  R5, 0xB1E(R0)
        IADD R4, R5, 0xE85A
        MOV  R1, R7
        IADD R1, R2, 0xCDD2
        ADD  R7, R7, R7
        MOV  R5, R4
        STD  R5, 0xB1F(R0)
        IN   R1
        LDD  R3, 0x6(R6)
        NOP
        ADD  R5, R7, R5
        AND  R2, R1, R2
        STD  R2, 0xB20(R0)
        ADD  R1, R4, R4
        OUT  R1
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB21(R0)
        STD  R4, 0xB22(R0)
        IADD R1, R7, 0xADB6
        SHL  R1, 0x1D
        STD  R1, 0xB23(R0)
        SHL  R7, 0x18
        MOV  R2, R3
        IADD R1, R1, 0x1D7
        ADD  R5, R3, R3
        SWAP R7, R5
        STD  R5, 0xB24(R0)
        STD  R7, 0xB25(R0)
        AND  R1, R5, R4
        LDM  R7, 0x7F66
        INT  0
        LDM  R3, 0x0
        JC   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB26(R0)
        SHL  R1, 0x14
        IADD R2, R4, 0xDD5
        LDM  R7, 0x62
        MOV  R7, R2
        ADD  R5, R3, R1
        STD  R5, 0xB27(R0)
        LDD  R1, 0xA93(R0)
        LDD  R5, 0x1D(R6)
        NOP
        INC  R1
        STD  R1, 0xB28(R0)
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
0x0000091B
0x6FCE90E8
0x0000091C
0x36939B26
0x0000090D
0x8C8E09D1
0x00000900
0xA2A248C8
0x00000922
0x6AD2DBB4
0x00000930
0xB485DA18
0x00000908
0x0F8CAF62
0x0000090A
0xBEDC3F2E
0x0000092F
0xFC0FD66A
0x0000093E
0xC8268D86
0x00000900
0x68035269
0x00000939
0xF34F4A2A
0x0000091B
0x755B30A7
0x00000910
0x8D3E0486
0x00000934
0x21A2CC6D
0x0000092B
0xBBB4FD24
