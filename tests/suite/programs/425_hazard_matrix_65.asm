; ==========================================================================
; Program 425: Hazard matrix 65
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=12CFB  R2=4750  R3=77  R4=4750  R5=4750  R6=900  R7=4750
;   SP=FFF  Flags(C N Z)=000  OUT(8): 34000000 10082 12CFB 4750 77 4750 4750 4750
;   instructions executed: 305
; ==========================================================================
; Hazard matrix 65
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x8982
        LDM  R2, 0x8302
        LDM  R3, 0x888D
        LDM  R4, 0xF2E8
        LDM  R5, 0x68A7
        LDM  R7, 0x4725
        SHL  R3, 0x1A
        INT  1
        OUT  R3
        NOT  R3
        ADD  R2, R4, R1
        LDD  R4, 0xB(R6)
        MOV  R4, R1
        AND  R4, R2, R3
        STD  R4, 0xB00(R0)
        MOV  R5, R1
        NOP
        ADD  R2, R4, R1
        LDM  R2, 0x10CC
        SWAP R1, R5
        STD  R1, 0xB01(R0)
        STD  R5, 0xB02(R0)
        MOV  R7, R6
        IADD R5, R1, 0xF2E8
        ADD  R1, R2, R2
        STD  R5, 0x3(R7)
        LDM  R2, 0xEC0A
        LDD  R1, 0xF(R6)
        ADD  R7, R4, R3
        LDD  R4, 0x2(R6)
        SUB  R5, R3, R2
        STD  R5, 0xB03(R0)
        NOT  R5
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB04(R0)
        ADD  R2, R6, R0
        MOV  R5, R3
        LDD  R4, 0x3(R2)
        STD  R4, 0xB05(R0)
        LDM  R5, 0x93D
        LDM  R3, 0xE72
        LDD  R7, 0x7(R5)
        STD  R7, 0xB06(R0)
        LDD  R4, 0xA8C(R0)
        LDM  R7, 0xB7C2
        IADD R2, R2, 0x93D1
        MOV  R3, R5
        STD  R1, 0x5(R4)
        INC  R7
        MOV  R3, R2
        MOV  R1, R3
        NOP
        AND  R3, R4, R7
        STD  R3, 0xB07(R0)
        LDD  R5, 0xA97(R0)
        INC  R5
        STD  R5, 0xB08(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB09(R0)
        PUSH R1
        NOP
        MOV  R1, R5
        POP  R3
        PUSH R3
        POP  R2
        STD  R2, 0xB0A(R0)
        ADD  R5, R2, R3
        MOV  R3, R1
        MOV  R3, R1
        IADD R4, R3, 0x6A9B
        MOV  R2, R5
        STD  R2, 0xB0B(R0)
        SHL  R5, 0x1A
        LDD  R7, 0x3(R6)
        ADD  R7, R7, R4
        MOV  R3, R5
        STD  R3, 0xB0C(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0D(R0)
        LDM  R1, 0x589C
        MOV  R5, R3
        LDM  R4, 0x2325
        IADD R7, R1, 0xBE76
        STD  R7, 0xB0E(R0)
        LDM  R7, 0x8000
        LDM  R4, 0x5EF
        ADD  R3, R7, R4
        NOP
        LDM  R1, 0x6C34
        NOP
        INT  0
        JC   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB0F(R0)
        LDM  R2, 0x8000
        LDM  R3, 0x904
        SUB  R1, R2, R3
        JC   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB10(R0)
        LDM  R3, 0xB795
        ADD  R2, R3, R1
        STD  R2, 0xB11(R0)
        LDM  R1, 0x0
        MOV  R5, R1
        ADD  R5, R1, R5
        MOV  R2, R1
        LDM  R1, 0x1177
        LDM  R1, 0xC298
        LDM  R5, 0x0
        JZ   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB12(R0)
        IADD R2, R1, 0x7C8
        INT  1
        LDM  R1, 0x0
        JN   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB13(R0)
        LDM  R7, 0x1
        MOV  R1, R7
        SETC
        MOV  R2, R3
        JZ   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB14(R0)
        PUSH R6
        MOV  R2, R3
        MOV  R2, R5
        POP  R1
        IADD R4, R4, 0x2DEC
        IADD R5, R7, 0xFBE3
        IADD R2, R7, 0xE2D
        STD  R5, 0x8(R1)
        ADD  R5, R3, R1
        LDM  R2, 0x66D2
        IADD R4, R3, 0x3994
        SWAP R5, R4
        STD  R4, 0xB15(R0)
        STD  R5, 0xB16(R0)
        PUSH R7
        POP  R1
        ADD  R2, R5, R5
        LDD  R2, 0x2(R6)
        MOV  R7, R1
        STD  R7, 0xB17(R0)
        SWAP R2, R7
        IADD R5, R1, 0xCD51
        ADD  R4, R5, R7
        STD  R4, 0xB18(R0)
        SHR  R2, 0x4
        JC   hz7
        LDM  R2, 0x77
hz7:
        STD  R2, 0xB19(R0)
        SHR  R5, 0x6
        NOP
        LDM  R7, 0xDEFE
        LDM  R7, 0xC3A
        SUB  R7, R3, R5
        STD  R7, 0xB1A(R0)
        MOV  R1, R2
        CMP  R1, R5
        LDM  R4, 0x0
        JN   hz8
        LDM  R4, 0x1
hz8:
        STD  R4, 0xB1B(R0)
        SWAP R7, R1
        LDM  R2, 0xF57A
        NOP
        LDD  R7, 0x7(R6)
        SHL  R1, 0xA
        STD  R1, 0xB1C(R0)
        LDM  R5, 0x0
        MOV  R7, R5
        CMP  R5, R7
        MOV  R1, R5
        JC   hz9
        LDM  R4, 0x77
hz9:
        STD  R4, 0xB1D(R0)
        MOV  R7, R6
        SWAP R2, R7
        IADD R5, R4, 0x25C8
        NOP
        IADD R4, R1, 0x477F
        STD  R4, 0x5(R2)
        IADD R5, R2, 0x5ED3
        IADD R2, R1, 0x8282
        SWAP R5, R3
        STD  R3, 0xB1E(R0)
        STD  R5, 0xB1F(R0)
        LDM  R7, 0xCC29
        ADD  R4, R4, R4
        SUB  R5, R7, R3
        STD  R5, 0xB20(R0)
        INC  R1
        NOP
        NOT  R1
        STD  R1, 0xB21(R0)
        IN   R7
        NOP
        NOP
        MOV  R5, R4
        SWAP R5, R7
        STD  R5, 0xB22(R0)
        STD  R7, 0xB23(R0)
        SUB  R5, R2, R7
        NOP
        LDM  R3, 0x0
        JC   hz10
        LDM  R3, 0x77
hz10:
        STD  R3, 0xB24(R0)
        IADD R7, R5, 0xA36B
        IADD R4, R1, 0xC3EC
        SWAP R5, R7
        STD  R5, 0xB25(R0)
        STD  R7, 0xB26(R0)
        SUB  R1, R4, R5
        LDM  R4, 0x2932
        MOV  R7, R2
        MOV  R5, R7
        AND  R7, R7, R1
        STD  R7, 0xB27(R0)
        CMP  R3, R4
        LDM  R7, 0xC551
        MOV  R4, R7
        NOP
        INT  0
        JN   hz11
        LDM  R1, 0x77
hz11:
        STD  R1, 0xB28(R0)
        IADD R3, R6, 0x3E
        STD  R4, 0xB(R3)
        AND  R7, R1, R5
        LDD  R4, 0x1B(R6)
        ADD  R3, R3, R3
        LDM  R2, 0x4750
        OUT  R7
        NOT  R2
        NOT  R2
        STD  R2, 0xB29(R0)
        SUB  R5, R1, R2
        MOV  R7, R2
        MOV  R4, R7
        MOV  R5, R2
        LDM  R3, 0x0
        JN   hz12
        LDM  R3, 0x77
hz12:
        STD  R3, 0xB2A(R0)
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
0x0000093E
0x953C0164
0x00000901
0x1344FD16
0x00000929
0xD8BBD2B1
0x00000913
0x84AAAA6B
0x00000937
0x0F89B896
0x00000939
0x60BF856E
0x00000918
0x7A02A8F7
0x00000919
0x3EC49EB5
0x0000091C
0x874FBD0C
0x00000919
0x468CBCFA
0x00000919
0x693675D6
0x00000929
0x5E3690EF
0x00000935
0x769DBECE
0x00000901
0xB5A3C0CA
0x00000917
0xE3BC7EDB
0x0000093A
0xB1DFE7E8
