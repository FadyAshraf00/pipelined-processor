; ==========================================================================
; Program 379: Hazard matrix 19
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=27D5  R2=0  R3=0  R4=1242  R5=77  R6=900  R7=120
;   SP=FFF  Flags(C N Z)=001  OUT(9): C0000906 C0000906 0 27D5 0 0 1242 77 120
;   instructions executed: 347
; ==========================================================================
; Hazard matrix 19
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xCAF0
        LDM  R2, 0x1523
        LDM  R3, 0x529C
        LDM  R4, 0x6A5
        LDM  R5, 0x9769
        LDM  R7, 0x1CDA
        PUSH R1
        ADD  R3, R1, R3
        POP  R5
        ADD  R4, R3, R5
        STD  R4, 0xB00(R0)
        SHL  R5, 0x1C
        IADD R2, R2, 0x412B
        AND  R2, R2, R5
        STD  R2, 0xB01(R0)
        IN   R7
        IADD R1, R5, 0xE19D
        AND  R2, R2, R7
        STD  R2, 0xB02(R0)
        LDD  R0, 0xA93(R0)
        ADD  R2, R0, R3
        LDM  R0, 0
        LDD  R1, 0x0(R6)
        IADD R1, R7, 0x8BE
        CMP  R5, R2
        LDM  R7, 0x0
        JN   hz1
        LDM  R7, 0x1
