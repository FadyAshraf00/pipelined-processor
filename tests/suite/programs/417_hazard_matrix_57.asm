; ==========================================================================
; Program 417: Hazard matrix 57
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=FFFFFFFF  R3=FFFFFFFF  R4=FFFF8F7C  R5=FFFF8F7B  R6=900  R7=54D8
;   SP=FFF  Flags(C N Z)=010  OUT(9): FFFF3832 12E8 24E5 0 FFFFFFFF FFFFFFFF FFFF8F7C FFFF8F7B 54D8
;   instructions executed: 299
; ==========================================================================
; Hazard matrix 57
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x4F8F
        LDM  R2, 0x210A
        LDM  R3, 0x9C19
        LDM  R4, 0x9664
        LDM  R5, 0x7816
        LDM  R7, 0x37AC
        SHL  R5, 0x4
        AND  R2, R3, R5
        STD  R2, 0xB00(R0)
        LDM  R5, 0x91A
        IADD R7, R2, 0x81D3
        ADD  R7, R3, R3
        STD  R7, 0x5(R5)
        LDD  R1, 0xA94(R0)
        LDD  R2, 0x7(R1)
        STD  R2, 0xB01(R0)
        LDM  R5, 0x938
        ADD  R2, R3, R2
        NOP
        LDD  R1, 0x2(R5)
        STD  R1, 0xB02(R0)
        SWAP R4, R7
        ADD  R7, R2, R3
        LDD  R1, 0x1C(R6)
        IADD R2, R2, 0x69E2
        OUT  R4
        LDM  R2, 0x8000
        LDM  R5, 0x6CC7
        SUB  R2, R2, R5
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB03(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB04(R0)
        LDM  R1, 0x12E8
        IADD R3, R3, 0x233D
        IADD R5, R4, 0xCBCA
        OUT  R1
        AND  R1, R5, R2
        ADD  R4, R3, R4
        NOP
        MOV  R2, R1
        STD  R2, 0xB05(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB06(R0)
        STD  R4, 0xB07(R0)
        NOT  R3
        LDM  R2, 0x783B
        ADD  R4, R3, R5
        STD  R4, 0xB08(R0)
        SWAP R2, R3
        ADD  R4, R4, R1
        LDM  R7, 0x825E
        SUB  R2, R4, R3
        STD  R2, 0xB09(R0)
        SWAP R7, R3
        SHL  R7, 0x1C
        STD  R7, 0xB0A(R0)
        SHL  R7, 0xE
        LDD  R4, 0x16(R6)
        NOP
        NOP
        AND  R1, R7, R3
        STD  R1, 0xB0B(R0)
        LDM  R2, 0xFFFF
        MOV  R4, R2
        SHL  R2, 0x18
        MOV  R7, R1
        LDM  R1, 0x77A3
        LDM  R3, 0xACFA
        LDM  R5, 0x0
        JN   hz2
        LDM  R5, 0x77
hz2:
        STD  R5, 0xB0C(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0D(R0)
        STD  R4, 0xB0E(R0)
        LDM  R5, 0x30C4
        IADD R7, R2, 0x5800
        IADD R2, R5, 0x6EEA
        STD  R2, 0xB0F(R0)
        LDD  R3, 0xA84(R0)
        NOP
        IADD R7, R4, 0x8761
        IADD R5, R4, 0x7AA2
        LDD  R2, 0x9(R3)
        STD  R2, 0xB10(R0)
        SHR  R7, 0x1
        LDM  R3, 0xC6EA
        LDM  R1, 0xB876
        IADD R1, R2, 0x1612
        STD  R7, 0x14(R6)
        LDM  R1, 0xED0
        CALL hz_add
        STD  R5, 0xB11(R0)
        LDM  R2, 0x24E5
        OUT  R2
        MOV  R2, R6
        ADD  R4, R1, R7
        LDD  R5, 0xB(R2)
        STD  R5, 0xB12(R0)
        IN   R7
        MOV  R5, R4
        LDD  R5, 0x6(R7)
        STD  R5, 0xB13(R0)
        INC  R5
        MOV  R4, R7
        MOV  R3, R5
        INT  1
        JN   hz3
        LDM  R2, 0x77
hz3:
        STD  R2, 0xB14(R0)
        LDM  R0, 0x9CE4
        NOP
        ADD  R2, R0, R1
        LDM  R0, 0
        NOP
        LDD  R3, 0x5(R6)
        SHL  R2, 0x11
        STD  R2, 0xB15(R0)
        INC  R5
        IADD R7, R2, 0x50AF
        MOV  R3, R2
        IADD R3, R4, 0xA716
        CMP  R7, R5
        LDM  R4, 0x0
        JC   hz4
        LDM  R4, 0x1
hz4:
        STD  R4, 0xB16(R0)
        ADD  R7, R1, R5
        ADD  R3, R1, R1
        ADD  R4, R7, R3
        STD  R4, 0xB17(R0)
        IADD R7, R1, 0xD3B9
        LDD  R1, 0x3(R6)
        AND  R3, R1, R7
        STD  R3, 0xB18(R0)
        LDM  R4, 0xC017
        NOP
        STD  R4, 0x20(R6)
        LDM  R1, 0x1
        LDM  R4, 0x501E
        SHR  R1, 0x1
        MOV  R7, R4
        LDM  R1, 0x0
        JZ   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB19(R0)
        SHR  R3, 0x1B
        LDD  R4, 0x13(R6)
        ADD  R1, R2, R7
        ADD  R5, R3, R2
        STD  R5, 0xB1A(R0)
        NOT  R5
        MOV  R3, R2
        SHL  R5, 0x14
        STD  R5, 0xB1B(R0)
        IADD R5, R2, 0x66B3
        NOP
        MOV  R1, R3
        MOV  R7, R5
        STD  R7, 0xB1C(R0)
        LDM  R5, 0x0
        MOV  R3, R5
        NOT  R5
        NOP
        JZ   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB1D(R0)
        LDM  R3, 0x0
        MOV  R1, R3
        CMP  R3, R1
        LDM  R5, 0x4861
        NOP
        JZ   hz7
        LDM  R2, 0x77
hz7:
        STD  R2, 0xB1E(R0)
        IADD R2, R5, 0xC334
        LDM  R5, 0x66A7
        MOV  R1, R5
        NOP
        LDM  R3, 0x0
        JN   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB1F(R0)
        SHL  R7, 0x8
        NOP
        NOT  R7
        STD  R7, 0xB20(R0)
        SWAP R4, R7
        STD  R4, 0x1(R6)
        SWAP R1, R4
        INT  1
        INC  R1
        STD  R1, 0xB21(R0)
        AND  R7, R4, R2
        LDD  R5, 0xC(R6)
        LDD  R5, 0x2(R6)
        ADD  R4, R4, R2
        SWAP R2, R7
        STD  R2, 0xB22(R0)
        STD  R7, 0xB23(R0)
        LDD  R4, 0xA8B(R0)
        LDD  R1, 0xA(R6)
        INC  R4
        STD  R4, 0xB24(R0)
        PUSH R1
        NOP
        POP  R2
        LDD  R7, 0x11(R6)
        NOP
        LDM  R4, 0xB255
        AND  R5, R5, R2
        STD  R5, 0xB25(R0)
        SUB  R1, R3, R7
        SHL  R1, 0x13
        STD  R1, 0xB26(R0)
        IADD R3, R6, 0x21
        MOV  R2, R7
        MOV  R1, R2
        LDD  R5, 0x1E(R6)
        STD  R5, 0x0(R3)
        LDM  R3, 0xFFFF
        LDM  R4, 0x8F7C
        ADD  R5, R3, R4
        NOP
        MOV  R2, R3
        LDM  R7, 0x54D8
        INT  1
        JC   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB27(R0)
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
0x53962730
0x00000931
0x24C96D09
0x0000090B
0x30C45B02
0x00000902
0x47B379E1
0x00000940
0xC13326CA
0x00000931
0xAA5B857D
0x00000914
0x855E6CF2
0x00000913
0x0166797C
0x00000909
0x70C79B29
0x0000093B
0xC5E4A30E
0x0000091D
0x3627FEAF
0x00000918
0xF7C484C5
0x00000914
0xAB55BC98
0x0000093C
0xFB07C8D0
0x00000914
0x48BA53FC
0x00000913
0xDD8C82A5
