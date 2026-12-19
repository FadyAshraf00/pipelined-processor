; ==========================================================================
; Program 422: Hazard matrix 62
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=1  R4=93E  R5=910  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): FFFFAF8D 0 0 1 93E 910 0
;   instructions executed: 270
; ==========================================================================
; Hazard matrix 62
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF1AE
        LDM  R2, 0xEFCF
        LDM  R3, 0x2607
        LDM  R4, 0x5ABE
        LDM  R5, 0xB6EE
        LDM  R7, 0xCF30
        INC  R2
        IADD R5, R5, 0x2439
        ADD  R5, R7, R2
        STD  R5, 0xB00(R0)
        INC  R5
        LDM  R7, 0xFF47
        ADD  R7, R7, R3
        ADD  R4, R1, R2
        STD  R5, 0x2D(R6)
        SUB  R3, R4, R2
        NOP
        LDM  R2, 0x8E3E
        MOV  R5, R7
        LDM  R4, 0x0
        JZ   hz1
        LDM  R4, 0x77
hz1:
        STD  R4, 0xB01(R0)
        IADD R4, R3, 0x42C1
        LDM  R2, 0x612C
        MOV  R2, R4
        INT  1
        JN   hz2
        LDM  R3, 0x77
hz2:
        STD  R3, 0xB02(R0)
        LDM  R7, 0x1
        MOV  R7, R7
        SHL  R7, 0x4
        MOV  R1, R5
        NOP
        LDM  R3, 0x0
        JN   hz3
        LDM  R3, 0x77
hz3:
        STD  R3, 0xB03(R0)
        ADD  R7, R6, R0
        NOP
        LDD  R1, 0xB(R7)
        STD  R1, 0xB04(R0)
        PUSH R6
        LDD  R2, 0xD(R6)
        POP  R5
        LDM  R3, 0x956A
        MOV  R4, R1
        LDD  R2, 0x6(R5)
        STD  R2, 0xB05(R0)
        MOV  R3, R6
        MOV  R1, R2
        STD  R5, 0xD(R3)
        SHR  R5, 0x16
        ADD  R7, R2, R2
        ADD  R1, R2, R1
        SHR  R5, 0x11
        STD  R5, 0xB06(R0)
        SWAP R2, R7
        ADD  R5, R2, R1
        LDD  R4, 0xA(R6)
        SHR  R7, 0x1
        STD  R7, 0xB07(R0)
        LDM  R1, 0x940
        MOV  R3, R4
        LDD  R7, 0x18(R6)
        STD  R5, 0xF(R1)
        ADD  R3, R6, R0
        LDM  R2, 0x6DA1
        ADD  R5, R2, R5
        NOP
        LDD  R4, 0x3(R3)
        STD  R4, 0xB08(R0)
        ADD  R4, R2, R7
        IADD R7, R1, 0x1881
        ADD  R2, R5, R5
        NOT  R4
        STD  R4, 0xB09(R0)
        LDM  R4, 0x905
        IADD R2, R5, 0xA519
        LDD  R5, 0xB(R4)
        STD  R5, 0xB0A(R0)
        SWAP R2, R1
        MOV  R7, R3
        NOP
        ADD  R5, R5, R1
        STD  R5, 0xB0B(R0)
        INC  R3
        IADD R5, R3, 0xD8B5
        STD  R5, 0xB0C(R0)
        INC  R5
        IADD R4, R5, 0xB65D
        STD  R4, 0xB0D(R0)
        ADD  R2, R5, R7
        LDD  R7, 0x1D(R6)
        MOV  R3, R7
        INC  R2
        STD  R2, 0xB0E(R0)
        IN   R1
        STD  R5, 0xD(R1)
        IADD R4, R3, 0x4690
        NOP
        ADD  R7, R7, R5
        MOV  R3, R2
        AND  R2, R3, R4
        STD  R2, 0xB0F(R0)
        SUB  R2, R7, R3
        IADD R4, R1, 0x448F
        SWAP R4, R2
        STD  R4, 0xB10(R0)
        STD  R2, 0xB11(R0)
        SHR  R5, 0x6
        IADD R7, R1, 0x51E6
        SUB  R7, R3, R5
        STD  R7, 0xB12(R0)
        LDD  R7, 0xA8C(R0)
        STD  R5, 0x8(R7)
        PUSH R6
        IADD R3, R7, 0x198
        ADD  R7, R3, R5
        POP  R1
        MOV  R7, R2
        LDM  R2, 0xA883
        IADD R5, R4, 0x8CDA
        LDD  R4, 0x4(R1)
        STD  R4, 0xB13(R0)
        SUB  R5, R3, R7
        LDM  R3, 0xB0DA
        IADD R7, R4, 0x9560
        IADD R4, R5, 0x2903
        STD  R4, 0xB14(R0)
        SWAP R5, R3
        IADD R1, R5, 0x8909
        AND  R7, R3, R4
        STD  R7, 0xB15(R0)
        LDM  R0, 0x2FE0
        ADD  R5, R2, R0
        LDM  R0, 0
        LDM  R2, 0x221B
        IADD R2, R3, 0x9C3E
        AND  R3, R5, R7
        STD  R3, 0xB16(R0)
        IADD R7, R5, 0xF28B
        MOV  R2, R7
        MOV  R7, R1
        NOP
        LDM  R3, 0x0
        JC   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB17(R0)
        AND  R2, R5, R7
        NOP
        LDM  R5, 0x0
        JC   hz5
        LDM  R5, 0x77
