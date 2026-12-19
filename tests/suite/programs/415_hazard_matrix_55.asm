; ==========================================================================
; Program 415: Hazard matrix 55
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=92C  R2=F453A97A  R3=FFFF84F3  R4=900  R5=F4537E85  R6=900  R7=92C
;   SP=FFF  Flags(C N Z)=010  OUT(8): 0 9A0 92C F453A97A FFFF84F3 900 F4537E85 92C
;   instructions executed: 291
; ==========================================================================
; Hazard matrix 55
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xDD71
        LDM  R2, 0xDF88
        LDM  R3, 0x46E7
        LDM  R4, 0xCDAD
        LDM  R5, 0xE062
        LDM  R7, 0xAF08
        LDM  R4, 0x8000
        MOV  R4, R4
        IADD R7, R4, 0x19C1
        NOP
        NOP
        LDM  R1, 0x7AC9
        LDM  R3, 0x0
        JC   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB00(R0)
        PUSH R6
        LDD  R2, 0xB(R6)
        POP  R1
        LDM  R3, 0xB064
        MOV  R7, R2
        STD  R4, 0xF(R1)
        AND  R1, R2, R7
        NOP
        JN   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB01(R0)
        SUB  R7, R3, R5
        MOV  R1, R5
        MOV  R2, R3
        MOV  R3, R1
        AND  R1, R1, R7
        STD  R1, 0xB02(R0)
        LDD  R2, 0xA9B(R0)
        MOV  R7, R1
        LDD  R4, 0x11(R6)
        ADD  R5, R1, R7
        SWAP R7, R2
        STD  R7, 0xB03(R0)
        STD  R2, 0xB04(R0)
        SUB  R3, R4, R4
        LDM  R7, 0x2586
        SUB  R7, R7, R3
        STD  R7, 0xB05(R0)
        MOV  R2, R6
        SWAP R5, R2
        LDD  R1, 0xE(R5)
        STD  R1, 0xB06(R0)
        PUSH R7
        POP  R3
        CMP  R1, R3
        LDM  R7, 0x0
        JN   hz3
        LDM  R7, 0x1
hz3:
        STD  R7, 0xB07(R0)
        SUB  R2, R1, R1
        MOV  R1, R7
        LDD  R4, 0x6(R6)
        IADD R3, R1, 0xC410
        PUSH R2
        POP  R1
        STD  R1, 0xB08(R0)
        LDM  R1, 0x0
        LDM  R1, 0x3EE9
        AND  R7, R1, R1
        NOP
        INT  1
        LDM  R2, 0x0
        JZ   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB09(R0)
        PUSH R6
        POP  R1
        LDM  R3, 0xEC12
        STD  R5, 0x4(R1)
        SUB  R5, R3, R4
        ADD  R4, R5, R4
        STD  R4, 0xB0A(R0)
        SWAP R3, R5
        LDD  R4, 0xD(R6)
        SHL  R3, 0x6
        STD  R3, 0xB0B(R0)
        MOV  R2, R4
        LDM  R7, 0x7C3E
        MOV  R5, R3
        STD  R2, 0x1B(R6)
        MOV  R1, R6
        LDD  R4, 0xC(R1)
        STD  R4, 0xB0C(R0)
        SHL  R4, 0x8
        LDM  R2, 0x7824
        IADD R1, R7, 0xAD33
        OUT  R4
        LDD  R3, 0xA80(R0)
        ADD  R1, R2, R2
        IADD R1, R5, 0xCF07
        LDM  R5, 0xB5DB
        LDD  R4, 0xA(R3)
        STD  R4, 0xB0D(R0)
        LDM  R1, 0x8000
        LDM  R1, 0x67B9
        SHR  R1, 0x4
        LDM  R1, 0xE7C
        JN   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB0E(R0)
        IN   R2
        LDD  R1, 0xB(R6)
        LDM  R5, 0xA49D
        LDD  R4, 0x8(R2)
        STD  R4, 0xB0F(R0)
        NOT  R7
        LDM  R2, 0x6BB6
        IADD R5, R4, 0x46EE
        SUB  R4, R3, R7
        STD  R4, 0xB10(R0)
        LDD  R5, 0xA8D(R0)
        NOT  R5
        STD  R5, 0xB11(R0)
        ADD  R5, R1, R2
        NOP
        NOP
        SWAP R5, R2
        STD  R2, 0xB12(R0)
        STD  R5, 0xB13(R0)
        LDD  R0, 0xA95(R0)
        LDD  R2, 0x17(R6)
        ADD  R5, R7, R0
        LDM  R0, 0
        LDM  R3, 0x9775
        PUSH R5
        POP  R1
        STD  R1, 0xB14(R0)
        INC  R3
        ADD  R4, R1, R5
        NOP
        NOP
        SUB  R5, R3, R4
        STD  R5, 0xB15(R0)
        MOV  R7, R4
        ADD  R3, R4, R1
        LDM  R3, 0xA3D
        NOP
        SWAP R7, R5
        STD  R5, 0xB16(R0)
        STD  R7, 0xB17(R0)
        PUSH R6
        ADD  R5, R4, R7
        LDD  R7, 0x8(R6)
        POP  R1
        LDM  R3, 0xA0E1
        NOP
        STD  R3, 0x2(R1)
        PUSH R3
        IADD R2, R1, 0xB0FB
        NOP
        POP  R7
        LDM  R3, 0xEAC9
        CMP  R5, R7
        LDM  R4, 0x0
        JZ   hz6
        LDM  R4, 0x1
