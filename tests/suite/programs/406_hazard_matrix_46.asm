; ==========================================================================
; Program 406: Hazard matrix 46
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFB1E3  R2=0  R3=1  R4=FFFF95A3  R5=FFFFB1E3  R6=900  R7=1
;   SP=FFF  Flags(C N Z)=010  OUT(9): 1F FFFFD367 5072 FFFFB1E3 0 1 FFFF95A3 FFFFB1E3 1
;   instructions executed: 289
; ==========================================================================
; Hazard matrix 46
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF2BC
        LDM  R2, 0xDB6C
        LDM  R3, 0x25C3
        LDM  R4, 0x11E0
        LDM  R5, 0xBB1A
        LDM  R7, 0xF34A
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB00(R0)
        STD  R4, 0xB01(R0)
        PUSH R4
        POP  R7
        IADD R5, R5, 0x1B2
        NOP
        ADD  R1, R2, R7
        STD  R1, 0xB02(R0)
        AND  R4, R5, R2
        ADD  R2, R7, R1
        AND  R1, R2, R4
        STD  R1, 0xB03(R0)
        IADD R5, R6, 0xC
        STD  R1, 0x8(R5)
        SHR  R2, 0x1B
        INT  0
        OUT  R2
        LDM  R1, 0x40A2
        CALL hz_add
        STD  R5, 0xB04(R0)
        LDM  R1, 0xD367
        ADD  R7, R3, R7
        LDM  R3, 0x472A
        OUT  R1
        LDM  R5, 0x7FFF
        MOV  R1, R5
        SHR  R5, 0x9
        NOP
        MOV  R1, R4
        INT  1
        LDM  R2, 0x0
        JZ   hz1
        LDM  R2, 0x77
hz1:
        STD  R2, 0xB05(R0)
        SHL  R4, 0x1A
        LDD  R3, 0x1E(R6)
        LDD  R7, 0x1A(R6)
        MOV  R3, R4
        STD  R3, 0xB06(R0)
        MOV  R5, R7
        SWAP R7, R5
        STD  R7, 0xB07(R0)
        STD  R5, 0xB08(R0)
        SHL  R4, 0x19
        NOP
        MOV  R3, R5
        CMP  R7, R4
        LDM  R5, 0x0
        JZ   hz2
        LDM  R5, 0x1
hz2:
        STD  R5, 0xB09(R0)
        LDM  R1, 0x913
        LDD  R3, 0x8(R6)
        STD  R5, 0x2(R1)
        SHR  R2, 0x5
        NOP
        LDM  R4, 0x3A25
        LDD  R5, 0x4(R6)
        MOV  R3, R2
        STD  R3, 0xB0A(R0)
        LDM  R4, 0x1
        LDM  R1, 0x5347
        INC  R4
        LDM  R7, 0x0
        JC   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB0B(R0)
        SUB  R7, R3, R2
        AND  R3, R1, R7
        STD  R3, 0xB0C(R0)
        SUB  R3, R1, R4
        LDM  R1, 0x6E6E
        LDM  R5, 0x93DA
        SUB  R7, R5, R3
        STD  R7, 0xB0D(R0)
        LDD  R1, 0xA90(R0)
        LDM  R4, 0xFF1D
        LDM  R4, 0xB9EC
        STD  R3, 0xD(R1)
        LDM  R7, 0xFFFF
        LDM  R4, 0x688B
        SETC
        LDM  R2, 0xF8E4
        MOV  R5, R4
        LDM  R3, 0xA9
        LDM  R7, 0x0
        JZ   hz4
        LDM  R7, 0x77
hz4:
        STD  R7, 0xB0E(R0)
        SHL  R1, 0xF
        STD  R1, 0x5(R6)
        LDD  R5, 0xA96(R0)
        NOP
        MOV  R7, R2
        MOV  R3, R2
        STD  R2, 0x5(R5)
        SHL  R3, 0x19
        MOV  R2, R4
        NOP
        PUSH R3
        POP  R2
        STD  R2, 0xB0F(R0)
        SUB  R5, R7, R3
        SWAP R5, R7
        STD  R7, 0xB10(R0)
        STD  R5, 0xB11(R0)
        MOV  R3, R6
        MOV  R4, R7
        MOV  R2, R7
        MOV  R7, R1
        STD  R7, 0x3(R3)
        LDM  R5, 0x8D40
        ADD  R4, R5, R1
        STD  R4, 0xB12(R0)
        MOV  R5, R7
        ADD  R2, R3, R1
        MOV  R4, R7
        NOP
        CMP  R7, R5
        LDM  R4, 0x0
        JC   hz5
        LDM  R4, 0x1
