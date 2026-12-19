; ==========================================================================
; Program 361: Hazard matrix 1
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=20F01004  R2=0  R3=20AEBFFA  R4=41500A  R5=A8F13C1D  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=101  OUT(7): 12AD 20F01004 0 20AEBFFA 41500A A8F13C1D 0
;   instructions executed: 299
; ==========================================================================
; Hazard matrix 1
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x5E88
        LDM  R2, 0xD1C5
        LDM  R3, 0x989E
        LDM  R4, 0x612E
        LDM  R5, 0x40B3
        LDM  R7, 0x61FE
        SWAP R2, R1
        IADD R1, R4, 0xB306
        LDD  R4, 0x19(R6)
        STD  R2, 0x31(R6)
        SETC
        LDM  R7, 0x407D
        INT  1
        LDM  R5, 0x0
        JC   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB00(R0)
        LDM  R3, 0x903
        LDM  R2, 0x849D
        NOP
        LDD  R5, 0x8(R3)
        STD  R5, 0xB01(R0)
        MOV  R1, R6
        ADD  R4, R4, R2
        IADD R7, R5, 0x2BAF
        ADD  R4, R7, R2
        STD  R5, 0x2(R1)
        LDM  R4, 0x0
        LDM  R4, 0x8BD6
        ADD  R7, R4, R4
        NOP
        MOV  R3, R2
        INT  0
        LDM  R4, 0x0
        JC   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB02(R0)
        MOV  R4, R6
        STD  R5, 0x8(R4)
        NOT  R4
        INC  R4
        STD  R4, 0xB03(R0)
        PUSH R2
        MOV  R2, R3
        LDD  R4, 0x1B(R6)
        POP  R1
        MOV  R7, R5
        MOV  R5, R7
        NOT  R1
        STD  R1, 0xB04(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB05(R0)
        STD  R4, 0xB06(R0)
        ADD  R2, R7, R7
        NOP
        AND  R7, R2, R7
        STD  R7, 0xB07(R0)
        LDM  R0, 0x984E
        LDD  R7, 0xF(R6)
        ADD  R1, R0, R3
        LDM  R0, 0
        LDM  R5, 0x9855
        LDM  R5, 0xF185
        LDD  R3, 0xF(R6)
        SHL  R1, 0x8
        STD  R1, 0xB08(R0)
        LDD  R4, 0xA91(R0)
        SWAP R4, R5
        STD  R5, 0xB09(R0)
        STD  R4, 0xB0A(R0)
        SUB  R3, R4, R4
        INC  R3
        STD  R3, 0xB0B(R0)
        MOV  R3, R4
        ADD  R7, R4, R7
        LDD  R5, 0x10(R6)
        ADD  R7, R1, R7
        SHR  R3, 0xD
        STD  R3, 0xB0C(R0)
        IN   R1
        IADD R5, R3, 0x3F74
        SUB  R3, R5, R1
        STD  R3, 0xB0D(R0)
        IADD R4, R7, 0x96D9
        IADD R3, R5, 0xAFC5
        MOV  R1, R5
        LDD  R5, 0x1A(R6)
        PUSH R4
        POP  R7
        STD  R7, 0xB0E(R0)
        LDM  R3, 0x1
        LDM  R1, 0x24A2
        INC  R3
        NOP
        LDM  R2, 0x9F55
        JC   hz3
        LDM  R3, 0x77
hz3:
        STD  R3, 0xB0F(R0)
        LDM  R0, 0xCDE5
        ADD  R3, R5, R0
        LDM  R0, 0
        LDM  R2, 0x3B3C
        NOP
        SHL  R3, 0x18
        STD  R3, 0xB10(R0)
        SUB  R7, R4, R2
        IADD R1, R3, 0x2AA7
        LDD  R2, 0x13(R6)
        STD  R7, 0x10(R6)
        LDM  R2, 0x1
        LDM  R7, 0x9777
        IADD R3, R2, 0x5729
        LDM  R4, 0xDED8
        LDM  R5, 0xCDB5
        INT  1
        LDM  R1, 0x0
        JC   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB11(R0)
        MOV  R2, R5
        LDD  R1, 0x10(R6)
        ADD  R3, R3, R5
        SWAP R5, R2
        STD  R5, 0xB12(R0)
        STD  R2, 0xB13(R0)
        SHL  R1, 0x17
        ADD  R3, R2, R3
        ADD  R7, R7, R5
        IADD R4, R5, 0x1E0E
        ADD  R5, R5, R1
        STD  R5, 0xB14(R0)
        IADD R1, R6, 0x19
        ADD  R2, R7, R2
        STD  R2, 0xC(R1)
        IADD R1, R6, 0xD
        MOV  R5, R3
        IADD R7, R4, 0xEB53
        STD  R5, 0x5(R1)
        LDM  R5, 0x0
        MOV  R7, R5
        NOT  R5
        LDM  R2, 0x9AAD
        LDM  R7, 0x0
        JN   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB15(R0)
        IN   R5
        ADD  R2, R2, R3
        MOV  R7, R2
        ADD  R4, R5, R7
        STD  R4, 0xB16(R0)
        LDM  R0, 0xFFF
        ADD  R2, R0, R7
        LDM  R0, 0
        LDM  R5, 0x666
        IADD R4, R5, 0x8DEF
        MOV  R5, R2
        STD  R5, 0xB17(R0)
        IN   R7
        NOP
        NOP
        STD  R5, 0xF(R7)
        INC  R2
        SWAP R4, R2
        STD  R4, 0xB18(R0)
        STD  R2, 0xB19(R0)
        MOV  R5, R1
        ADD  R7, R1, R2
        IADD R2, R1, 0xB432
        LDD  R3, 0xB(R6)
        STD  R5, 0x2(R6)
        PUSH R6
        POP  R4
        IADD R3, R1, 0xE311
        ADD  R7, R1, R1
        LDD  R3, 0x8(R6)
        STD  R5, 0x5(R4)
        IADD R2, R2, 0x1833
        NOP
        LDM  R3, 0xC168
        JC   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB1A(R0)
        IN   R7
        MOV  R3, R7
        STD  R3, 0xB1B(R0)
        ADD  R4, R3, R1
        LDD  R1, 0x2(R6)
        NOP
        LDD  R3, 0x2(R6)
        OUT  R4
        PUSH R4
        POP  R2
        NOP
        MOV  R1, R3
        SHL  R2, 0x13
        STD  R2, 0xB1C(R0)
        MOV  R2, R6
        IADD R4, R1, 0x872E
        LDM  R5, 0x8938
        STD  R7, 0x9(R2)
        NOT  R4
        LDD  R1, 0x6(R6)
        STD  R4, 0x28(R6)
        AND  R2, R4, R1
        IADD R7, R4, 0xD017
        LDM  R4, 0xAD89
        CMP  R2, R3
        LDM  R2, 0x0
        JN   hz7
        LDM  R2, 0x1
hz7:
        STD  R2, 0xB1D(R0)
        LDD  R7, 0xA81(R0)
        NOP
        LDM  R3, 0x9C7B
        MOV  R2, R5
        SWAP R1, R7
        STD  R1, 0xB1E(R0)
        STD  R7, 0xB1F(R0)
        IADD R2, R1, 0x4EA2
        ADD  R7, R1, R3
        IADD R1, R2, 0xECD
        STD  R1, 0xB20(R0)
        IADD R1, R3, 0x4698
        NOP
        JZ   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB21(R0)
        LDD  R5, 0xA8F(R0)
        LDD  R4, 0x11(R6)
        ADD  R2, R7, R3
        IADD R2, R5, 0x1532
        STD  R2, 0xB22(R0)
        LDD  R3, 0xA95(R0)
        NOP
        AND  R1, R3, R5
        STD  R1, 0xB23(R0)
        AND  R4, R7, R2
        ADD  R3, R5, R5
        LDM  R3, 0x35A7
        LDD  R2, 0x1(R6)
        SUB  R3, R1, R4
        STD  R3, 0xB24(R0)
        PUSH R3
        POP  R7
        ADD  R2, R3, R1
        LDD  R2, 0xD(R6)
        SHR  R7, 0x1E
        STD  R7, 0xB25(R0)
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
0x0000092A
0x5050379F
0x00000913
0x4256CB45
0x0000090A
0xB9DAF82F
0x00000927
0x42B2FC57
0x00000917
0xD77F115E
0x00000904
0xB7EBA9A5
0x00000916
0x7DC37707
0x00000931
0xA8F13C1D
0x0000091E
0x65478B2E
0x00000940
0x1D6C0E0A
0x00000904
0x67F693C6
0x0000092E
0x161FEBBF
0x00000917
0xE7168D24
0x00000916
0xD5A63551
0x00000933
0x1028ACFC
0x00000935
0xA8CE9BF8
