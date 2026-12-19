; ==========================================================================
; Program 383: Hazard matrix 23
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3FFFE8  R2=FFFFD7EF  R3=F0000000  R4=3FFFE7  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(9): FFFF45AB FFFF272B FFFF9A74 3FFFE8 FFFFD7EF F0000000 3FFFE7 0 0
;   instructions executed: 240
; ==========================================================================
; Hazard matrix 23
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF51A
        LDM  R2, 0x1163
        LDM  R3, 0x98EF
        LDM  R4, 0x9D4
        LDM  R5, 0xB1CC
        LDM  R7, 0x99EF
        SHR  R4, 0x15
        MOV  R2, R5
        NOP
        LDM  R1, 0x0
        JZ   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB00(R0)
        MOV  R3, R4
        PUSH R3
        POP  R7
        STD  R7, 0xB01(R0)
        SWAP R2, R1
        ADD  R3, R5, R4
        LDM  R2, 0x74FE
        IADD R5, R5, 0x93DF
        SHL  R1, 0x19
        STD  R1, 0xB02(R0)
        MOV  R2, R5
        MOV  R7, R5
        IADD R7, R7, 0x58C4
        OUT  R2
        ADD  R3, R1, R2
        LDM  R1, 0x0
        JZ   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB03(R0)
        SWAP R3, R5
        SUB  R2, R5, R2
        STD  R2, 0xB04(R0)
        IN   R3
        ADD  R2, R4, R7
        IADD R1, R1, 0x38B4
        STD  R4, 0xE(R3)
        SHL  R2, 0x1A
        NOP
        STD  R2, 0x20(R6)
        SHR  R4, 0x1C
        LDM  R5, 0xF95D
        LDD  R3, 0x16(R6)
        IADD R7, R2, 0xD76C
        SHR  R4, 0x1B
        STD  R4, 0xB05(R0)
        LDD  R4, 0xA8A(R0)
        IADD R7, R5, 0x2F9
        NOP
        LDD  R2, 0xD(R4)
        STD  R2, 0xB06(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB07(R0)
        SHL  R3, 0x9
        LDM  R2, 0x0
        JZ   hz3
        LDM  R2, 0x77
hz3:
        STD  R2, 0xB08(R0)
        SWAP R4, R2
        ADD  R4, R7, R4
        SUB  R1, R2, R7
        STD  R1, 0xB09(R0)
        NOT  R7
        ADD  R1, R3, R5
        IADD R2, R1, 0x6CA6
        ADD  R5, R2, R2
        AND  R3, R1, R7
        STD  R3, 0xB0A(R0)
        SHL  R3, 0xF
        MOV  R7, R1
        JN   hz4
        LDM  R4, 0x77
hz4:
        STD  R4, 0xB0B(R0)
        IADD R1, R3, 0x3EAC
        CMP  R7, R1
        LDM  R3, 0x0
        JZ   hz5
        LDM  R3, 0x1
hz5:
        STD  R3, 0xB0C(R0)
        SUB  R1, R4, R5
        NOP
        IADD R7, R5, 0x13
        MOV  R3, R7
        OUT  R1
        SWAP R3, R5
        LDD  R4, 0x1F(R6)
        ADD  R3, R7, R5
        STD  R3, 0xB0D(R0)
        MOV  R3, R6
        SWAP R3, R4
        IADD R5, R5, 0x2E9F
        LDD  R1, 0xB(R6)
        LDD  R2, 0xC(R6)
        STD  R5, 0x1(R4)
        IN   R4
        NOP
        NOP
        NOP
        STD  R5, 0x7(R4)
        MOV  R2, R6
        SWAP R7, R2
        LDM  R3, 0xC5BC
        ADD  R1, R5, R3
        LDD  R4, 0xD(R6)
        STD  R3, 0x8(R7)
        IADD R1, R6, 0x4
        IADD R7, R2, 0x9A74
        MOV  R5, R3
        STD  R2, 0x9(R1)
        PUSH R7
        LDM  R4, 0x4F15
        NOP
        POP  R5
        ADD  R4, R1, R3
        LDD  R1, 0x8(R6)
        LDD  R7, 0xC(R6)
        SUB  R2, R5, R2
        STD  R2, 0xB0E(R0)
        SWAP R2, R7
        OUT  R7
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0F(R0)
        MOV  R4, R6
        LDD  R5, 0xA(R4)
        STD  R5, 0xB10(R0)
        LDD  R1, 0xA85(R0)
        MOV  R4, R1
        STD  R4, 0xB11(R0)
        SHR  R1, 0x1C
        PUSH R1
        POP  R5
        STD  R5, 0xB12(R0)
        MOV  R5, R6
        IADD R2, R2, 0x5E44
        LDD  R7, 0x4(R5)
        STD  R7, 0xB13(R0)
        SUB  R2, R3, R1
        ADD  R3, R4, R3
        LDD  R4, 0xB(R6)
        NOP
        ADD  R4, R1, R2
        STD  R4, 0xB14(R0)
        NOT  R5
        MOV  R3, R5
        STD  R3, 0xB15(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB16(R0)
        STD  R4, 0xB17(R0)
        LDM  R2, 0x90A
        NOP
        NOP
        STD  R1, 0x0(R2)
        MOV  R1, R3
        MOV  R2, R5
        NOP
        STD  R1, 0x4(R6)
        LDD  R3, 0xA93(R0)
        SWAP R1, R3
        STD  R1, 0xB18(R0)
        STD  R3, 0xB19(R0)
        SHR  R7, 0xA
        NOP
        INT  0
        JN   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB1A(R0)
        PUSH R7
        MOV  R3, R7
        POP  R4
        LDM  R1, 0x6018
        STD  R4, 0x16(R6)
        NOT  R1
        MOV  R5, R2
        NOP
        AND  R7, R1, R5
        STD  R7, 0xB1B(R0)
        ADD  R7, R1, R2
        LDM  R7, 0xC0B1
        NOP
        JC   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB1C(R0)
        SWAP R4, R1
        NOP
        MOV  R2, R3
        SHR  R4, 0xA
        STD  R4, 0xB1D(R0)
        AND  R2, R3, R4
        MOV  R3, R5
        STD  R2, 0x20(R6)
        LDM  R3, 0x0
        MOV  R1, R3
        NOT  R3
        JZ   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB1E(R0)
        IADD R3, R7, 0xC828
        SHL  R3, 0x1C
        STD  R3, 0xB1F(R0)
        SWAP R2, R5
        NOP
        LDD  R7, 0x1D(R6)
        SHR  R5, 0x1B
        STD  R5, 0xB20(R0)
        SUB  R1, R4, R7
        INC  R1
        STD  R1, 0xB21(R0)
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
0x00000925
0xE5B091F9
0x00000913
0x83615074
0x0000090E
0x1A19314B
0x00000916
0x4F9ACD74
0x00000923
0x10DD577B
0x00000901
0xA01A6DDF
0x00000929
0xF09B2E8A
0x00000910
0x17C028DE
0x0000092B
0xE29C52F8
0x00000909
0x34DA1C22
0x0000093D
0x991A35F5
0x0000092F
0x6056CB35
0x00000916
0x234CBDCF
0x0000093A
0x548A7F0B
0x00000927
0x2C34DAEA
0x00000940
0x8E4C3DAC
