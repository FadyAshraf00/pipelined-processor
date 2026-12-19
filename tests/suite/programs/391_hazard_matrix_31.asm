; ==========================================================================
; Program 391: Hazard matrix 31
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFA54D  R2=0  R3=5ADF  R4=900  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): 0 FFFFA54D 0 5ADF 900 0 0
;   instructions executed: 256
; ==========================================================================
; Hazard matrix 31
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBB9A
        LDM  R2, 0xE0B0
        LDM  R3, 0xE3BB
        LDM  R4, 0x846E
        LDM  R5, 0xC64
        LDM  R7, 0x9BAE
        INC  R1
        LDM  R4, 0x326A
        JC   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB00(R0)
        LDM  R4, 0x7FFF
        LDM  R5, 0x48E2
        IADD R3, R4, 0xBB47
        LDM  R7, 0x91E3
        NOP
        MOV  R4, R1
        JN   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB01(R0)
        LDM  R4, 0x1
        MOV  R3, R4
        SUB  R1, R4, R3
        JC   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB02(R0)
        LDM  R0, 0xD80A
        ADD  R7, R0, R2
        LDM  R0, 0
        SHL  R7, 0x1B
        STD  R7, 0xB03(R0)
        SWAP R1, R2
        MOV  R1, R5
        IADD R1, R2, 0xDF5
        STD  R1, 0xB04(R0)
        SHL  R7, 0xA
        NOP
        SHR  R7, 0x12
        STD  R7, 0xB05(R0)
        SHR  R7, 0x6
        IADD R2, R4, 0xFBA4
        PUSH R7
        POP  R4
        STD  R4, 0xB06(R0)
        INC  R1
        NOP
        SUB  R2, R1, R5
        STD  R2, 0xB07(R0)
        IN   R7
        PUSH R7
        POP  R1
        STD  R1, 0xB08(R0)
        SWAP R2, R3
        AND  R7, R2, R3
        STD  R7, 0xB09(R0)
        SETC
        LDM  R7, 0xC7D1
        LDM  R3, 0x0
        JC   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB0A(R0)
        IADD R5, R3, 0xFD42
        LDD  R1, 0x1F(R6)
        MOV  R4, R3
        LDD  R7, 0xC(R6)
        ADD  R7, R1, R5
        STD  R7, 0xB0B(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0C(R0)
        STD  R4, 0xB0D(R0)
        MOV  R3, R6
        SWAP R3, R4
        ADD  R3, R5, R2
        IADD R7, R7, 0x40B2
        LDD  R1, 0x7(R4)
        STD  R1, 0xB0E(R0)
        ADD  R7, R5, R4
        IADD R1, R7, 0xCD35
        STD  R1, 0xB0F(R0)
        AND  R7, R4, R4
        ADD  R5, R3, R5
        ADD  R4, R7, R4
        STD  R4, 0xB10(R0)
        LDM  R5, 0x7FFF
        LDM  R1, 0xFFC5
        NOT  R5
        INT  0
        LDM  R7, 0x0
        JN   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB11(R0)
        IADD R1, R7, 0x8EE
        LDD  R7, 0x15(R6)
        LDD  R3, 0x16(R6)
        MOV  R3, R4
        STD  R1, 0x2F(R6)
        MOV  R4, R6
        SWAP R4, R1
        LDD  R5, 0xF(R1)
        STD  R5, 0xB12(R0)
        LDM  R2, 0x920
        LDD  R4, 0xF(R2)
        STD  R4, 0xB13(R0)
        ADD  R5, R6, R0
        LDD  R3, 0xF(R5)
        STD  R3, 0xB14(R0)
        AND  R7, R4, R4
        IADD R2, R2, 0x3177
        NOP
        ADD  R5, R1, R4
        AND  R5, R7, R3
        STD  R5, 0xB15(R0)
        LDD  R7, 0xA89(R0)
        SWAP R5, R7
        STD  R5, 0xB16(R0)
        STD  R7, 0xB17(R0)
        MOV  R3, R5
        ADD  R5, R4, R5
        MOV  R5, R3
        STD  R5, 0xB18(R0)
        ADD  R5, R1, R3
        NOP
        NOP
        LDD  R1, 0x1(R6)
        AND  R1, R1, R5
        STD  R1, 0xB19(R0)
        ADD  R4, R2, R1
        MOV  R1, R4
        STD  R1, 0xB1A(R0)
        ADD  R2, R4, R3
        CMP  R5, R2
        LDM  R4, 0x0
        JZ   hz6
        LDM  R4, 0x1
hz6:
        STD  R4, 0xB1B(R0)
        LDD  R1, 0xA85(R0)
        LDD  R4, 0x1E(R6)
        MOV  R7, R2
        AND  R7, R1, R4
        STD  R7, 0xB1C(R0)
        LDM  R5, 0x0
        LDM  R1, 0xAEBF
        INC  R5
        NOP
        JC   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB1D(R0)
        MOV  R2, R6
        ADD  R7, R5, R1
        ADD  R5, R3, R4
        LDM  R4, 0xDDA1
        STD  R4, 0xD(R2)
        SWAP R5, R1
        PUSH R5
        POP  R2
        STD  R2, 0xB1E(R0)
        SUB  R5, R2, R7
        LDM  R2, 0x3696
        IADD R1, R4, 0x8220
        MOV  R3, R1
        STD  R5, 0x23(R6)
        LDM  R1, 0xECCB
        CALL hz_add
        STD  R5, 0xB1F(R0)
        SHL  R7, 0x11
        MOV  R1, R7
        MOV  R1, R4
        JN   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB20(R0)
        MOV  R2, R6
        LDD  R1, 0xD(R2)
        STD  R1, 0xB21(R0)
        ADD  R2, R6, R0
        STD  R3, 0xA(R2)
        LDD  R4, 0xA8F(R0)
        IADD R2, R7, 0xCD22
        LDD  R3, 0x14(R6)
        MOV  R2, R4
        STD  R2, 0xB22(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB23(R0)
        STD  R4, 0xB24(R0)
        IADD R2, R6, 0x24
        NOP
        IADD R5, R5, 0x498B
        STD  R1, 0xB(R2)
        PUSH R6
        MOV  R5, R2
        POP  R4
        MOV  R1, R7
        LDM  R3, 0x5BDF
        IADD R2, R7, 0x77B
        STD  R5, 0xE(R4)
        IN   R3
        MOV  R1, R5
        NOP
        ADD  R1, R3, R1
        STD  R1, 0xB25(R0)
        AND  R5, R7, R4
        LDD  R7, 0x8(R6)
        ADD  R4, R2, R3
        LDM  R4, 0x5ADF
        CMP  R7, R5
        LDM  R5, 0x0
        JZ   hz9
        LDM  R5, 0x1
hz9:
        STD  R5, 0xB26(R0)
        INC  R3
        MOV  R2, R7
        LDM  R1, 0xA54D
        SWAP R3, R4
        STD  R4, 0xB27(R0)
        STD  R3, 0xB28(R0)
        SHR  R2, 0x1D
        ADD  R1, R1, R5
        OUT  R2
        ADD  R4, R6, R0
        STD  R2, 0x1(R4)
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
0x00000919
0xE8B13CA1
0x00000906
0x0DEA180E
0x00000910
0x3A817190
0x00000900
0x74FADC0B
0x00000902
0x0F005D7E
0x0000090E
0xE84D25FC
0x0000091F
0x9022A79E
0x0000091A
0x28576381
0x0000092D
0x20FAE2FC
0x0000090D
0x910F77D7
0x00000905
0x7362C6CB
0x00000928
0x827FBA5F
0x0000090A
0xD9F53D01
0x0000093C
0x3FD06D37
0x00000930
0x7134ABD8
0x00000905
0xD4CEC506
