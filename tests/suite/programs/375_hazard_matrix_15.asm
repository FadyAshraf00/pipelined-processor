; ==========================================================================
; Program 375: Hazard matrix 15
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=FFFF8483  R3=0  R4=FFFFD015  R5=FFFFD015  R6=900  R7=FFFFA02A
;   SP=FFF  Flags(C N Z)=000  OUT(6): 0 FFFF8483 0 FFFFD015 FFFFD015 FFFFA02A
;   instructions executed: 295
; ==========================================================================
; Hazard matrix 15
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x64BE
        LDM  R2, 0x1351
        LDM  R3, 0x4643
        LDM  R4, 0x3EA5
        LDM  R5, 0xF99F
        LDM  R7, 0x9B30
        PUSH R4
        POP  R1
        MOV  R7, R4
        MOV  R4, R3
        NOP
        SUB  R2, R5, R1
        STD  R2, 0xB00(R0)
        LDM  R7, 0x0
        LDM  R5, 0x1554
        CMP  R7, R5
        NOP
        MOV  R5, R3
        LDM  R1, 0x127A
        LDM  R7, 0x0
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB01(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB02(R0)
        STD  R4, 0xB03(R0)
        SHR  R3, 0x1B
        NOP
        NOP
        NOP
        LDM  R7, 0x0
        JN   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB04(R0)
        INC  R5
        LDM  R4, 0x432F
        PUSH R5
        POP  R4
        STD  R4, 0xB05(R0)
        AND  R4, R5, R2
        MOV  R5, R1
        LDD  R5, 0x1A(R6)
        LDM  R2, 0x9DD4
        INC  R4
        STD  R4, 0xB06(R0)
        AND  R1, R7, R7
        LDM  R3, 0x126B
        MOV  R5, R2
        NOP
        LDM  R7, 0x0
        JZ   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB07(R0)
        LDD  R7, 0xA9D(R0)
        MOV  R2, R1
        MOV  R2, R7
        STD  R2, 0xB08(R0)
        LDM  R1, 0x7FFF
        LDM  R1, 0xA21C
        SHL  R1, 0xF
        JN   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB09(R0)
        MOV  R7, R3
        ADD  R2, R2, R1
        NOP
        SUB  R2, R7, R3
        STD  R2, 0xB0A(R0)
        ADD  R2, R3, R3
        PUSH R2
        POP  R4
        STD  R4, 0xB0B(R0)
        INC  R5
        NOP
        LDM  R4, 0xFDD6
        ADD  R4, R5, R3
        STD  R4, 0xB0C(R0)
        INC  R7
        NOT  R7
        STD  R7, 0xB0D(R0)
        SHR  R2, 0xD
        ADD  R4, R4, R2
        STD  R4, 0xB0E(R0)
        IN   R2
        MOV  R4, R1
        IADD R1, R5, 0x4311
        NOP
        SUB  R4, R3, R2
        STD  R4, 0xB0F(R0)
        MOV  R1, R2
        NOP
        ADD  R3, R2, R7
        MOV  R3, R2
        AND  R4, R1, R7
        STD  R4, 0xB10(R0)
        LDM  R3, 0xFFFF
        LDM  R4, 0xBE2B
        ADD  R3, R3, R4
        MOV  R1, R2
        JC   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB11(R0)
        SUB  R1, R3, R5
        LDM  R7, 0x1BF8
        LDM  R7, 0xCDA0
        CMP  R1, R2
        LDM  R1, 0x0
        JZ   hz6
        LDM  R1, 0x1
hz6:
        STD  R1, 0xB12(R0)
        MOV  R7, R6
        NOP
        MOV  R1, R5
        STD  R2, 0xB(R7)
        LDM  R5, 0x8000
        MOV  R2, R5
        INC  R5
        LDM  R5, 0x924F
        JZ   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB13(R0)
        INC  R7
        ADD  R3, R3, R3
        NOP
        IADD R4, R7, 0xEC90
        STD  R4, 0xB14(R0)
        IADD R1, R6, 0x1F
        NOP
        LDD  R5, 0x7(R1)
        STD  R5, 0xB15(R0)
        MOV  R1, R6
        STD  R3, 0x3(R1)
        LDM  R5, 0x39BC
        IADD R7, R5, 0xD37F
        STD  R7, 0xB16(R0)
        LDD  R5, 0xA9E(R0)
        LDM  R2, 0x7378
        LDD  R1, 0x17(R6)
        NOP
        LDD  R4, 0xC(R5)
        STD  R4, 0xB17(R0)
        INC  R4
        LDM  R4, 0x43C6
        MOV  R5, R1
        LDM  R1, 0x3F0D
        JN   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB18(R0)
        SHR  R2, 0xC
        LDM  R5, 0x95BF
        LDM  R7, 0x5E5C
        NOP
        JC   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB19(R0)
        NOT  R5
        SUB  R1, R3, R5
        STD  R1, 0xB1A(R0)
        IADD R1, R7, 0x5382
        NOP
        NOP
        AND  R4, R2, R1
        STD  R4, 0xB1B(R0)
        AND  R5, R2, R1
        MOV  R7, R2
        CMP  R2, R5
        LDM  R3, 0x0
        JZ   hz10
        LDM  R3, 0x1
hz10:
        STD  R3, 0xB1C(R0)
        NOT  R7
        LDM  R5, 0x1A3F
        MOV  R2, R4
        LDM  R7, 0x0
        JC   hz11
        LDM  R7, 0x77
hz11:
        STD  R7, 0xB1D(R0)
        ADD  R1, R1, R1
        NOP
        LDM  R5, 0x88BB
        MOV  R7, R4
        LDM  R2, 0x0
        JC   hz12
        LDM  R2, 0x77
hz12:
        STD  R2, 0xB1E(R0)
        LDM  R5, 0x910
        LDM  R2, 0x3794
        IADD R1, R4, 0xB4A5
        IADD R3, R2, 0x4B04
        LDD  R7, 0x7(R5)
        STD  R7, 0xB1F(R0)
        SWAP R7, R3
        AND  R4, R3, R2
        STD  R4, 0xB20(R0)
        LDD  R5, 0xA8A(R0)
        MOV  R7, R4
        LDD  R4, 0x3(R5)
        STD  R4, 0xB21(R0)
        SUB  R7, R3, R3
        SWAP R4, R7
        STD  R4, 0xB22(R0)
        STD  R7, 0xB23(R0)
        SUB  R2, R1, R5
        NOT  R2
        STD  R2, 0xB24(R0)
        LDD  R4, 0xA9D(R0)
        ADD  R7, R5, R1
        LDD  R2, 0x3(R6)
        ADD  R2, R5, R1
        SUB  R1, R4, R3
        STD  R1, 0xB25(R0)
        SWAP R7, R4
        STD  R7, 0x8(R6)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB26(R0)
        SHL  R7, 0x4
        MOV  R1, R3
        AND  R5, R7, R2
        STD  R5, 0xB27(R0)
        SHR  R7, 0x12
        ADD  R5, R3, R2
        LDM  R4, 0x47F0
        ADD  R5, R4, R4
        SWAP R4, R7
        STD  R4, 0xB28(R0)
        STD  R7, 0xB29(R0)
        LDM  R7, 0x0
        MOV  R3, R7
        SHR  R7, 0xF
        INT  1
        JZ   hz13
        LDM  R3, 0x77
hz13:
        STD  R3, 0xB2A(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB2B(R0)
        STD  R4, 0xB2C(R0)
        PUSH R4
        ADD  R7, R5, R5
        IADD R2, R2, 0xC6A2
        POP  R3
        INT  0
        CMP  R3, R5
        LDM  R3, 0x0
        JZ   hz14
        LDM  R3, 0x1
hz14:
        STD  R3, 0xB2D(R0)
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
0x0000092B
0x77124D17
0x0000093B
0x1A3BBC11
0x0000092A
0x4249E281
0x00000933
0x27818417
0x0000092E
0xD97B6F80
0x00000936
0x3F925D43
0x0000091D
0xB151151B
0x00000930
0x68543D73
0x0000093B
0x3DED0BD5
0x00000938
0xB804A3E9
0x00000913
0x2C9613B9
0x00000911
0x8801F716
0x00000906
0x86643782
0x00000908
0xB7738DE1
0x00000920
0x9FF4B2BF
0x0000093B
0xE114F19C
