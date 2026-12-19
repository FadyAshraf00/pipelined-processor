; ==========================================================================
; Program 398: Hazard matrix 38
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=9A0  R2=77  R3=0  R4=FFFF0AA0  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(9): 12000 9319498C 52F7 9A0 77 0 FFFF0AA0 0 0
;   instructions executed: 278
; ==========================================================================
; Hazard matrix 38
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xA334
        LDM  R2, 0x9FF7
        LDM  R3, 0x52E7
        LDM  R4, 0xE90B
        LDM  R5, 0xAF1
        LDM  R7, 0xA732
        ADD  R7, R6, R0
        STD  R1, 0xA(R7)
        SHL  R7, 0x5
        ADD  R5, R4, R2
        OUT  R7
        INC  R4
        NOP
        STD  R4, 0x37(R6)
        LDM  R5, 0x1
        MOV  R5, R5
        ADD  R4, R5, R5
        INT  0
        JZ   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB00(R0)
        LDM  R2, 0xBD0C
        IADD R4, R1, 0xE771
        NOP
        LDM  R4, 0x51EC
        SWAP R2, R4
        STD  R4, 0xB01(R0)
        STD  R2, 0xB02(R0)
        ADD  R3, R1, R2
        ADD  R2, R1, R3
        STD  R2, 0xB03(R0)
        MOV  R1, R3
        LDM  R4, 0x56A0
        SHL  R1, 0x13
        STD  R1, 0xB04(R0)
        IADD R2, R4, 0x5A25
        MOV  R5, R7
        NOP
        INT  1
        LDM  R2, 0x0
        JZ   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB05(R0)
        SHL  R3, 0x2
        LDM  R5, 0x36FB
        ADD  R1, R3, R1
        STD  R1, 0xB06(R0)
        ADD  R3, R6, R0
        STD  R2, 0x8(R3)
        SHR  R5, 0x14
        JZ   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB07(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB08(R0)
        ADD  R4, R1, R1
        IADD R2, R1, 0x84EA
        MOV  R3, R7
        LDM  R3, 0xA1DA
        STD  R4, 0x1C(R6)
        ADD  R4, R6, R0
        LDM  R5, 0xD53C
        ADD  R3, R7, R5
        MOV  R7, R5
        STD  R2, 0x6(R4)
        SWAP R1, R7
        ADD  R1, R4, R2
        LDD  R2, 0x19(R6)
        OUT  R7
        NOT  R7
        NOP
        ADD  R4, R5, R1
        SHL  R7, 0xD
        STD  R7, 0xB09(R0)
        LDD  R7, 0xA8F(R0)
        LDM  R4, 0x87BC
        ADD  R3, R1, R2
        SWAP R7, R1
        STD  R1, 0xB0A(R0)
        STD  R7, 0xB0B(R0)
        SWAP R5, R1
        NOT  R1
        STD  R1, 0xB0C(R0)
        LDD  R5, 0xA9D(R0)
        LDD  R3, 0x1F(R6)
        MOV  R7, R2
        IADD R4, R2, 0xBFD6
        CMP  R5, R2
        LDM  R7, 0x0
        JZ   hz4
        LDM  R7, 0x1
hz4:
        STD  R7, 0xB0D(R0)
        IN   R7
        SWAP R2, R7
        STD  R2, 0xB0E(R0)
        STD  R7, 0xB0F(R0)
        SUB  R7, R5, R3
        LDM  R5, 0x56F3
        NOP
        NOP
        JZ   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB10(R0)
        LDM  R7, 0x0
        LDM  R3, 0x9075
        SHL  R7, 0x10
        NOP
        INT  0
        JC   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB11(R0)
        ADD  R5, R6, R0
        LDM  R2, 0xB154
        LDM  R3, 0xBC8F
        LDD  R7, 0x0(R5)
        STD  R7, 0xB12(R0)
        MOV  R3, R6
        SWAP R3, R1
        LDM  R3, 0xB66
        IADD R7, R2, 0xAEC5
        ADD  R2, R2, R3
        STD  R3, 0x7(R1)
        LDM  R4, 0x52F7
        LDM  R5, 0x4B1C
        LDM  R7, 0x23C
        OUT  R4
        MOV  R4, R6
        LDM  R3, 0xBB0D
        MOV  R5, R1
        LDD  R5, 0x9(R4)
        STD  R5, 0xB13(R0)
        LDM  R3, 0x8000
        MOV  R5, R3
        SHR  R3, 0x8
        NOP
        NOP
        MOV  R2, R4
        JC   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB14(R0)
        LDM  R1, 0x1047
        CALL hz_add
        STD  R5, 0xB15(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB16(R0)
        ADD  R4, R3, R7
        MOV  R1, R3
        LDD  R7, 0x16(R6)
        LDM  R3, 0xC800
        MOV  R5, R4
        STD  R5, 0xB17(R0)
        CMP  R4, R3
        JN   hz8
        LDM  R1, 0x77
hz8:
        STD  R1, 0xB18(R0)
        ADD  R4, R5, R2
        ADD  R1, R3, R3
        ADD  R2, R3, R2
        SUB  R7, R4, R3
        STD  R7, 0xB19(R0)
        SWAP R2, R1
        MOV  R5, R3
        ADD  R5, R1, R7
        ADD  R5, R3, R2
        STD  R5, 0xB1A(R0)
        IN   R3
        ADD  R2, R1, R2
        SHR  R3, 0xD
        STD  R3, 0xB1B(R0)
        IN   R4
        IADD R2, R3, 0x2912
        LDD  R3, 0x9(R4)
        STD  R3, 0xB1C(R0)
        LDD  R4, 0xA92(R0)
        NOP
        STD  R1, 0x8(R4)
        SUB  R3, R7, R7
        MOV  R5, R2
        IADD R4, R7, 0x4D7C
        IADD R2, R4, 0xA4FE
        SHR  R3, 0x18
        STD  R3, 0xB1D(R0)
        MOV  R7, R6
        SWAP R3, R7
        ADD  R1, R1, R1
        IADD R1, R7, 0x3B67
        STD  R2, 0x9(R3)
        IN   R1
        NOP
        IADD R4, R5, 0x314E
        PUSH R1
        POP  R5
        STD  R5, 0xB1E(R0)
        MOV  R4, R6
        MOV  R3, R2
        LDD  R7, 0xF(R4)
        STD  R7, 0xB1F(R0)
        LDM  R3, 0x0
        MOV  R7, R3
        ADD  R1, R3, R7
        INT  0
        LDM  R2, 0x0
        JN   hz9
        LDM  R2, 0x77
hz9:
        STD  R2, 0xB20(R0)
        SUB  R1, R5, R5
        IADD R5, R3, 0x8550
        NOP
        ADD  R4, R5, R5
        ADD  R5, R1, R4
        STD  R5, 0xB21(R0)
        ADD  R3, R6, R0
        STD  R2, 0x5(R3)
        PUSH R7
        POP  R5
        SHL  R5, 0xD
        STD  R5, 0xB22(R0)
        IN   R1
        LDD  R3, 0x5(R1)
        STD  R3, 0xB23(R0)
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
0x00000920
0x47F5C9B3
0x00000916
0xDBE48530
0x00000917
0x45D73AF7
0x00000901
0xCEB989E8
0x0000093A
0xFE5D4C41
0x00000916
0x00FDBED4
0x00000931
0x3278F4BE
0x0000092C
0x1AEF26ED
0x00000921
0x886DA84B
0x00000914
0x9D361161
0x00000919
0x352C7676
0x00000914
0xA9C9981E
0x0000090A
0xA89886ED
0x00000901
0x37630671
0x00000914
0x01C16DA3
0x00000937
0xA9BC3B03
