; ==========================================================================
; Program 373: Hazard matrix 13
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFA14F  R2=B1E  R3=10C  R4=52C  R5=77  R6=900  R7=45D8
;   SP=FFF  Flags(C N Z)=000  OUT(6): FFFFA14F B1E 10C 52C 77 45D8
;   instructions executed: 271
; ==========================================================================
; Hazard matrix 13
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x9405
        LDM  R2, 0x6E95
        LDM  R3, 0xE4F7
        LDM  R4, 0xAD68
        LDM  R5, 0xCFC9
        LDM  R7, 0x8675
        LDD  R7, 0xA82(R0)
        LDM  R5, 0x186C
        LDD  R5, 0x19(R6)
        LDD  R3, 0xC(R7)
        STD  R3, 0xB00(R0)
        LDM  R1, 0x16E2
        CALL hz_add
        STD  R5, 0xB01(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB02(R0)
        INC  R5
        IADD R7, R2, 0x3943
        LDM  R3, 0xA279
        MOV  R3, R2
        SWAP R5, R4
        STD  R4, 0xB03(R0)
        STD  R5, 0xB04(R0)
        LDM  R2, 0x8000
        LDM  R1, 0xACFA
        SHR  R2, 0x4
        LDM  R1, 0x18A4
        MOV  R7, R1
        LDM  R7, 0xB788
        JZ   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB05(R0)
        SHL  R2, 0xA
        ADD  R5, R2, R1
        STD  R5, 0xB06(R0)
        LDM  R7, 0xD6B4
        PUSH R7
        POP  R4
        STD  R4, 0xB07(R0)
        SHL  R1, 0x5
        AND  R5, R2, R1
        STD  R5, 0xB08(R0)
        ADD  R7, R5, R5
        SWAP R1, R7
        STD  R1, 0xB09(R0)
        STD  R7, 0xB0A(R0)
        MOV  R5, R6
        LDD  R7, 0x2(R5)
        STD  R7, 0xB0B(R0)
        NOT  R5
        LDD  R2, 0x14(R6)
        ADD  R4, R4, R1
        NOP
        ADD  R7, R2, R5
        STD  R7, 0xB0C(R0)
        LDM  R5, 0x3233
        LDM  R2, 0xE433
        INC  R5
        STD  R5, 0xB0D(R0)
        SHL  R4, 0x5
        ADD  R2, R2, R3
        LDM  R1, 0x6063
        IADD R7, R7, 0xC73A
        STD  R4, 0x25(R6)
        IN   R7
        NOP
        NOP
        ADD  R2, R5, R2
        AND  R1, R7, R5
        STD  R1, 0xB0E(R0)
        LDM  R3, 0x7FFF
        MOV  R2, R3
        NOT  R3
        LDM  R1, 0x7176
        MOV  R1, R4
        LDM  R4, 0x2966
        LDM  R2, 0x0
        JC   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB0F(R0)
        PUSH R3
        POP  R7
        SUB  R3, R7, R2
        STD  R3, 0xB10(R0)
        SWAP R5, R4
        CMP  R4, R5
        LDM  R1, 0x0
        JZ   hz3
        LDM  R1, 0x1
hz3:
        STD  R1, 0xB11(R0)
        SWAP R4, R7
        MOV  R3, R2
        MOV  R2, R5
        AND  R1, R4, R2
        STD  R1, 0xB12(R0)
        LDM  R4, 0x91B
        MOV  R3, R1
        ADD  R2, R2, R2
        MOV  R2, R7
        STD  R1, 0x6(R4)
        NOT  R2
        LDM  R7, 0xBEC8
        LDD  R7, 0x1C(R6)
        MOV  R4, R2
        STD  R4, 0xB13(R0)
        SHR  R3, 0xB
        ADD  R4, R7, R2
        NOP
        NOP
        SHR  R3, 0x1A
        STD  R3, 0xB14(R0)
        INC  R5
        NOP
        MOV  R4, R5
        JZ   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB15(R0)
        LDD  R2, 0xA89(R0)
        MOV  R5, R2
        STD  R5, 0xB16(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB17(R0)
        MOV  R2, R6
        SWAP R7, R2
        MOV  R5, R2
        MOV  R5, R1
        LDD  R2, 0x15(R6)
        STD  R4, 0xC(R7)
        MOV  R5, R6
        SWAP R1, R5
        MOV  R7, R5
        LDD  R3, 0x3(R6)
        ADD  R4, R2, R5
        STD  R3, 0x5(R1)
        INC  R7
        MOV  R2, R3
        ADD  R5, R2, R4
        LDD  R1, 0x10(R6)
        INC  R7
        STD  R7, 0xB18(R0)
        SHR  R1, 0xC
        IADD R3, R2, 0x9F97
        IADD R3, R7, 0x34D2
        IADD R4, R1, 0x6029
        STD  R4, 0xB19(R0)
        SHR  R5, 0xA
        SWAP R4, R5
        STD  R4, 0xB1A(R0)
        STD  R5, 0xB1B(R0)
        IN   R1
        NOP
        IADD R4, R1, 0x1439
        STD  R4, 0xB1C(R0)
        LDM  R7, 0x1
        MOV  R7, R7
        NOT  R7
        NOP
        NOP
        LDM  R3, 0x66C9
        INT  0
        LDM  R2, 0x0
        JN   hz5
        LDM  R2, 0x77
hz5:
        STD  R2, 0xB1D(R0)
        PUSH R6
        MOV  R1, R4
        POP  R5
        LDM  R2, 0xD026
        NOP
        LDM  R2, 0x418C
        STD  R2, 0x2(R5)
        PUSH R3
        LDM  R1, 0xAC
        POP  R2
        IADD R1, R7, 0x9F0E
        ADD  R7, R2, R4
        STD  R7, 0xB1E(R0)
        IN   R7
        PUSH R7
        POP  R4
        STD  R4, 0xB1F(R0)
        NOT  R2
        NOP
        SUB  R7, R5, R2
        STD  R7, 0xB20(R0)
        IADD R1, R6, 0x7
        ADD  R4, R7, R2
        MOV  R2, R5
        STD  R5, 0x5(R1)
        SHL  R2, 0x15
        ADD  R3, R4, R2
        STD  R3, 0xB21(R0)
        IADD R4, R5, 0xEB7B
        INT  1
        MOV  R1, R4
        STD  R1, 0xB22(R0)
        MOV  R2, R3
        AND  R5, R2, R4
        STD  R5, 0xB23(R0)
        IN   R3
        ADD  R7, R5, R5
        MOV  R2, R7
        LDM  R7, 0x42F8
        STD  R1, 0x9(R3)
        LDM  R3, 0xEA5E
        IADD R1, R3, 0xFC94
        STD  R1, 0xB24(R0)
        LDM  R7, 0x91F
        ADD  R4, R3, R5
        IADD R5, R4, 0x3795
        LDD  R5, 0x6(R7)
        STD  R5, 0xB25(R0)
        CMP  R3, R4
        LDM  R2, 0x6F17
        LDM  R2, 0x4B5
        JZ   hz6
        LDM  R1, 0x77
hz6:
        STD  R1, 0xB26(R0)
        PUSH R4
        MOV  R3, R1
        POP  R7
        ADD  R4, R3, R2
        INC  R7
        STD  R7, 0xB27(R0)
        LDM  R0, 0xA0D8
        IADD R7, R2, 0x4123
        ADD  R1, R3, R0
        LDM  R0, 0
        MOV  R5, R3
        MOV  R3, R7
        LDM  R2, 0xB1E
        AND  R3, R4, R1
        STD  R3, 0xB28(R0)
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
0x00000927
0x082528EB
0x00000924
0x57CEB01B
0x0000091C
0x292A99C7
0x00000901
0x6D7B4776
0x00000930
0x572C7B39
0x0000091C
0x6845EC80
0x00000922
0x0D461610
0x0000092A
0x77CA6C27
0x00000932
0x6D610B3D
0x00000920
0xE9BF4E29
0x0000091F
0xC4AACF8E
0x0000093E
0xEE5113E8
0x00000902
0x17BF175B
0x00000936
0x2F426494
0x00000916
0xD1141B91
0x0000093E
0x87EE48F8
