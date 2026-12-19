; ==========================================================================
; Program 411: Hazard matrix 51
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=1DB1  R3=79DB  R4=1A000000  R5=0  R6=900  R7=9A0
;   SP=FFF  Flags(C N Z)=000  OUT(8): 1A000000 9A0 0 1DB1 79DB 1A000000 0 9A0
;   instructions executed: 263
; ==========================================================================
; Hazard matrix 51
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x9881
        LDM  R2, 0xE5F4
        LDM  R3, 0xB043
        LDM  R4, 0xE031
        LDM  R5, 0xB0AE
        LDM  R7, 0x63AC
        INC  R1
        SWAP R1, R2
        STD  R2, 0xB00(R0)
        STD  R1, 0xB01(R0)
        SETC
        MOV  R5, R1
        NOP
        INT  1
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB02(R0)
        IADD R1, R6, 0x40
        LDM  R4, 0x2D74
        MOV  R5, R2
        NOP
        STD  R2, 0x5(R1)
        ADD  R3, R6, R0
        NOP
        LDD  R7, 0xA(R3)
        STD  R7, 0xB03(R0)
        SHL  R5, 0x19
        LDM  R3, 0x7C06
        SHR  R5, 0x1
        STD  R5, 0xB04(R0)
        PUSH R4
        ADD  R5, R3, R3
        MOV  R1, R5
        POP  R7
        NOP
        CMP  R7, R4
        LDM  R2, 0x0
        JZ   hz2
        LDM  R2, 0x1
