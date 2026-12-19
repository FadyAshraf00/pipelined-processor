; ==========================================================================
; Program 370: Hazard matrix 10
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=7FFF  R2=4F69  R3=77  R4=CD9E  R5=77  R6=900  R7=573809A0
;   SP=FFF  Flags(C N Z)=000  OUT(7): D2FFFFFF 7FFF 4F69 77 CD9E 77 573809A0
;   instructions executed: 289
; ==========================================================================
; Hazard matrix 10
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x533B
        LDM  R2, 0xB168
        LDM  R3, 0x2047
        LDM  R4, 0xC7DB
        LDM  R5, 0xB7AC
        LDM  R7, 0x9DBC
        SHL  R2, 0x15
        LDD  R3, 0x1F(R6)
        LDM  R4, 0x74B1
        NOP
        NOT  R2
        STD  R2, 0xB00(R0)
        SHR  R7, 0x4
        PUSH R7
        POP  R4
        STD  R4, 0xB01(R0)
        NOT  R5
        NOT  R5
        STD  R5, 0xB02(R0)
        CMP  R2, R4
        MOV  R1, R2
        LDM  R2, 0x8F9
        NOP
        JZ   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB03(R0)
        IADD R5, R6, 0x1
        LDM  R4, 0xCC8D
        LDM  R2, 0x786D
        LDD  R4, 0x3(R5)
        STD  R4, 0xB04(R0)
        IN   R2
        LDD  R4, 0xB(R6)
        LDD  R4, 0x0(R2)
        STD  R4, 0xB05(R0)
        LDD  R4, 0xA95(R0)
        MOV  R2, R1
        LDD  R3, 0x15(R6)
        IADD R1, R5, 0xB27
        SWAP R4, R7
        STD  R7, 0xB06(R0)
        STD  R4, 0xB07(R0)
        LDM  R3, 0x7FFF
        MOV  R3, R3
        AND  R5, R3, R3
        MOV  R3, R5
        LDM  R5, 0xA3C8
        JC   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB08(R0)
        MOV  R1, R6
        SWAP R7, R1
        STD  R4, 0x1(R7)
        NOT  R5
        CMP  R5, R2
        LDM  R1, 0x0
        JN   hz3
        LDM  R1, 0x1
hz3:
        STD  R1, 0xB09(R0)
        NOT  R5
        MOV  R7, R3
        SWAP R4, R5
        STD  R4, 0xB0A(R0)
        STD  R5, 0xB0B(R0)
        AND  R4, R2, R2
        MOV  R2, R3
        ADD  R3, R1, R5
        OUT  R4
        LDM  R1, 0x7527
        CALL hz_add
        STD  R5, 0xB0C(R0)
        LDM  R0, 0xAF94
        ADD  R1, R4, R3
        LDM  R1, 0x458C
        ADD  R2, R0, R4
        LDM  R0, 0
        IADD R3, R7, 0xCE28
        ADD  R1, R3, R5
        IADD R1, R1, 0xAD36
        AND  R3, R1, R2
        STD  R3, 0xB0D(R0)
        SWAP R3, R5
        ADD  R3, R2, R1
        NOP
        AND  R7, R5, R3
        STD  R7, 0xB0E(R0)
        LDM  R7, 0xFB5D
        NOP
        ADD  R2, R5, R4
        LDM  R1, 0x6CC
        CMP  R3, R7
        LDM  R3, 0x0
        JZ   hz4
        LDM  R3, 0x1
