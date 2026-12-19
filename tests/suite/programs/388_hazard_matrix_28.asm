; ==========================================================================
; Program 388: Hazard matrix 28
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFF6606  R2=FFFF6606  R3=0  R4=79  R5=FFFFB303  R6=900  R7=4E097B6F
;   SP=FFF  Flags(C N Z)=110  OUT(6): FFFF6606 FFFF6606 0 79 FFFFB303 4E097B6F
;   instructions executed: 282
; ==========================================================================
; Hazard matrix 28
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x81E9
        LDM  R2, 0xDFF3
        LDM  R3, 0xB42
        LDM  R4, 0x1FF
        LDM  R5, 0x2A14
        LDM  R7, 0xFBF4
        LDM  R7, 0x0
        LDM  R4, 0x2AE4
        SETC
        MOV  R5, R3
        JC   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB00(R0)
        LDD  R1, 0xA83(R0)
        LDM  R2, 0xDA5
        LDD  R7, 0x6(R6)
        MOV  R4, R2
        PUSH R1
        POP  R2
        STD  R2, 0xB01(R0)
        INC  R2
        ADD  R7, R2, R5
        STD  R7, 0xB02(R0)
        LDM  R2, 0x7FFF
        MOV  R7, R2
        INC  R2
        MOV  R3, R1
        LDM  R5, 0x0
        JC   hz2
        LDM  R5, 0x77