hz2:
        STD  R2, 0xB05(R0)
        CMP  R1, R4
        LDM  R2, 0x9C11
        LDM  R1, 0x6AF3
        MOV  R1, R2
        LDM  R5, 0x0
        JN   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB06(R0)
        ADD  R2, R3, R4
        LDD  R1, 0xB(R6)
        AND  R5, R7, R2
        STD  R5, 0xB07(R0)
        AND  R7, R4, R1
        MOV  R3, R2
        SUB  R5, R7, R1
        STD  R5, 0xB08(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB09(R0)
        SUB  R2, R3, R7
        JN   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB0A(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0B(R0)
        STD  R4, 0xB0C(R0)
        LDM  R1, 0x97BE
        CALL hz_add
        STD  R5, 0xB0D(R0)
        MOV  R1, R6
        SWAP R1, R3
        MOV  R4, R1
        ADD  R4, R1, R1
        STD  R7, 0x3(R3)
        IN   R5
        IADD R4, R2, 0xE33C
        AND  R7, R5, R3
        STD  R7, 0xB0E(R0)
        LDD  R3, 0xA9F(R0)
        ADD  R7, R7, R2
        SUB  R1, R1, R3
        STD  R1, 0xB0F(R0)
        LDM  R3, 0xA7A1
        LDM  R5, 0xF8A9
        AND  R7, R3, R5
        STD  R7, 0xB10(R0)
        IADD R4, R5, 0x8E6F
        NOP
        LDM  R7, 0x0
        JZ   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB11(R0)
        NOT  R5
        LDD  R4, 0x0(R6)
        ADD  R1, R7, R4
        STD  R5, 0x10(R6)
        IADD R2, R5, 0xBEB0
        LDM  R5, 0xCBB0
        LDM  R4, 0x54B3
        NOP
        CMP  R2, R1
        LDM  R5, 0x0
        JC   hz6
        LDM  R5, 0x1
hz6:
        STD  R5, 0xB12(R0)
        LDM  R1, 0x1
        MOV  R2, R1
        AND  R1, R1, R2
        LDM  R5, 0xA6EC
        LDM  R1, 0x0
        JC   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB13(R0)
        SHL  R7, 0x7
        MOV  R5, R1
        NOT  R7
        STD  R7, 0xB14(R0)
        LDD  R2, 0xA8C(R0)
        LDD  R7, 0x1D(R6)
        ADD  R5, R4, R1
        LDM  R4, 0x586B
        LDD  R5, 0x7(R2)
        STD  R5, 0xB15(R0)
        ADD  R3, R6, R0
        LDD  R4, 0x1B(R6)
        ADD  R4, R2, R4
        MOV  R5, R7
        STD  R1, 0xC(R3)
        IADD R1, R3, 0xF62A
        ADD  R4, R2, R7
        SWAP R7, R1
        STD  R7, 0xB16(R0)
        STD  R1, 0xB17(R0)
        LDM  R5, 0x935
        LDM  R7, 0x783F
        IADD R4, R7, 0xE81C
        NOP
        STD  R2, 0xC(R5)
        ADD  R2, R6, R0
        MOV  R5, R3
        IADD R4, R3, 0xC79F
        STD  R7, 0x6(R2)
        AND  R5, R3, R4
        ADD  R3, R4, R5
        STD  R3, 0xB18(R0)
        LDM  R1, 0x3949
        CALL hz_add
        STD  R5, 0xB19(R0)
        LDM  R1, 0x1
        MOV  R1, R1
        SETC
        NOP
        JN   hz8
        LDM  R4, 0x77
hz8:
        STD  R4, 0xB1A(R0)
        AND  R5, R3, R5
        LDM  R4, 0xBCBC
        LDM  R4, 0xB58B
        LDM  R3, 0x0
        JC   hz9
        LDM  R3, 0x77
hz9:
        STD  R3, 0xB1B(R0)
        SHL  R2, 0x18
        MOV  R4, R3
        LDM  R3, 0x899C
        LDM  R4, 0xC859
        LDM  R7, 0x0
        JN   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB1C(R0)
        SUB  R7, R2, R4
        LDM  R2, 0xDF8F
        NOP
        JN   hz11
        LDM  R5, 0x77
hz11:
        STD  R5, 0xB1D(R0)
        LDM  R7, 0x91A
        LDD  R5, 0x4(R7)
        STD  R5, 0xB1E(R0)
        SWAP R2, R4
        ADD  R1, R3, R5
        SWAP R4, R3
        STD  R3, 0xB1F(R0)
        STD  R4, 0xB20(R0)
        SWAP R7, R5
        LDD  R2, 0x1A(R6)
        NOP
        IADD R4, R4, 0xA3C
        PUSH R5
        POP  R2
        STD  R2, 0xB21(R0)
        ADD  R3, R1, R7
        AND  R5, R3, R7
        STD  R5, 0xB22(R0)
        LDM  R0, 0xDF0D
        ADD  R4, R1, R0
        LDM  R0, 0
        LDD  R1, 0x17(R6)
        MOV  R5, R7
        ADD  R1, R3, R3
        NOT  R4
        STD  R4, 0xB23(R0)
        ADD  R4, R2, R2
        AND  R7, R4, R1
        STD  R7, 0xB24(R0)
        IADD R2, R6, 0x25
        MOV  R7, R3
        LDD  R1, 0x0(R2)
        STD  R1, 0xB25(R0)
        LDM  R2, 0xCAD5
        SHL  R2, 0x1B
        STD  R2, 0xB26(R0)
        PUSH R6
        POP  R3
        STD  R1, 0x4(R3)
        SHL  R4, 0x17
        NOP
        LDD  R7, 0x15(R6)
        OUT  R4
        LDM  R3, 0xFFFF
        LDM  R2, 0x1DB1
        SETC
        LDM  R3, 0x0
        JZ   hz12
        LDM  R3, 0x77
hz12:
        STD  R3, 0xB27(R0)
        IN   R7
        IADD R3, R2, 0x5C2A
        OUT  R7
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
0x00000937
0x2216F198
0x0000091F
0x79888191
0x00000909
0xD3B58C27
0x0000091B
0x40B07D82
0x00000903
0xBD5B613C
0x0000093A
0x65A618E4
0x00000905
0xD7C525E6
0x0000091E
0xD7B6F304
0x00000900
0x6B53BA56
0x00000926
0x93535D27
0x0000091C
0xD2C9B5EA
0x00000900
0x1CAF30BA
0x00000918
0xB1808060
0x00000921
0x91BDE157
0x0000091D
0x248A692D
0x00000937
0xEF9D6AEF