hz4:
        STD  R3, 0xB0F(R0)
        LDM  R2, 0x8000
        MOV  R5, R2
        INC  R2
        LDM  R4, 0x313B
        NOP
        LDM  R2, 0x0
        JC   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB10(R0)
        LDD  R5, 0xA89(R0)
        LDM  R3, 0x1F89
        SWAP R3, R5
        STD  R3, 0xB11(R0)
        STD  R5, 0xB12(R0)
        NOT  R7
        SHL  R7, 0x4
        STD  R7, 0xB13(R0)
        IADD R4, R3, 0x8EBB
        SHL  R4, 0x5
        STD  R4, 0xB14(R0)
        PUSH R2
        NOP
        POP  R5
        LDD  R1, 0x3(R6)
        LDD  R1, 0x18(R6)
        SWAP R5, R3
        STD  R3, 0xB15(R0)
        STD  R5, 0xB16(R0)
        IADD R1, R7, 0x9364
        ADD  R4, R4, R5
        LDM  R4, 0x9A96
        IADD R2, R2, 0xED7F
        SWAP R4, R1
        STD  R4, 0xB17(R0)
        STD  R1, 0xB18(R0)
        IADD R4, R5, 0x4BAB
        SWAP R5, R4
        STD  R5, 0xB19(R0)
        STD  R4, 0xB1A(R0)
        ADD  R5, R2, R3
        ADD  R7, R4, R7
        PUSH R5
        POP  R7
        STD  R7, 0xB1B(R0)
        ADD  R5, R6, R0
        LDD  R3, 0x7(R5)
        STD  R3, 0xB1C(R0)
        PUSH R7
        MOV  R3, R7
        POP  R5
        LDM  R1, 0x5B7
        LDD  R2, 0xE(R6)
        SUB  R7, R5, R3
        STD  R7, 0xB1D(R0)
        MOV  R3, R6
        LDD  R4, 0x1D(R6)
        MOV  R7, R4
        STD  R1, 0x0(R3)
        LDD  R1, 0xA8B(R0)
        INT  0
        SHL  R1, 0x1B
        STD  R1, 0xB1E(R0)
        MOV  R3, R6
        IADD R7, R2, 0xF027
        LDD  R7, 0x19(R6)
        STD  R5, 0xD(R3)
        PUSH R6
        POP  R3
        IADD R2, R2, 0x8C36
        IADD R2, R5, 0xB7A1
        LDD  R2, 0x1D(R6)
        LDD  R4, 0xA(R3)
        STD  R4, 0xB1F(R0)
        LDM  R3, 0x7FFF
        MOV  R2, R3
        SETC
        NOP
        NOP
        JZ   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB20(R0)
        MOV  R2, R6
        LDD  R5, 0x8(R2)
        STD  R5, 0xB21(R0)
        LDM  R1, 0x8000
        MOV  R2, R1
        AND  R5, R1, R2
        LDM  R5, 0x55CE
        LDM  R7, 0x0
        JN   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB22(R0)
        IADD R3, R6, 0x0
        IADD R7, R4, 0xA492
        ADD  R4, R2, R5
        LDD  R2, 0xF(R6)
        LDD  R7, 0xE(R3)
        STD  R7, 0xB23(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB24(R0)
        SHL  R4, 0x12
        MOV  R1, R3
        LDM  R5, 0xF2CA
        IADD R5, R1, 0x9932
        SWAP R4, R5
        STD  R5, 0xB25(R0)
        STD  R4, 0xB26(R0)
        SHL  R1, 0x14
        LDD  R3, 0x6(R6)
        NOP
        ADD  R4, R2, R5
        SWAP R7, R1
        STD  R7, 0xB27(R0)
        STD  R1, 0xB28(R0)
        SETC
        NOP
        MOV  R2, R7
        MOV  R7, R5
        LDM  R1, 0x0
        JN   hz8
        LDM  R1, 0x77
hz8:
        STD  R1, 0xB29(R0)
        MOV  R7, R2
        IADD R1, R4, 0x4503
        SUB  R2, R7, R4
        STD  R2, 0xB2A(R0)
        ADD  R2, R6, R0
        LDD  R7, 0x9(R2)
        STD  R7, 0xB2B(R0)
        LDM  R7, 0x7FFF
        MOV  R7, R7
        SUB  R2, R7, R7
        MOV  R2, R1
        NOP
        MOV  R5, R1
        LDM  R3, 0x0
        JN   hz9
        LDM  R3, 0x77
hz9:
        STD  R3, 0xB2C(R0)
        MOV  R2, R5
        AND  R1, R3, R2
        STD  R1, 0xB2D(R0)
        IN   R5
        LDD  R2, 0x1C(R6)
        ADD  R7, R4, R2
        ADD  R4, R5, R4
        STD  R4, 0xB2E(R0)
        SWAP R4, R7
        INT  1
        INC  R4
        STD  R4, 0xB2F(R0)
        LDM  R1, 0x7FFF
        LDM  R2, 0x4D9F
        ADD  R4, R1, R2
        NOP
        LDM  R2, 0x4F69
        JN   hz10
        LDM  R5, 0x77
hz10:
        STD  R5, 0xB30(R0)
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
0x00000929
0x5394457B
0x0000091E
0xC804CDB5
0x00000924
0x6340E441
0x00000934
0x90167CC7
0x00000928
0x4AF9EA96
0x0000092E
0x06FF01CF
0x00000914
0x3C0938BF
0x00000914
0xF41C79E2
0x00000904
0x2A05290C
0x0000091A
0xAB78214F
0x0000091F
0x9100F7AB
0x00000922
0x7905BC2C
0x00000930
0x11AD719F
0x0000093C
0xBA1DF0B9
0x00000923
0xFE712C46
0x00000915
0x5EFB3418
