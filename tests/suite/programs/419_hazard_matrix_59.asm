; ==========================================================================
; Program 419: Hazard matrix 59
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=98FC9BC7  R2=FFFF8000  R3=900  R4=900  R5=8A9D000  R6=900  R7=454E800
;   SP=FFF  Flags(C N Z)=000  OUT(10): FFFFFDDE C34 492B403B 98FC9BC7 98FC9BC7 FFFF8000 900 900 8A9D000 454E800
;   instructions executed: 268
; ==========================================================================
; Hazard matrix 59
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xA4BF
        LDM  R2, 0xC73C
        LDM  R3, 0xC94
        LDM  R4, 0x6FA0
        LDM  R5, 0x8DE3
        LDM  R7, 0x1D60
        IADD R3, R1, 0x1A8B
        IADD R5, R7, 0xE07E
        NOP
        ADD  R2, R7, R3
        STD  R2, 0xB00(R0)
        SWAP R5, R1
        OUT  R1
        IN   R4
        LDD  R3, 0xE(R6)
        LDM  R7, 0xBD5F
        LDD  R7, 0xA(R4)
        STD  R7, 0xB01(R0)
        INC  R5
        LDM  R7, 0x9049
        ADD  R1, R1, R7
        LDM  R7, 0x869B
        SUB  R2, R3, R5
        STD  R2, 0xB02(R0)
        NOT  R4
        STD  R4, 0x8(R6)
        LDM  R4, 0x8000
        MOV  R1, R4
        AND  R5, R4, R1
        NOP
        JN   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB03(R0)
        ADD  R2, R7, R3
        ADD  R5, R7, R4
        ADD  R1, R4, R2
        STD  R1, 0xB04(R0)
        SHR  R4, 0x2
        NOP
        IADD R7, R7, 0x9E2C
        MOV  R1, R5
        AND  R3, R4, R7
        STD  R3, 0xB05(R0)
        AND  R5, R3, R4
        NOP
        SHL  R5, 0x1E
        STD  R5, 0xB06(R0)
        MOV  R2, R6
        SWAP R3, R2
        LDM  R5, 0x27E6
        MOV  R4, R1
        IADD R7, R2, 0xE13A
        LDD  R1, 0x0(R3)
        STD  R1, 0xB07(R0)
        PUSH R6
        POP  R1
        ADD  R3, R5, R2
        NOP
        LDD  R4, 0xE(R1)
        STD  R4, 0xB08(R0)
        AND  R2, R3, R4
        IADD R3, R3, 0xA890
        STD  R2, 0x0(R6)
        LDM  R3, 0x7FFF
        LDM  R3, 0x445F
        SHL  R3, 0x1E
        LDM  R2, 0x5188
        INT  1
        JN   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB09(R0)
        IADD R2, R5, 0x62B7
        NOP
        SHL  R2, 0xB
        STD  R2, 0xB0A(R0)
        PUSH R6
        IADD R7, R7, 0x1CFA
        POP  R4
        LDD  R1, 0xB(R6)
        IADD R1, R1, 0x6A5F
        LDM  R7, 0x8C13
        STD  R2, 0x5(R4)
        IN   R2
        IADD R7, R4, 0x2520
        MOV  R3, R5
        AND  R1, R2, R1
        STD  R1, 0xB0B(R0)
        IN   R4
        ADD  R2, R1, R3
        LDM  R5, 0x835C
        LDD  R2, 0x10(R6)
        INC  R4
        STD  R4, 0xB0C(R0)
        AND  R2, R7, R5
        NOP
        IADD R5, R4, 0xEC8
        SWAP R5, R2
        STD  R5, 0xB0D(R0)
        STD  R2, 0xB0E(R0)
        LDD  R7, 0xA80(R0)
        LDD  R5, 0x0(R7)
        STD  R5, 0xB0F(R0)
        INC  R4
        PUSH R4
        POP  R3
        STD  R3, 0xB10(R0)
        IADD R7, R6, 0x26
        ADD  R3, R4, R5
        LDD  R3, 0x9(R6)
        ADD  R1, R4, R3
        LDD  R4, 0xE(R7)
        STD  R4, 0xB11(R0)
        LDM  R5, 0xFFFF
        LDM  R7, 0x837D
        SHL  R5, 0x4
        MOV  R3, R2
        NOP
        INT  0
        JZ   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB12(R0)
        IADD R7, R6, 0x4
        LDD  R5, 0x2(R7)
        STD  R5, 0xB13(R0)
        SHR  R3, 0x1
        LDD  R1, 0x2(R6)
        OUT  R3
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB14(R0)
        PUSH R5
        NOP
        IADD R2, R5, 0xE3BD
        POP  R1
        STD  R1, 0x16(R6)
        SWAP R3, R7
        LDM  R1, 0x671E
        LDD  R1, 0x7(R6)
        MOV  R3, R4
        SUB  R5, R7, R1
        STD  R5, 0xB15(R0)
        ADD  R3, R6, R0
        LDM  R4, 0xD5E8
        LDD  R1, 0x3(R3)
        STD  R1, 0xB16(R0)
        INC  R5
        LDD  R3, 0x1E(R6)
        SWAP R1, R5
        STD  R1, 0xB17(R0)
        STD  R5, 0xB18(R0)
        LDD  R5, 0xA91(R0)
        LDM  R7, 0xA98
        MOV  R3, R1
        SWAP R5, R3
        STD  R3, 0xB19(R0)
        STD  R5, 0xB1A(R0)
        ADD  R3, R5, R7
        ADD  R1, R1, R2
        SHL  R3, 0x15
        STD  R3, 0xB1B(R0)
        LDM  R2, 0x0
        LDM  R3, 0x8DEF
        INC  R2
        LDM  R7, 0x3E18
        LDM  R1, 0x0
        JN   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB1C(R0)
        SHR  R3, 0x1C
        LDM  R2, 0x64A8
        LDM  R7, 0x0
        JN   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB1D(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB1E(R0)
        SHR  R3, 0x8
        SWAP R5, R3
        STD  R5, 0xB1F(R0)
        STD  R3, 0xB20(R0)
        IADD R5, R4, 0x9491
        ADD  R7, R2, R5
        STD  R7, 0xB21(R0)
        LDM  R4, 0x8000
        MOV  R4, R4
        SETC
        LDM  R7, 0x8F5
        INT  0
        JC   hz6
        LDM  R1, 0x77
hz6:
        STD  R1, 0xB22(R0)
        MOV  R5, R4
        MOV  R2, R4
        IADD R3, R4, 0x5EE5
        LDM  R7, 0xDD86
        AND  R3, R2, R5
        STD  R3, 0xB23(R0)
        LDM  R4, 0x917
        MOV  R7, R2
        LDD  R7, 0x1(R4)
        STD  R7, 0xB24(R0)
        ADD  R3, R6, R0
        LDM  R4, 0xBC59
        LDM  R4, 0x533D
        STD  R4, 0xA(R3)
        LDD  R5, 0xA95(R0)
        OUT  R5
        LDM  R1, 0x8AE1
        SHL  R1, 0x1
        STD  R1, 0xB25(R0)
        MOV  R4, R3
        AND  R5, R1, R4
        STD  R5, 0xB26(R0)
        LDD  R0, 0xA99(R0)
        NOP
        LDD  R7, 0x1F(R6)
        ADD  R1, R5, R0
        LDM  R0, 0
        LDM  R5, 0x121D
        OUT  R1
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB27(R0)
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
0x00000901
0x9B49BA68
0x00000906
0x25B04403
0x00000919
0x55531771
0x00000931
0x7B8F38DB
0x00000919
0x688B1837
0x00000909
0xCAB7631D
0x00000924
0x9B45BE48
0x0000090F
0x30B6D028
0x00000929
0xD9DE2001
0x00000929
0x56C7471A
0x00000916
0x492B403B
0x00000922
0x2484FA32
0x00000903
0x98FC9AC7
0x00000901
0x85EF4926
0x0000093C
0xCA99A3A8
0x00000936
0xADE5DE4B
