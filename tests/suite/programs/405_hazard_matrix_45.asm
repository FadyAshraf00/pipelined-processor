; ==========================================================================
; Program 405: Hazard matrix 45
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=9A0  R4=FFFFF96F  R5=0  R6=900  R7=FFFFF96F
;   SP=FFF  Flags(C N Z)=010  OUT(9): 9A0 8981 0 0 0 9A0 FFFFF96F 0 FFFFF96F
;   instructions executed: 259
; ==========================================================================
; Hazard matrix 45
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x912E
        LDM  R2, 0x3A60
        LDM  R3, 0x96AF
        LDM  R4, 0x7BE1
        LDM  R5, 0x2929
        LDM  R7, 0xB611
        LDM  R0, 0x589D
        ADD  R4, R0, R7
        LDM  R0, 0
        LDD  R3, 0x10(R6)
        MOV  R2, R4
        STD  R2, 0xB00(R0)
        SUB  R1, R5, R7
        MOV  R4, R5
        ADD  R7, R4, R4
        SUB  R4, R1, R4
        STD  R4, 0xB01(R0)
        IADD R1, R6, 0x20
        MOV  R2, R3
        STD  R7, 0x0(R1)
        SWAP R3, R2
        ADD  R7, R4, R2
        LDM  R1, 0x9AF7
        ADD  R5, R4, R5
        AND  R2, R2, R3
        STD  R2, 0xB02(R0)
        INC  R3
        NOP
        MOV  R7, R1
        AND  R2, R3, R7
        STD  R2, 0xB03(R0)
        IN   R2
        LDD  R5, 0x19(R6)
        OUT  R2
        SHR  R1, 0x16
        IADD R3, R5, 0xBF9
        IADD R4, R4, 0x5A15
        LDD  R7, 0x7(R6)
        ADD  R2, R3, R1
        STD  R2, 0xB04(R0)
        ADD  R3, R2, R5
        LDD  R1, 0x4(R6)
        LDD  R2, 0x10(R6)
        LDD  R4, 0x9(R6)
        PUSH R3
        POP  R7
        STD  R7, 0xB05(R0)
        LDD  R1, 0xA8B(R0)
        LDD  R7, 0x16(R6)
        CMP  R1, R5
        LDM  R5, 0x0
        JN   hz1
        LDM  R5, 0x1
hz1:
        STD  R5, 0xB06(R0)
        INC  R2
        IADD R5, R5, 0xD29E
        LDM  R5, 0xEBA9
        ADD  R7, R1, R2
        STD  R7, 0xB07(R0)
        IADD R3, R2, 0xA709
        NOP
        SHL  R3, 0xE
        STD  R3, 0xB08(R0)
        SHL  R4, 0x6
        AND  R2, R5, R4
        STD  R2, 0xB09(R0)
        LDM  R2, 0x1
        LDM  R5, 0xE4E7
        SETC
        LDM  R5, 0x9811
        LDM  R3, 0x52D5
        LDM  R5, 0x124F
        JC   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB0A(R0)
        CMP  R3, R2
        MOV  R3, R7
        NOP
        LDM  R1, 0x0
        JC   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB0B(R0)
        LDM  R3, 0xFFFF
        LDM  R5, 0xF734
        SHL  R3, 0x13
        JN   hz4
        LDM  R7, 0x77
hz4:
        STD  R7, 0xB0C(R0)
        MOV  R5, R6
        SWAP R3, R5
        LDD  R5, 0x1A(R6)
        LDD  R2, 0x2(R3)
        STD  R2, 0xB0D(R0)
        PUSH R6
        LDD  R5, 0xE(R6)
        POP  R1
        ADD  R7, R7, R3
        ADD  R7, R4, R7
        LDM  R3, 0x97E
        LDD  R3, 0x3(R1)
        STD  R3, 0xB0E(R0)
        IADD R5, R6, 0x25
        STD  R2, 0xC(R5)
        LDD  R4, 0xA9E(R0)
        LDM  R2, 0x7E81
        NOP
        LDM  R5, 0xF159
        LDD  R5, 0x6(R4)
        STD  R5, 0xB0F(R0)
        IN   R2
        NOP
        NOP
        INC  R2
        STD  R2, 0xB10(R0)
        MOV  R5, R6
        SWAP R5, R2
        MOV  R5, R7
        LDM  R4, 0xFA2A
        STD  R3, 0xA(R2)
        SHL  R5, 0x18
        NOP
        LDD  R3, 0x1D(R6)
        LDD  R7, 0x16(R6)
        SWAP R5, R1
        STD  R1, 0xB11(R0)
        STD  R5, 0xB12(R0)
        LDM  R4, 0xFFFF
        LDM  R1, 0x4CAA
        SHL  R4, 0x6
        MOV  R7, R2
        NOP
        LDM  R1, 0x0
        JN   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB13(R0)
        ADD  R1, R3, R5
        MOV  R2, R3
        LDM  R2, 0x5316
        LDM  R7, 0x0
        JC   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB14(R0)
        SUB  R5, R3, R1
        MOV  R4, R2
        ADD  R2, R1, R4
        LDM  R4, 0x8AE5
        CMP  R3, R5
        LDM  R4, 0x0
        JN   hz7
        LDM  R4, 0x1