hz5:
        STD  R5, 0xB18(R0)
        LDM  R3, 0x63C9
        LDD  R5, 0x2(R6)
        NOP
        ADD  R4, R7, R7
        SWAP R1, R3
        STD  R1, 0xB19(R0)
        STD  R3, 0xB1A(R0)
        LDM  R4, 0x7FFF
        LDM  R7, 0xC2A1
        IADD R3, R4, 0x68D2
        NOP
        LDM  R2, 0x58D5
        LDM  R7, 0x0
        JC   hz6
        LDM  R7, 0x77
hz6:
        STD  R7, 0xB1B(R0)
        MOV  R5, R4
        LDM  R7, 0xC7BA
        LDM  R1, 0x5C09
        LDM  R7, 0x37B0
        INC  R5
        STD  R5, 0xB1C(R0)
        IN   R5
        NOP
        ADD  R3, R2, R4
        ADD  R3, R3, R5
        STD  R3, 0xB1D(R0)
        IADD R7, R1, 0xF469
        NOP
        MOV  R1, R2
        PUSH R7
        POP  R1
        STD  R1, 0xB1E(R0)
        NOT  R1
        LDD  R4, 0x1(R6)
        IADD R5, R2, 0xC472
        LDM  R3, 0x8273
        OUT  R1
        LDM  R3, 0x4759
        NOP
        LDD  R2, 0x4(R6)
        NOP
        IADD R1, R3, 0x7DD2
        STD  R1, 0xB1F(R0)
        NOT  R5
        NOP
        AND  R1, R5, R4
        STD  R1, 0xB20(R0)
        LDM  R7, 0xFFFF
        LDM  R2, 0xF343
        CMP  R7, R2
        INT  1
        JZ   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB21(R0)
        IADD R1, R7, 0x9FBC
        JZ   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB22(R0)
        LDM  R1, 0x1
        MOV  R4, R1
        SHR  R1, 0x8
        JZ   hz9
        LDM  R7, 0x77
hz9:
        STD  R7, 0xB23(R0)
        IN   R4
        IADD R3, R5, 0x68B1
        LDD  R2, 0x5(R4)
        STD  R2, 0xB24(R0)
        SHR  R3, 0xE
        MOV  R4, R3
        STD  R4, 0xB25(R0)
        ADD  R4, R6, R0
        NOP
        NOP
        STD  R3, 0x0(R4)
        LDD  R5, 0xA84(R0)
        ADD  R7, R7, R4
        STD  R3, 0x7(R5)
        IADD R4, R6, 0x3E
        LDD  R7, 0x8(R4)
        STD  R7, 0xB26(R0)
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
0x00000925
0xC7C096D9
0x0000092B
0x8B7D588B
0x00000910
0xC3D715CC
0x00000914
0x41547EB1
0x00000938
0xE351F072
0x0000092C
0x58F2F083
0x00000921
0xE196CE6E
0x0000093F
0xF4CAE27C
0x00000929
0xC4A882EE
0x00000905
0x06798501
0x0000090A
0x5A3E4AAA
0x00000924
0xB56348A9
0x00000917
0x26D91AE1
0x00000900
0x53B07428
0x00000909
0x09909482
0x00000931
0xD8CA9BEA