hz1:
        STD  R7, 0xB03(R0)
        LDD  R0, 0xA89(R0)
        NOP
        NOP
        ADD  R2, R0, R5
        LDM  R0, 0
        IADD R7, R7, 0x2200
        MOV  R7, R5
        SWAP R3, R2
        STD  R3, 0xB04(R0)
        STD  R2, 0xB05(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB06(R0)
        STD  R4, 0xB07(R0)
        LDM  R4, 0x940
        IADD R3, R3, 0x5402
        LDD  R7, 0x3(R6)
        IADD R7, R2, 0x1440
        STD  R2, 0x1(R4)
        SHL  R5, 0x12
        SHR  R5, 0x17
        STD  R5, 0xB08(R0)
        LDD  R5, 0xA96(R0)
        STD  R4, 0x0(R5)
        PUSH R6
        LDD  R3, 0x1E(R6)
        MOV  R3, R1
        POP  R7
        STD  R4, 0x7(R7)
        LDM  R5, 0x1
        MOV  R2, R5
        SETC
        INT  0
        JN   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB09(R0)
        SHR  R2, 0x1E
        MOV  R7, R5
        LDM  R1, 0xF963
        IADD R1, R4, 0xB5E7
        SUB  R5, R1, R2
        STD  R5, 0xB0A(R0)
        SHL  R3, 0x4
        MOV  R1, R7
        SHR  R3, 0x5
        STD  R3, 0xB0B(R0)
        LDM  R5, 0x906
        STD  R4, 0x7(R5)
        INC  R2
        INT  0
        MOV  R4, R2
        STD  R4, 0xB0C(R0)
        LDD  R1, 0xA88(R0)
        NOP
        IADD R4, R3, 0x950F
        LDD  R2, 0xC(R1)
        STD  R2, 0xB0D(R0)
        SUB  R2, R5, R1
        LDD  R7, 0x2(R6)
        IADD R3, R3, 0xAB32
        LDD  R4, 0x1(R6)
        SWAP R3, R2
        STD  R3, 0xB0E(R0)
        STD  R2, 0xB0F(R0)
        SWAP R5, R1
        INT  1
        STD  R5, 0x22(R6)
        SHL  R4, 0x1
        NOP
        LDM  R3, 0x0
        JN   hz3
        LDM  R3, 0x77
hz3:
        STD  R3, 0xB10(R0)
        SWAP R7, R5
        IADD R3, R4, 0xCDBF
        LDM  R4, 0xB14F
        AND  R2, R7, R3
        STD  R2, 0xB11(R0)
        SUB  R3, R5, R7
        NOP
        SHL  R3, 0x1E
        STD  R3, 0xB12(R0)
        SUB  R4, R1, R3
        MOV  R1, R3
        ADD  R2, R2, R3
        LDM  R3, 0xFCB2
        OUT  R4
        SWAP R7, R3
        NOP
        SWAP R3, R1
        STD  R1, 0xB13(R0)
        STD  R3, 0xB14(R0)
        PUSH R4
        MOV  R3, R2
        POP  R7
        NOP
        NOP
        OUT  R7
        AND  R3, R5, R4
        LDD  R4, 0x18(R6)
        OUT  R3
        ADD  R7, R2, R5
        ADD  R2, R1, R2
        ADD  R3, R5, R1
        IADD R5, R7, 0xF682
        STD  R5, 0xB15(R0)
        LDM  R3, 0x903
        LDD  R1, 0x13(R6)
        LDM  R2, 0x1017
        MOV  R5, R4
        LDD  R5, 0x6(R3)
        STD  R5, 0xB16(R0)
        LDM  R2, 0x8000
        LDM  R7, 0x51BB
        CMP  R2, R7
        LDM  R4, 0xC027
        NOP
        JZ   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB17(R0)
        LDD  R0, 0xA8F(R0)
        NOP
        ADD  R5, R1, R0
        LDM  R0, 0
        AND  R7, R4, R5
        STD  R7, 0xB18(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB19(R0)
        STD  R4, 0xB1A(R0)
        IN   R2
        IADD R3, R4, 0xD384
        LDD  R3, 0x0(R2)
        STD  R3, 0xB1B(R0)
        NOT  R4
        MOV  R2, R3
        INT  0
        JC   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB1C(R0)
        SWAP R3, R4
        LDD  R7, 0x11(R6)
        NOP
        ADD  R5, R3, R2
        STD  R5, 0xB1D(R0)
        INC  R3
        ADD  R2, R5, R4
        IADD R4, R2, 0xFCA2
        LDD  R2, 0x13(R6)
        CMP  R7, R3
        LDM  R2, 0x0
        JN   hz6
        LDM  R2, 0x1
hz6:
        STD  R2, 0xB1E(R0)
        AND  R7, R7, R4
        MOV  R1, R2
        INT  0
        LDM  R5, 0x0
        JZ   hz7
        LDM  R5, 0x77
hz7:
        STD  R5, 0xB1F(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB20(R0)
        STD  R4, 0xB21(R0)
        NOT  R7
        LDD  R5, 0x14(R6)
        SWAP R5, R7
        STD  R5, 0xB22(R0)
        STD  R7, 0xB23(R0)
        SUB  R5, R1, R7
        ADD  R3, R4, R1
        IADD R1, R2, 0x42B9
        MOV  R2, R3
        SWAP R2, R5
        STD  R2, 0xB24(R0)
        STD  R5, 0xB25(R0)
        LDM  R1, 0x3A9
        INC  R1
        STD  R1, 0xB26(R0)
        SWAP R4, R1
        ADD  R3, R1, R3
        IADD R3, R1, 0xE513
        LDM  R5, 0xCD65
        INC  R4
        STD  R4, 0xB27(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB28(R0)
        STD  R4, 0xB29(R0)
        PUSH R6
        MOV  R4, R2
        LDM  R3, 0xE18E
        POP  R7
        LDD  R5, 0xD(R7)
        STD  R5, 0xB2A(R0)
        SHR  R7, 0x3
        NOP
        MOV  R3, R7
        LDM  R5, 0x0
        JN   hz8
        LDM  R5, 0x77
hz8:
        STD  R5, 0xB2B(R0)
        SHR  R2, 0xF
        LDM  R1, 0x27D5
        IADD R4, R5, 0x11CB
        AND  R3, R4, R2
        STD  R3, 0xB2C(R0)
        SWAP R2, R3
        INT  1
        ADD  R2, R2, R3
        STD  R2, 0xB2D(R0)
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
0x0000090D
0x39CF9E2E
0x00000900
0x99EC73AE
0x0000091D
0x5F438198
0x00000918
0xF6A41BB3
0x0000092F
0x20DB4921
0x00000902
0x9A7D3594
0x00000916
0x09934049
0x0000091A
0xAE6E78D1
0x0000092D
0x78864CA7
0x00000908
0x71F6C6DB
0x00000935
0xEA78321F
0x0000090F
0x693F722A
0x0000092F
0xF5DDDDAD
0x00000901
0xF0339076
0x00000924
0x8B497014
0x00000936
0x542D9327