hz7:
        STD  R4, 0xB15(R0)
        IADD R3, R1, 0x6AF
        ADD  R7, R5, R3
        STD  R7, 0xB16(R0)
        LDM  R2, 0x1
        MOV  R2, R2
        INC  R2
        JN   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB17(R0)
        MOV  R3, R6
        SWAP R1, R3
        STD  R4, 0xD(R1)
        MOV  R5, R6
        SWAP R2, R5
        MOV  R1, R7
        LDM  R1, 0xB6C5
        ADD  R1, R1, R3
        STD  R3, 0xE(R2)
        PUSH R2
        POP  R5
        LDD  R4, 0x2(R6)
        ADD  R3, R4, R2
        LDM  R3, 0xBA23
        SUB  R1, R5, R4
        STD  R1, 0xB18(R0)
        INC  R5
        LDM  R2, 0x7D6F
        CMP  R5, R2
        LDM  R7, 0x0
        JC   hz9
        LDM  R7, 0x1
hz9:
        STD  R7, 0xB19(R0)
        SHL  R4, 0xF
        AND  R2, R4, R1
        STD  R2, 0xB1A(R0)
        IADD R1, R2, 0x58FF
        ADD  R3, R7, R2
        NOT  R1
        STD  R1, 0xB1B(R0)
        LDM  R4, 0x7FFF
        LDM  R3, 0x982
        ADD  R1, R4, R3
        NOP
        LDM  R5, 0xF81A
        NOP
        JN   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB1C(R0)
        PUSH R1
        LDM  R1, 0x7BF0
        POP  R2
        MOV  R5, R4
        OUT  R2
        MOV  R5, R6
        IADD R4, R4, 0x1D21
        LDD  R2, 0x8(R5)
        STD  R2, 0xB1D(R0)
        MOV  R3, R6
        SWAP R4, R3
        LDD  R7, 0x4(R6)
        STD  R7, 0xF(R4)
        LDD  R0, 0xA83(R0)
        ADD  R3, R2, R0
        LDM  R0, 0
        NOP
        MOV  R4, R7
        MOV  R4, R5
        SHL  R3, 0x7
        STD  R3, 0xB1E(R0)
        LDD  R7, 0xA8E(R0)
        MOV  R1, R2
        LDD  R1, 0x2(R6)
        STD  R3, 0xE(R7)
        LDD  R3, 0xA9F(R0)
        MOV  R4, R5
        MOV  R5, R2
        CMP  R3, R7
        LDM  R7, 0x0
        JN   hz11
        LDM  R7, 0x1
hz11:
        STD  R7, 0xB1F(R0)
        SWAP R2, R4
        NOP
        SUB  R7, R2, R4
        STD  R7, 0xB20(R0)
        AND  R4, R3, R5
        MOV  R7, R1
        NOP
        AND  R2, R5, R4
        STD  R2, 0xB21(R0)
        PUSH R7
        LDM  R7, 0x82D
        POP  R5
        OUT  R5
        IN   R2
        IADD R5, R5, 0xF96F
        MOV  R7, R5
        NOP
        PUSH R2
        POP  R3
        STD  R3, 0xB22(R0)
        SWAP R4, R5
        PUSH R5
        POP  R2
        STD  R2, 0xB23(R0)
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
0x00000921
0xE255FA25
0x0000092B
0xBD542F5F
0x0000090F
0x84F699D1
0x00000931
0x4EE87A7A
0x0000093C
0x79E8D822
0x00000909
0xBAC70793
0x00000936
0xF6EF81A9
0x00000920
0x044FCDCA
0x00000933
0xB1EB5FB7
0x0000090F
0x3DFDB8E1
0x0000093D
0x11D06131
0x0000090B
0x69C2C9AE
0x0000092F
0xFC7DE645
0x00000904
0x747D6A9E
0x00000918
0xF75C59C0
0x0000093D
0x2B674E3B
