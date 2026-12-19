; ==========================================================================
; Program 402: Hazard matrix 42
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFF8889  R2=1  R3=0  R4=77  R5=900  R6=900  R7=900
;   SP=FFF  Flags(C N Z)=001  OUT(7): 321C FFFF8889 1 0 77 900 900
;   instructions executed: 282
; ==========================================================================
; Hazard matrix 42
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x8F81
        LDM  R2, 0x7315
        LDM  R3, 0xE28E
        LDM  R4, 0x8230
        LDM  R5, 0x2030
        LDM  R7, 0xB7E6
        PUSH R5
        POP  R2
        MOV  R7, R4
        PUSH R2
        POP  R1
        STD  R1, 0xB00(R0)
        LDM  R5, 0x8000
        LDM  R7, 0x4BD6
        CMP  R5, R7
        NOP
        INT  0
        JC   hz1
        LDM  R2, 0x77
hz1:
        STD  R2, 0xB01(R0)
        AND  R7, R4, R2
        NOP
        LDM  R2, 0xBED0
        JN   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB02(R0)
        INC  R5
        INT  0
        ADD  R3, R4, R5
        STD  R3, 0xB03(R0)
        SHL  R3, 0x1B
        LDM  R7, 0xDD58
        NOP
        SUB  R1, R2, R3
        STD  R1, 0xB04(R0)
        LDD  R7, 0xA99(R0)
        IADD R2, R2, 0xEAB0
        MOV  R3, R1
        IADD R1, R2, 0x47A6
        PUSH R7
        POP  R5
        STD  R5, 0xB05(R0)
        LDM  R1, 0x4A3D
        IADD R5, R2, 0xD922
        ADD  R3, R2, R1
        STD  R3, 0xB06(R0)
        LDD  R2, 0xA8B(R0)
        IADD R3, R7, 0x4CB5
        IADD R5, R1, 0xD609
        INC  R2
        STD  R2, 0xB07(R0)
        AND  R2, R4, R7
        NOP
        IADD R3, R5, 0xB49E
        NOT  R2
        STD  R2, 0xB08(R0)
        LDD  R2, 0xA89(R0)
        SUB  R3, R5, R2
        STD  R3, 0xB09(R0)
        ADD  R3, R7, R1
        NOT  R3
        STD  R3, 0xB0A(R0)
        LDD  R0, 0xA9D(R0)
        ADD  R4, R0, R3
        LDM  R0, 0
        ADD  R5, R7, R3
        NOP
        MOV  R1, R4
        STD  R1, 0xB0B(R0)
        IADD R4, R1, 0x6257
        LDM  R1, 0x0
        JZ   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB0C(R0)
        LDM  R4, 0x93A
        IADD R5, R3, 0x9A42
        NOP
        LDD  R7, 0x1D(R6)
        LDD  R1, 0xD(R4)
        STD  R1, 0xB0D(R0)
        SWAP R4, R5
        MOV  R3, R5
        MOV  R7, R5
        SWAP R2, R4
        STD  R2, 0xB0E(R0)
        STD  R4, 0xB0F(R0)
        INC  R4
        NOT  R4
        STD  R4, 0xB10(R0)
        LDM  R2, 0x321C
        LDM  R3, 0x2D6
        OUT  R2
        MOV  R1, R6
        ADD  R2, R3, R2
        STD  R4, 0x1(R1)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB11(R0)
        STD  R4, 0xB12(R0)
        CMP  R4, R4
        LDM  R5, 0x55E8
        LDM  R1, 0x0
        JN   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB13(R0)
        AND  R2, R7, R4
        SHR  R2, 0xF
        STD  R2, 0xB14(R0)
        ADD  R2, R3, R5
        LDD  R4, 0xD(R6)
        SUB  R4, R7, R2
        STD  R4, 0xB15(R0)
        IN   R5
        MOV  R7, R4
        ADD  R3, R3, R2
        STD  R4, 0x3(R5)
        ADD  R3, R5, R2
        ADD  R1, R7, R1
        ADD  R4, R4, R1
        IADD R4, R4, 0x7E
        SHL  R3, 0xE
        STD  R3, 0xB16(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB17(R0)
        LDM  R2, 0x1
        LDM  R4, 0xE9F7
        ADD  R2, R2, R4
        INT  1
        LDM  R2, 0x0
        JC   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB18(R0)
        IADD R4, R2, 0xF6A9
        LDM  R3, 0xE721
        NOP
        MOV  R7, R4
        STD  R7, 0xB19(R0)
        SHR  R4, 0x1C
        STD  R4, 0x25(R6)
        IN   R7
        LDM  R3, 0xF568
        ADD  R3, R1, R5
        ADD  R3, R7, R3
        STD  R3, 0xB1A(R0)
        ADD  R3, R6, R0
        LDM  R1, 0xA77E
        LDM  R2, 0x6C9A
        LDD  R7, 0x1(R6)
        STD  R2, 0x3(R3)
        ADD  R7, R3, R4
        LDM  R2, 0xE1E9
        MOV  R3, R5
        NOT  R7
        STD  R7, 0xB1B(R0)
        SHR  R1, 0x1E
        ADD  R2, R2, R1
        STD  R2, 0xB1C(R0)
        SHL  R7, 0x14
        LDM  R5, 0xEC14
        LDM  R2, 0x913E
        AND  R4, R7, R2
        STD  R4, 0xB1D(R0)
        NOT  R4
        MOV  R1, R5
        LDD  R3, 0x3(R6)
        IADD R1, R4, 0x6FAF
        STD  R1, 0xB1E(R0)
        LDM  R7, 0x8000
        LDM  R7, 0x52A5
        INC  R7
        MOV  R1, R7
        MOV  R4, R5
        LDM  R2, 0xA509
        LDM  R3, 0x0
        JC   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB1F(R0)
        MOV  R7, R6
        SWAP R4, R7
        LDD  R7, 0xE(R4)
        STD  R7, 0xB20(R0)
        IADD R1, R6, 0x1E
        IADD R4, R4, 0xC93
        LDM  R2, 0x56
        MOV  R5, R4
        LDD  R2, 0x3(R1)
        STD  R2, 0xB21(R0)
        LDM  R5, 0x1
        MOV  R4, R5
        CMP  R5, R4
        MOV  R3, R4
        NOP
        LDM  R4, 0x2141
        LDM  R7, 0x0
        JN   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB22(R0)
        PUSH R5
        POP  R3
        CMP  R3, R7
        LDM  R1, 0x0
        JC   hz8
        LDM  R1, 0x1
hz8:
        STD  R1, 0xB23(R0)
        MOV  R2, R6
        SWAP R4, R2
        LDM  R2, 0x8889
        STD  R1, 0x2(R4)
        PUSH R6
        NOP
        POP  R7
        LDD  R3, 0x13(R6)
        LDD  R3, 0x8(R7)
        STD  R3, 0xB24(R0)
        MOV  R1, R2
        NOP
        LDD  R2, 0xB(R6)
        ADD  R2, R4, R7
        STD  R1, 0x3E(R6)
        SWAP R5, R7
        STD  R5, 0x1E(R6)
        MOV  R2, R6
        SWAP R7, R2
        LDD  R4, 0xA(R7)
        STD  R4, 0xB25(R0)
        AND  R4, R2, R5
        LDM  R4, 0x0
        JN   hz9
        LDM  R4, 0x77
hz9:
        STD  R4, 0xB26(R0)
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
0xE885761E
0x00000917
0x49D21049
0x0000092F
0xCB4B7FA6
0x0000092C
0x666FDAEE
0x0000093E
0xEFABA280
0x00000905
0x8CC00FF3
0x0000090F
0xD84298A4
0x00000916
0x8863B2CD
0x00000935
0x5061AFC3
0x00000935
0xB1E4EAF5
0x0000093B
0x23680F8E
0x00000920
0x3532F590
0x00000918
0x493B315E
0x00000913
0xEC6CE3C0
0x00000925
0x0183995C
0x00000916
0xB3D9D249