hz6:
        STD  R4, 0xB18(R0)
        IADD R5, R6, 0x8
        IADD R3, R4, 0xE727
        LDM  R1, 0x7A8D
        IADD R3, R7, 0x42B5
        LDD  R2, 0xF(R5)
        STD  R2, 0xB19(R0)
        PUSH R6
        MOV  R5, R2
        POP  R1
        LDD  R3, 0x5(R6)
        NOP
        LDD  R5, 0x7(R1)
        STD  R5, 0xB1A(R0)
        SWAP R2, R3
        LDD  R5, 0xC(R6)
        NOP
        SHR  R2, 0xE
        STD  R2, 0xB1B(R0)
        LDD  R0, 0xA97(R0)
        ADD  R3, R7, R0
        LDM  R0, 0
        MOV  R7, R5
        ADD  R4, R5, R5
        LDM  R1, 0x5248
        SWAP R3, R2
        STD  R2, 0xB1C(R0)
        STD  R3, 0xB1D(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB1E(R0)
        LDM  R1, 0x808C
        CALL hz_add
        STD  R5, 0xB1F(R0)
        LDM  R1, 0x69AC
        CALL hz_add
        STD  R5, 0xB20(R0)
        SHR  R7, 0x6
        NOP
        JZ   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB21(R0)
        LDM  R1, 0xFFFF
        LDM  R3, 0x3C3C
        SHL  R1, 0xA
        JZ   hz8
        LDM  R1, 0x77
hz8:
        STD  R1, 0xB22(R0)
        SHL  R4, 0x16
        MOV  R2, R1
        IADD R7, R4, 0x5A2E
        STD  R7, 0xB23(R0)
        NOT  R2
        NOT  R2
        STD  R2, 0xB24(R0)
        IN   R4
        LDM  R3, 0x758A
        LDD  R3, 0x14(R6)
        ADD  R2, R5, R2
        OUT  R4
        LDM  R1, 0xD408
        CALL hz_add
        STD  R5, 0xB25(R0)
        LDM  R1, 0x118A
        LDD  R7, 0xD(R6)
        NOT  R1
        STD  R1, 0xB26(R0)
        LDM  R7, 0x92C
        IADD R2, R5, 0x63A8
        STD  R2, 0xD(R7)
        LDM  R1, 0x1
        LDM  R3, 0x84F3
        SHR  R1, 0x1F
        MOV  R5, R2
        NOP
        LDM  R1, 0xDA8C
        INT  1
        JC   hz9
        LDM  R4, 0x77
hz9:
        STD  R4, 0xB27(R0)
        SWAP R1, R2
        IADD R2, R5, 0x2AF5
        NOP
        INC  R1
        STD  R1, 0xB28(R0)
        PUSH R6
        MOV  R1, R7
        POP  R4
        STD  R3, 0xB(R4)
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
0x0000093A
0x7773A916
0x00000919
0x8FE430E6
0x00000926
0xAB513D2A
0x0000093C
0xDA0A6AC2
0x0000092E
0x6E7DFA2C
0x00000923
0x62DF14DA
0x00000905
0x833D98DE
0x0000091B
0x1F3F5BC9
0x00000905
0x35EF1C08
0x00000939
0x71A8BD6C
0x00000909
0x22B43013
0x0000092D
0xF4533BD1
0x00000932
0x37DADF0E
0x00000914
0x71520D26
0x0000090B
0x4B367F4F
0x00000911
0x1C9E7992
