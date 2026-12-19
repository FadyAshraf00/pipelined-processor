; ==========================================================================
; Program 365: Hazard matrix 5
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFD41A  R2=2A82  R3=FFFF8EFD  R4=91A  R5=FCF7D20C  R6=900  R7=307E8D7
;   SP=FFF  Flags(C N Z)=000  OUT(7): 0 FFFFD41A 2A82 FFFF8EFD 91A FCF7D20C 307E8D7
;   instructions executed: 274
; ==========================================================================
; Hazard matrix 5
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x92B2
        LDM  R2, 0x6848
        LDM  R3, 0xCBCA
        LDM  R4, 0x7D7
        LDM  R5, 0x8F6A
        LDM  R7, 0x6A53
        LDM  R5, 0x7FFF
        LDM  R4, 0x66ED
        AND  R7, R5, R4
        MOV  R7, R2
        LDM  R1, 0x0
        JC   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB00(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB01(R0)
        STD  R4, 0xB02(R0)
        IN   R4
        IADD R7, R7, 0x2F1E
        MOV  R2, R1
        LDD  R2, 0x2(R4)
        STD  R2, 0xB03(R0)
        ADD  R2, R4, R5
        NOP
        JC   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB04(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB05(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB06(R0)
        STD  R4, 0xB07(R0)
        LDD  R3, 0xA87(R0)
        MOV  R7, R5
        STD  R3, 0x28(R6)
        LDM  R7, 0x1
        LDM  R2, 0x6763
        SHL  R7, 0x10
        LDM  R3, 0x73D1
        JZ   hz3
        LDM  R2, 0x77
hz3:
        STD  R2, 0xB08(R0)
        SUB  R2, R4, R5
        NOP
        NOP
        MOV  R5, R1
        LDM  R3, 0x0
        JN   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB09(R0)
        IN   R5
        LDM  R3, 0xD737
        LDD  R2, 0x5(R6)
        LDD  R2, 0xE(R5)
        STD  R2, 0xB0A(R0)
        INC  R4
        LDM  R1, 0xB69B
        IADD R5, R7, 0xEE4B
        ADD  R2, R1, R5
        AND  R5, R4, R2
        STD  R5, 0xB0B(R0)
        LDD  R5, 0xA8D(R0)
        PUSH R5
        POP  R1
        STD  R1, 0xB0C(R0)
        MOV  R7, R6
        LDM  R2, 0x529
        LDD  R1, 0x0(R7)
        STD  R1, 0xB0D(R0)
        SWAP R5, R3
        NOP
        SHL  R5, 0x1A
        STD  R5, 0xB0E(R0)
        SWAP R1, R7
        MOV  R1, R4
        LDD  R4, 0xB(R6)
        SHR  R7, 0x1C
        STD  R7, 0xB0F(R0)
        LDD  R5, 0xA97(R0)
        ADD  R3, R3, R2
        IADD R2, R7, 0xE80C
        LDM  R2, 0xE29A
        SWAP R3, R5
        STD  R3, 0xB10(R0)
        STD  R5, 0xB11(R0)
        NOT  R4
        NOP
        SWAP R4, R2
        STD  R2, 0xB12(R0)
        STD  R4, 0xB13(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB14(R0)
        STD  R4, 0xB15(R0)
        SUB  R1, R4, R5
        OUT  R1
        NOT  R7
        LDD  R3, 0x2(R6)
        ADD  R3, R5, R4
        SUB  R4, R7, R1
        STD  R4, 0xB16(R0)
        LDM  R7, 0x7FFF
        MOV  R7, R7
        AND  R5, R7, R7
        JC   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB17(R0)
        PUSH R6
        ADD  R4, R5, R5
        POP  R1
        NOP
        LDD  R3, 0x0(R1)
        STD  R3, 0xB18(R0)
        LDM  R7, 0x8000
        LDM  R3, 0x9E21
        NOT  R7
        MOV  R3, R2
        LDM  R7, 0xFD65
        LDM  R5, 0x0
        JC   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB19(R0)
        LDD  R3, 0xA9C(R0)
        LDM  R7, 0x6A54
        LDM  R7, 0x5C3
        MOV  R1, R7
        LDD  R2, 0x5(R3)
        STD  R2, 0xB1A(R0)
        LDD  R7, 0xA90(R0)
        IADD R1, R3, 0x21C1
        LDD  R3, 0x1(R7)
        STD  R3, 0xB1B(R0)
        IN   R1
        IADD R4, R2, 0x7E58
        ADD  R7, R5, R7
        ADD  R5, R4, R2
        ADD  R4, R4, R1
        STD  R4, 0xB1C(R0)
        IN   R7
        AND  R3, R7, R5
        STD  R3, 0xB1D(R0)
        LDM  R5, 0xD749
        INC  R5
        STD  R5, 0xB1E(R0)
        AND  R2, R5, R7
        INC  R2
        STD  R2, 0xB1F(R0)
        ADD  R1, R6, R0
        IADD R7, R7, 0x9546
        ADD  R3, R3, R7
        LDD  R2, 0xC(R1)
        STD  R2, 0xB20(R0)
        SUB  R5, R7, R4
        IADD R7, R1, 0x9981
        STD  R5, 0x1A(R6)
        LDM  R3, 0x1
        LDM  R4, 0xC0DA
        CMP  R3, R4
        LDM  R5, 0xE466
        MOV  R5, R2
        LDM  R7, 0x0
        JN   hz7
        LDM  R7, 0x77
hz7:
        STD  R7, 0xB21(R0)
        IN   R3
        ADD  R7, R4, R1
        ADD  R2, R2, R2
        STD  R5, 0x0(R3)
        SHL  R1, 0xA
        JN   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB22(R0)
        MOV  R1, R6
        ADD  R3, R3, R5
        IADD R2, R2, 0x653F
        LDM  R5, 0xF215
        LDD  R7, 0xE(R1)
        STD  R7, 0xB23(R0)
        MOV  R2, R4
        NOP
        NOP
        LDD  R1, 0x0(R6)
        SUB  R1, R1, R2
        STD  R1, 0xB24(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB25(R0)
        STD  R4, 0xB26(R0)
        SHR  R7, 0x12
        JC   hz9
        LDM  R1, 0x77
hz9:
        STD  R1, 0xB27(R0)
        IADD R3, R2, 0xC903
        STD  R3, 0x3F(R6)
        IN   R7
        LDD  R5, 0x1(R6)
        LDD  R4, 0xB(R6)
        MOV  R4, R3
        STD  R5, 0xD(R7)
        AND  R1, R5, R3
        AND  R3, R2, R1
        STD  R3, 0xB28(R0)
        IN   R5
        LDM  R1, 0x4EB7
        LDD  R1, 0x1D(R6)
        PUSH R5
        POP  R3
        STD  R3, 0xB29(R0)
        ADD  R4, R5, R7
        AND  R7, R5, R4
        STD  R7, 0xB2A(R0)
        ADD  R1, R4, R2
        IADD R7, R7, 0xB9E3
        IADD R4, R5, 0xFF7A
        LDM  R2, 0x22DF
        IADD R2, R1, 0x58A
        STD  R2, 0xB2B(R0)
        LDD  R0, 0xA83(R0)
        ADD  R3, R7, R1
        ADD  R5, R0, R2
        LDM  R0, 0
        IADD R2, R7, 0xE6DC
        LDM  R2, 0x2A82
        SUB  R7, R7, R5
        STD  R7, 0xB2C(R0)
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
0xA24824F8
0x0000093A
0xFCF7F868
0x00000933
0x30B954A0
0x0000090D
0x6A02F188
0x0000093D
0x17E361E6
0x00000933
0x5B82FE95
0x00000918
0xC22DF2FE
0x0000090B
0x564B945A
0x0000090E
0xA6BE47BB
0x0000091A
0xBEB47607
0x00000932
0x06004916
0x00000924
0x4B2EEC26
0x00000909
0xDFF61CA5
0x00000938
0xFCA8C5C0
0x00000937
0x00940B8B
0x00000912
0x7E95CED6