hz5:
        STD  R4, 0xB13(R0)
        ADD  R3, R7, R5
        ADD  R4, R7, R2
        LDD  R5, 0x1D(R6)
        NOP
        AND  R5, R3, R2
        STD  R5, 0xB14(R0)
        IADD R1, R7, 0xBF88
        LDM  R4, 0x89BD
        SUB  R2, R1, R7
        STD  R2, 0xB15(R0)
        LDD  R4, 0xA9C(R0)
        LDM  R2, 0x5071
        LDD  R7, 0x5(R4)
        STD  R7, 0xB16(R0)
        SWAP R4, R1
        MOV  R7, R5
        AND  R3, R4, R1
        STD  R3, 0xB17(R0)
        INC  R2
        LDM  R5, 0x1261
        NOP
        OUT  R2
        LDD  R0, 0xA85(R0)
        NOP
        ADD  R1, R7, R0
        LDM  R0, 0
        LDD  R4, 0x5(R6)
        LDM  R2, 0x6C7D
        NOT  R1
        STD  R1, 0xB18(R0)
        PUSH R3
        MOV  R7, R4
        MOV  R2, R7
        POP  R1
        STD  R1, 0x2C(R6)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB19(R0)
        STD  R4, 0xB1A(R0)
        MOV  R2, R6
        NOP
        NOP
        LDD  R5, 0xF(R2)
        STD  R5, 0xB1B(R0)
        IN   R7
        ADD  R2, R4, R1
        NOP
        LDM  R2, 0x1B91
        STD  R1, 0x5(R7)
        ADD  R1, R7, R3
        MOV  R5, R4
        ADD  R7, R3, R7
        IADD R3, R1, 0xBA6
        STD  R3, 0xB1C(R0)
        SWAP R2, R4
        CMP  R4, R2
        LDM  R1, 0x0
        JC   hz6
        LDM  R1, 0x1
hz6:
        STD  R1, 0xB1D(R0)
        SHL  R5, 0x1D
        LDM  R3, 0xF4C6
        ADD  R2, R3, R4
        ADD  R3, R3, R2
        MOV  R4, R5
        STD  R4, 0xB1E(R0)
        LDM  R2, 0xE68C
        ADD  R7, R5, R5
        MOV  R3, R4
        MOV  R1, R7
        NOT  R2
        STD  R2, 0xB1F(R0)
        SHR  R2, 0x15
        NOP
        LDM  R7, 0x8960
        NOT  R2
        STD  R2, 0xB20(R0)
        LDM  R1, 0x0
        LDM  R4, 0x95A3
        NOT  R1
        MOV  R2, R3
        MOV  R2, R3
        NOP
        LDM  R1, 0x0
        JN   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB21(R0)
        AND  R2, R1, R5
        NOP
        LDM  R7, 0x3C58
        LDM  R7, 0x3FAC
        CMP  R2, R4
        LDM  R3, 0x0
        JN   hz8
        LDM  R3, 0x1
hz8:
        STD  R3, 0xB22(R0)
        LDM  R2, 0x1
        MOV  R7, R2
        SHR  R2, 0x1D
        LDM  R1, 0x0
        JZ   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB23(R0)
        IN   R1
        SHL  R1, 0x14
        STD  R1, 0xB24(R0)
        LDM  R1, 0xB1E3
        CALL hz_add
        STD  R5, 0xB25(R0)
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
0x00000915
0x732ABDF2
0x00000901
0x1F31E9ED
0x00000907
0x12C25E06
0x00000908
0x87A962E8
0x00000929
0x0B8BD1A8
0x00000930
0x969B2946
0x0000091A
0x688FB219
0x0000092F
0x26C7F869
0x0000092F
0x87D1B6F3
0x0000093D
0xCA812F7D
0x0000090F
0x91DCB7E4
0x0000090B
0x5ACF163B
0x00000926
0xF1CFC2E8
0x00000920
0x63CCE847
0x00000929
0xC49138E7
0x00000932
0xF2EC851A