hz2:
        STD  R5, 0xB03(R0)
        SUB  R7, R3, R5
        SHR  R7, 0x2
        STD  R7, 0xB04(R0)
        SHR  R3, 0x18
        MOV  R2, R5
        LDM  R2, 0x60
        NOP
        LDM  R7, 0x0
        JN   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB05(R0)
        SWAP R4, R5
        NOT  R4
        STD  R4, 0xB06(R0)
        LDD  R4, 0xA81(R0)
        SWAP R1, R4
        STD  R1, 0xB07(R0)
        STD  R4, 0xB08(R0)
        SWAP R3, R2
        ADD  R3, R3, R1
        SHL  R2, 0xB
        STD  R2, 0xB09(R0)
        LDM  R2, 0x91A
        IADD R5, R3, 0xA962
        STD  R5, 0x4(R2)
        SWAP R4, R7
        NOP
        NOP
        LDD  R1, 0xA(R6)
        AND  R1, R7, R2
        STD  R1, 0xB0A(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0B(R0)
        SWAP R1, R3
        NOT  R3
        STD  R3, 0xB0C(R0)
        SHL  R5, 0xE
        ADD  R7, R2, R3
        CMP  R3, R5
        LDM  R1, 0x0
        JZ   hz4
        LDM  R1, 0x1
hz4:
        STD  R1, 0xB0D(R0)
        INC  R4
        LDM  R1, 0xE3B0
        IADD R7, R2, 0xAAB3
        ADD  R1, R7, R7
        CMP  R3, R4
        LDM  R7, 0x0
        JN   hz5
        LDM  R7, 0x1
hz5:
        STD  R7, 0xB0E(R0)
        IADD R5, R2, 0x3B87
        NOP
        ADD  R1, R1, R1
        AND  R7, R5, R1
        STD  R7, 0xB0F(R0)
        PUSH R3
        MOV  R5, R2
        POP  R4
        NOP
        IADD R5, R3, 0xFC0B
        LDM  R1, 0xE1F1
        SWAP R5, R4
        STD  R5, 0xB10(R0)
        STD  R4, 0xB11(R0)
        LDM  R2, 0x1BE0
        LDD  R1, 0xD(R6)
        NOP
        LDD  R3, 0xC(R6)
        SWAP R2, R7
        STD  R7, 0xB12(R0)
        STD  R2, 0xB13(R0)
        SWAP R4, R5
        SHL  R4, 0xD
        STD  R4, 0xB14(R0)
        SUB  R2, R1, R3
        NOP
        MOV  R3, R4
        LDD  R3, 0x7(R6)
        ADD  R1, R1, R2
        STD  R1, 0xB15(R0)
        SHR  R1, 0xC
        LDM  R3, 0x0
        JC   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB16(R0)
        LDM  R1, 0x0
        LDM  R2, 0xEB54
        ADD  R3, R1, R2
        NOP
        MOV  R5, R1
        JZ   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB17(R0)
        AND  R5, R7, R4
        LDD  R4, 0x10(R6)
        NOT  R5
        STD  R5, 0xB18(R0)
        IADD R7, R6, 0x12
        LDD  R1, 0x1(R7)
        STD  R1, 0xB19(R0)
        LDM  R3, 0x7FFF
        LDM  R5, 0xBA2A
        SHL  R3, 0x1E
        INT  0
        JC   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB1A(R0)
        INC  R4
        NOP
        NOP
        MOV  R2, R4
        STD  R2, 0xB1B(R0)
        SWAP R4, R1
        NOP
        LDD  R5, 0x13(R6)
        IADD R2, R3, 0xA8B
        MOV  R1, R4
        STD  R1, 0xB1C(R0)
        LDM  R4, 0x933
        LDD  R3, 0x7(R4)
        STD  R3, 0xB1D(R0)
        PUSH R5
        MOV  R5, R1
        NOP
        POP  R7
        NOP
        INC  R7
        STD  R7, 0xB1E(R0)
        SHR  R1, 0x1E
        ADD  R7, R7, R1
        STD  R7, 0xB1F(R0)
        IADD R5, R6, 0x3A
        ADD  R4, R1, R3
        LDD  R4, 0x1(R5)
        STD  R4, 0xB20(R0)
        IADD R7, R6, 0x23
        NOP
        LDD  R3, 0x5(R7)
        STD  R3, 0xB21(R0)
        SHR  R2, 0x6
        INT  1
        LDM  R2, 0x0
        JZ   hz9
        LDM  R2, 0x77
hz9:
        STD  R2, 0xB22(R0)
        IN   R1
        LDM  R7, 0x6D49
        ADD  R7, R5, R4
        IADD R7, R2, 0x3E06
        MOV  R4, R1
        STD  R4, 0xB23(R0)
        PUSH R6
        LDD  R4, 0x4(R6)
        LDD  R7, 0xA(R6)
        POP  R2
        STD  R3, 0x7(R2)
        ADD  R1, R6, R0
        STD  R5, 0xA(R1)
        SWAP R7, R5
        NOP
        MOV  R7, R1
        SUB  R4, R3, R5
        STD  R4, 0xB24(R0)
        IADD R2, R6, 0x23
        LDM  R3, 0x5EF3
        STD  R4, 0x1(R2)
        SUB  R2, R7, R4
        INT  0
        SUB  R3, R2, R5
        STD  R3, 0xB25(R0)
        MOV  R5, R6
        SWAP R5, R4
        LDM  R5, 0xD127
        LDD  R1, 0xD(R4)
        STD  R1, 0xB26(R0)
        LDM  R1, 0xF779
        CALL hz_add
        STD  R5, 0xB27(R0)
        SHL  R7, 0x15
        MOV  R4, R5
        LDD  R2, 0x1C(R6)
        LDD  R2, 0x16(R6)
        SWAP R7, R2
        STD  R2, 0xB28(R0)
        STD  R7, 0xB29(R0)
        AND  R1, R5, R5
        SUB  R3, R1, R5
        STD  R3, 0xB2A(R0)
        SWAP R5, R2
        ADD  R7, R3, R4
        LDD  R2, 0x1C(R6)
        NOP
        CMP  R2, R5
        LDM  R5, 0x0
        JZ   hz10
        LDM  R5, 0x1
hz10:
        STD  R5, 0xB2B(R0)
        LDD  R0, 0xA97(R0)
        NOP
        ADD  R1, R2, R1
        ADD  R7, R0, R4
        LDM  R0, 0
        IADD R5, R3, 0xB303
        ADD  R2, R5, R5
        MOV  R1, R2
        STD  R7, 0x8(R6)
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
0x77BF3CD6
0x00000916
0x973A8DC6
0x00000905
0xD9CDEBA8
0x00000926
0x46A8F107
0x00000921
0x4EBEF352
0x0000093B
0xD554B281
0x0000092D
0x59B142C1
0x0000093A
0x577BF0CA
0x00000918
0xD18363C9
0x0000093E
0x3CE535DD
0x0000092F
0x8A2C11B4
0x00000912
0x4E097AF6
0x00000935
0x5261B47E
0x00000908
0x0AFB4950
0x0000091C
0xDF95AD75
0x00000929
0x8A769FEA
