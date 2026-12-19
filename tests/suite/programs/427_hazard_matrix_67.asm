; ==========================================================================
; Program 427: Hazard matrix 67
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4559  R2=3326  R3=92A  R4=455A  R5=455A  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(6): 4559 3326 92A 455A 455A 0
;   instructions executed: 277
; ==========================================================================
; Hazard matrix 67
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x7AA8
        LDM  R2, 0x961D
        LDM  R3, 0x867D
        LDM  R4, 0xE723
        LDM  R5, 0x96AB
        LDM  R7, 0x82AA
        IADD R3, R5, 0x316A
        MOV  R1, R7
        MOV  R2, R7
        NOP
        INT  0
        JZ   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB00(R0)
        SUB  R2, R5, R7
        MOV  R5, R7
        IADD R3, R2, 0x9704
        STD  R3, 0xB01(R0)
        SHR  R2, 0x1F
        MOV  R2, R5
        LDM  R3, 0x3816
        NOP
        JZ   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB02(R0)
        LDM  R0, 0xCE5F
        MOV  R1, R3
        ADD  R4, R0, R1
        LDM  R0, 0
        IADD R1, R2, 0x81D4
        LDM  R1, 0x2148
        MOV  R2, R1
        SWAP R4, R2
        STD  R2, 0xB03(R0)
        STD  R4, 0xB04(R0)
        IADD R3, R2, 0xDD32
        MOV  R3, R5
        JC   hz3
        LDM  R1, 0x77
hz3:
        STD  R1, 0xB05(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB06(R0)
        LDM  R5, 0x900
        IADD R4, R7, 0x1E07
        MOV  R4, R1
        IADD R7, R3, 0x148
        LDD  R7, 0x9(R5)
        STD  R7, 0xB07(R0)
        MOV  R1, R6
        LDD  R5, 0x7(R6)
        IADD R3, R2, 0xD4C9
        NOP
        STD  R4, 0xE(R1)
        LDD  R0, 0xA97(R0)
        ADD  R7, R3, R0
        LDM  R0, 0
        MOV  R3, R5
        IADD R1, R5, 0x9C4
        NOP
        STD  R7, 0x35(R6)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB08(R0)
        IN   R5
        LDD  R4, 0x15(R6)
        STD  R7, 0xA(R5)
        SHL  R4, 0x1D
        NOT  R4
        STD  R4, 0xB09(R0)
        LDM  R5, 0x727F
        IADD R3, R2, 0xB068
        AND  R1, R5, R3
        STD  R1, 0xB0A(R0)
        LDD  R2, 0xA8A(R0)
        LDD  R7, 0x9(R2)
        STD  R7, 0xB0B(R0)
        IN   R2
        IADD R3, R1, 0x94ED
        MOV  R7, R5
        LDD  R7, 0xD(R2)
        STD  R7, 0xB0C(R0)
        IADD R3, R6, 0x20
        LDM  R1, 0xAAA5
        STD  R4, 0x9(R3)
        NOT  R4
        LDD  R1, 0x0(R6)
        LDD  R5, 0x3(R6)
        SHR  R4, 0x1A
        STD  R4, 0xB0D(R0)
        IN   R4
        NOP
        IADD R2, R5, 0xCD7A
        ADD  R3, R5, R3
        ADD  R2, R4, R2
        STD  R2, 0xB0E(R0)
        LDM  R7, 0xF28E
        LDD  R5, 0x19(R6)
        LDM  R4, 0x30D7
        NOP
        SUB  R3, R7, R1
        STD  R3, 0xB0F(R0)
        IADD R5, R3, 0x9771
        LDD  R7, 0x1(R6)
        NOT  R5
        STD  R5, 0xB10(R0)
        ADD  R7, R1, R4
        ADD  R3, R1, R3
        ADD  R2, R1, R5
        IADD R4, R5, 0x9E2E
        ADD  R3, R2, R7
        STD  R3, 0xB11(R0)
        INC  R7
        INT  1
        MOV  R1, R7
        STD  R1, 0xB12(R0)
        SHL  R1, 0x11
        LDM  R4, 0xB9DD
        LDM  R2, 0x4364
        LDM  R2, 0x55F9
        PUSH R1
        POP  R4
        STD  R4, 0xB13(R0)
        IADD R3, R1, 0x82B7
        NOP
        LDD  R2, 0x5(R6)
        LDD  R5, 0x1E(R6)
        NOT  R3
        STD  R3, 0xB14(R0)
        IADD R4, R6, 0x29
        STD  R2, 0xC(R4)
        SUB  R1, R3, R5
        SUB  R3, R1, R5
        STD  R3, 0xB15(R0)
        LDM  R1, 0x51E7
        CALL hz_add
        STD  R5, 0xB16(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB17(R0)
        ADD  R1, R6, R0
        ADD  R2, R4, R2
        LDD  R4, 0x5(R1)
        STD  R4, 0xB18(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB19(R0)
        SWAP R3, R7
        ADD  R7, R5, R4
        IADD R7, R3, 0x7039
        STD  R7, 0xB1A(R0)
        ADD  R3, R1, R5
        MOV  R1, R2
        LDD  R4, 0x1F(R6)
        STD  R3, 0xD(R6)
        LDM  R3, 0x912
        MOV  R4, R1
        LDD  R4, 0x9(R3)
        STD  R4, 0xB1B(R0)
        LDM  R7, 0x378B
        LDD  R2, 0x1B(R6)
        ADD  R1, R3, R3
        LDD  R3, 0xB(R6)
        SUB  R2, R5, R7
        STD  R2, 0xB1C(R0)
        SWAP R3, R4
        SHL  R3, 0x14
        STD  R3, 0xB1D(R0)
        SHR  R7, 0x1D
        LDD  R2, 0x0(R6)
        NOP
        ADD  R2, R1, R7
        STD  R2, 0xB1E(R0)
        IADD R7, R4, 0x32AF
        MOV  R5, R7
        JC   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB1F(R0)
        IN   R2
        LDD  R4, 0x2(R2)
        STD  R4, 0xB20(R0)
        NOT  R3
        IADD R7, R4, 0x7BE8
        NOP
        ADD  R2, R5, R1
        AND  R5, R3, R5
        STD  R5, 0xB21(R0)
        LDM  R1, 0xFFFF
        LDM  R7, 0x22AD
        SETC
        LDM  R5, 0xCBD9
        NOP
        INT  0
        LDM  R3, 0x0
        JN   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB22(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB23(R0)
        NOT  R1
        NOT  R1
        STD  R1, 0xB24(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB25(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB26(R0)
        STD  R4, 0xB27(R0)
        LDD  R3, 0xA94(R0)
        ADD  R1, R1, R4
        MOV  R5, R4
        STD  R7, 0x6(R3)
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
0x0000091B
0xCE2ACA72
0x00000911
0xBD60031B
0x00000933
0xC43F3DF9
0x0000091A
0x872A7D99
0x0000091A
0x7C0821E7
0x00000903
0x328B3123
0x00000907
0x24C13BAF
0x00000904
0x20F601D7
0x00000915
0xDE7C3EBE
0x00000923
0xDD1DFCBC
0x0000092A
0x3112D134
0x00000918
0x5E3B3E11
0x0000093B
0xE439EAF5
0x0000093E
0x411823DD
0x00000913
0xA3111AB4
0x00000916
0x304ECCCF
