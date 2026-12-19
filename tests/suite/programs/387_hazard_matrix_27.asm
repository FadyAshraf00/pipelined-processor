; ==========================================================================
; Program 387: Hazard matrix 27
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2924  R2=2924  R3=900  R4=0  R5=2924  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(6): 2924 2924 900 0 2924 0
;   instructions executed: 281
; ==========================================================================
; Hazard matrix 27
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xB121
        LDM  R2, 0x2B1A
        LDM  R3, 0x57F7
        LDM  R4, 0x3990
        LDM  R5, 0x996E
        LDM  R7, 0x81CB
        ADD  R2, R3, R4
        MOV  R5, R3
        ADD  R1, R3, R2
        STD  R1, 0xB00(R0)
        LDM  R2, 0x33F5
        LDD  R7, 0x1A(R6)
        LDM  R7, 0x269E
        NOT  R2
        STD  R2, 0xB01(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB02(R0)
        LDM  R7, 0x1
        LDM  R5, 0x4D2E
        AND  R4, R7, R5
        LDM  R7, 0x0
        JC   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB03(R0)
        LDM  R5, 0x1
        MOV  R5, R5
        SHR  R5, 0x1C
        NOP
        MOV  R1, R5
        LDM  R3, 0x0
        JC   hz2
        LDM  R3, 0x77
hz2:
        STD  R3, 0xB04(R0)
        IN   R5
        ADD  R4, R5, R7
        STD  R4, 0xB05(R0)
        SETC
        JN   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB06(R0)
        SWAP R7, R2
        LDM  R2, 0x5A92
        LDD  R4, 0x9(R6)
        SHR  R7, 0x11
        STD  R7, 0xB07(R0)
        NOT  R3
        LDM  R3, 0x0
        JZ   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB08(R0)
        LDM  R7, 0x8000
        MOV  R5, R7
        SHR  R7, 0x8
        NOP
        NOP
        NOP
        LDM  R2, 0x0
        JN   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB09(R0)
        INC  R1
        NOP
        LDM  R1, 0x9B2
        LDM  R5, 0x2252
        JZ   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB0A(R0)
        LDM  R3, 0x0
        LDM  R1, 0x1459
        INC  R3
        JN   hz7
        LDM  R5, 0x77
hz7:
        STD  R5, 0xB0B(R0)
        LDM  R1, 0xED02
        PUSH R1
        POP  R3
        STD  R3, 0xB0C(R0)
        ADD  R1, R6, R0
        LDD  R3, 0xD(R1)
        STD  R3, 0xB0D(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB0E(R0)
        STD  R4, 0xB0F(R0)
        MOV  R1, R6
        SWAP R5, R1
        MOV  R1, R3
        STD  R7, 0x2(R5)
        SUB  R1, R4, R3
        IADD R7, R1, 0xF8FF
        STD  R7, 0xB10(R0)
        CMP  R4, R7
        MOV  R5, R3
        MOV  R4, R7
        JN   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB11(R0)
        SWAP R1, R2
        MOV  R5, R1
        MOV  R1, R7
        INC  R2
        STD  R2, 0xB12(R0)
        LDM  R5, 0x1
        LDM  R7, 0xA70E
        SHL  R5, 0x18
        INT  0
        LDM  R5, 0x0
        JZ   hz9
        LDM  R5, 0x77
hz9:
        STD  R5, 0xB13(R0)
        LDD  R7, 0xA9F(R0)
        ADD  R5, R3, R2
        LDD  R4, 0x1C(R6)
        LDM  R1, 0x744F
        SUB  R4, R2, R7
        STD  R4, 0xB14(R0)
        LDM  R5, 0x1
        LDM  R7, 0x1117
        INC  R5
        MOV  R7, R3
        MOV  R5, R3
        LDM  R3, 0x1655
        LDM  R1, 0x0
        JN   hz10
        LDM  R1, 0x77
hz10:
        STD  R1, 0xB15(R0)
        LDM  R5, 0x8000
        LDM  R2, 0xAFDD
        ADD  R5, R5, R2
        LDM  R5, 0xC131
        MOV  R5, R1
        LDM  R2, 0x5B5B
        LDM  R7, 0x0
        JN   hz11
        LDM  R7, 0x77
hz11:
        STD  R7, 0xB16(R0)
        ADD  R4, R7, R1
        LDM  R3, 0x0
        JC   hz12
        LDM  R3, 0x77
hz12:
        STD  R3, 0xB17(R0)
        MOV  R5, R6
        SWAP R1, R5
        NOP
        LDD  R7, 0x14(R6)
        NOP
        LDD  R5, 0x6(R1)
        STD  R5, 0xB18(R0)
        LDM  R4, 0xFFFF
        MOV  R3, R4
        CMP  R4, R3
        MOV  R7, R1
        LDM  R7, 0x1F67
        MOV  R1, R7
        JN   hz13
        LDM  R4, 0x77
hz13:
        STD  R4, 0xB19(R0)
        IADD R4, R5, 0x9133
        IADD R7, R3, 0x93B0
        LDM  R3, 0xD990
        STD  R4, 0x1A(R6)
        LDM  R7, 0x1
        LDM  R5, 0x17A9
        SUB  R4, R7, R5
        LDM  R7, 0x108F
        JZ   hz14
        LDM  R5, 0x77
hz14:
        STD  R5, 0xB1A(R0)
        IN   R1
        NOP
        LDM  R2, 0x90C0
        STD  R1, 0x31(R6)
        PUSH R6
        NOP
        POP  R1
        LDD  R3, 0x0(R1)
        STD  R3, 0xB1B(R0)
        NOT  R3
        LDM  R7, 0x9631
        IADD R7, R2, 0x4CAC
        NOP
        INC  R3
        STD  R3, 0xB1C(R0)
        SHL  R2, 0xC
        AND  R7, R5, R2
        STD  R7, 0xB1D(R0)
        IADD R5, R6, 0x3D
        NOP
        NOP
        LDD  R1, 0xD(R5)
        STD  R1, 0xB1E(R0)
        SUB  R3, R4, R7
        IADD R5, R2, 0x13CC
        LDM  R4, 0xE4E0
        LDM  R7, 0xB204
        SWAP R3, R2
        STD  R2, 0xB1F(R0)
        STD  R3, 0xB20(R0)
        LDD  R0, 0xA87(R0)
        IADD R2, R2, 0x1B2C
        LDM  R5, 0x94FA
        ADD  R3, R7, R0
        LDM  R0, 0
        LDM  R7, 0x39A9
        LDD  R2, 0x5(R6)
        CMP  R3, R2
        LDM  R2, 0x0
        JZ   hz15
        LDM  R2, 0x1
hz15:
        STD  R2, 0xB21(R0)
        MOV  R5, R6
        NOP
        STD  R1, 0xD(R5)
        LDD  R2, 0xA81(R0)
        LDM  R3, 0xAAF4
        PUSH R2
        POP  R4
        STD  R4, 0xB22(R0)
        LDD  R4, 0xA9E(R0)
        NOP
        LDD  R7, 0xA(R4)
        STD  R7, 0xB23(R0)
        NOT  R5
        SWAP R4, R5
        STD  R4, 0xB24(R0)
        STD  R5, 0xB25(R0)
        AND  R4, R3, R1
        IADD R1, R7, 0x509F
        ADD  R5, R3, R4
        STD  R5, 0xB26(R0)
        SWAP R7, R5
        LDD  R4, 0x12(R6)
        NOT  R5
        STD  R5, 0xB27(R0)
        IN   R5
        IADD R7, R4, 0xE586
        LDM  R3, 0xEB49
        STD  R3, 0x1(R5)
        PUSH R6
        POP  R3
        LDD  R5, 0x8(R3)
        STD  R5, 0xB28(R0)
        AND  R7, R3, R1
        LDM  R5, 0x2924
        ADD  R4, R1, R3
        MOV  R4, R7
        STD  R4, 0xB29(R0)
        PUSH R5
        LDD  R1, 0x1C(R6)
        POP  R2
        ADD  R1, R2, R1
        STD  R1, 0xB2A(R0)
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
0x00000917
0x020F0B52
0x00000909
0x7B61E94A
0x00000920
0x8659B3C6
0x00000938
0x19DE7AEE
0x00000907
0xF2A830DB
0x0000092D
0xC3293C01
0x0000090E
0x06646DCB
0x00000912
0x41A72CDA
0x0000091D
0xBBFDC2C2
0x00000935
0x381D9F6D
0x0000093C
0x71F67841
0x00000922
0xE5B8E9EC
0x0000092C
0x9C303961
0x00000915
0x177DBD23
0x00000916
0xC723919A
0x00000931
0x48D07F93
