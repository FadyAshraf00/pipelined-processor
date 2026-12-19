; ==========================================================================
; Program 371: Hazard matrix 11
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFF549  R2=C47FFFFF  R3=900  R4=4509  R5=0  R6=900  R7=4225
;   SP=FFF  Flags(C N Z)=000  OUT(7): 85E76A06 FFFFF549 C47FFFFF 900 4509 0 4225
;   instructions executed: 268
; ==========================================================================
; Hazard matrix 11
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF49A
        LDM  R2, 0x765F
        LDM  R3, 0x20D0
        LDM  R4, 0xEFE9
        LDM  R5, 0xC621
        LDM  R7, 0x8438
        MOV  R4, R6
        ADD  R5, R3, R5
        MOV  R1, R5
        LDD  R5, 0x11(R6)
        LDD  R2, 0x6(R4)
        STD  R2, 0xB00(R0)
        ADD  R7, R2, R4
        ADD  R3, R1, R2
        IADD R5, R5, 0xF0AF
        NOP
        SUB  R3, R1, R7
        STD  R3, 0xB01(R0)
        LDM  R2, 0xFFFF
        MOV  R4, R2
        ADD  R5, R2, R4
        MOV  R4, R3
        MOV  R4, R2
        LDM  R7, 0x0
        JN   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB02(R0)
        LDD  R2, 0xA87(R0)
        IADD R7, R5, 0xCCF9
        LDD  R3, 0xD(R6)
        MOV  R3, R7
        OUT  R2
        LDM  R1, 0xEEC8
        CALL hz_add
        STD  R5, 0xB03(R0)
        IADD R5, R7, 0xFA4C
        LDD  R3, 0x4(R6)
        SUB  R2, R4, R5
        STD  R2, 0xB04(R0)
        LDD  R1, 0xA9B(R0)
        NOP
        NOP
        SHL  R1, 0x18
        STD  R1, 0xB05(R0)
        IN   R2
        ADD  R4, R3, R1
        PUSH R2
        POP  R1
        STD  R1, 0xB06(R0)
        CMP  R2, R3
        LDM  R5, 0xBD38
        MOV  R5, R4
        LDM  R7, 0x0
        JC   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB07(R0)
        ADD  R1, R4, R7
        NOP
        AND  R4, R1, R5
        STD  R4, 0xB08(R0)
        INC  R7
        LDM  R5, 0x0
        JN   hz3
        LDM  R5, 0x77
hz3:
        STD  R5, 0xB09(R0)
        LDM  R7, 0x921
        LDD  R1, 0x1D(R6)
        LDD  R2, 0x4(R7)
        STD  R2, 0xB0A(R0)
        SHL  R5, 0xB
        IADD R1, R3, 0xCEE0
        INC  R5
        STD  R5, 0xB0B(R0)
        INC  R5
        IADD R4, R7, 0x910C
        LDM  R3, 0xCB28
        LDM  R1, 0xEA6F
        STD  R5, 0x30(R6)
        LDM  R3, 0x354
        NOP
        LDD  R1, 0x1A(R6)
        MOV  R7, R3
        STD  R7, 0xB0C(R0)
        SUB  R1, R5, R5
        MOV  R4, R7
        PUSH R1
        POP  R3
        STD  R3, 0xB0D(R0)
        LDD  R5, 0xA89(R0)
        IADD R2, R7, 0x3C8
        LDD  R4, 0x1F(R6)
        LDD  R2, 0xE(R6)
        STD  R5, 0x0(R6)
        IADD R7, R1, 0xC42B
        NOP
        MOV  R4, R2
        SHR  R7, 0x3
        STD  R7, 0xB0E(R0)
        SHL  R7, 0x10
        SUB  R4, R2, R7
        STD  R4, 0xB0F(R0)
        MOV  R2, R1
        LDD  R7, 0x1B(R6)
        ADD  R4, R1, R3
        IADD R4, R2, 0xF3A8
        STD  R4, 0xB10(R0)
        LDM  R3, 0x1
        MOV  R4, R3
        INC  R3
        LDM  R3, 0xA01
        LDM  R3, 0xA301
        NOP
        INT  0
        LDM  R2, 0x0
        JC   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB11(R0)
        IADD R4, R7, 0x213D
        IADD R1, R7, 0xD711
        LDD  R3, 0xA(R6)
        MOV  R3, R7
        STD  R4, 0x7(R6)
        LDD  R0, 0xA89(R0)
        IADD R5, R1, 0xDDC7
        ADD  R7, R4, R0
        LDM  R0, 0
        IADD R3, R7, 0xCD82
        STD  R3, 0xB12(R0)
        SHL  R5, 0x10
        ADD  R1, R3, R2
        NOP
        INC  R5
        STD  R5, 0xB13(R0)
        IADD R7, R3, 0x3706
        INC  R7
        STD  R7, 0xB14(R0)
        AND  R3, R7, R4
        ADD  R4, R2, R1
        LDD  R1, 0x6(R6)
        ADD  R2, R3, R2
        STD  R2, 0xB15(R0)
        ADD  R7, R4, R4
        NOP
        IADD R1, R1, 0x1E13
        IADD R3, R7, 0x5BE8
        STD  R3, 0xB16(R0)
        LDM  R2, 0x7FFF
        LDM  R4, 0x1930
        AND  R2, R2, R4
        JZ   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB17(R0)
        ADD  R4, R5, R4
        LDM  R5, 0x597
        LDM  R3, 0x7957
        LDM  R1, 0x0
        JN   hz6
        LDM  R1, 0x77
hz6:
        STD  R1, 0xB18(R0)
        NOT  R2
        ADD  R1, R3, R7
        MOV  R1, R4
        SWAP R1, R2
        STD  R1, 0xB19(R0)
        STD  R2, 0xB1A(R0)
        IADD R1, R7, 0xC845
        NOP
        ADD  R5, R3, R1
        STD  R5, 0xB1B(R0)
        CMP  R5, R3
        LDM  R7, 0x4FF9
        MOV  R7, R5
        LDM  R3, 0x0
        JC   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB1C(R0)
        PUSH R6
        POP  R2
        NOP
        LDM  R3, 0x7B6A
        LDM  R1, 0xEBA1
        LDD  R3, 0xB(R2)
        STD  R3, 0xB1D(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB1E(R0)
        SHR  R7, 0x6
        NOP
        SHL  R7, 0x2
        STD  R7, 0xB1F(R0)
        PUSH R4
        ADD  R7, R5, R2
        ADD  R1, R4, R2
        POP  R3
        SHR  R3, 0x3
        STD  R3, 0xB20(R0)
        LDM  R2, 0x8000
        LDM  R4, 0x9186
        AND  R3, R2, R4
        MOV  R7, R2
        LDM  R5, 0x0
        JN   hz8
        LDM  R5, 0x77
hz8:
        STD  R5, 0xB21(R0)
        LDM  R1, 0x3592
        LDD  R3, 0x1(R6)
        AND  R4, R1, R5
        STD  R4, 0xB22(R0)
        SHL  R2, 0x4
        MOV  R3, R1
        LDD  R5, 0x11(R6)
        MOV  R7, R1
        SWAP R2, R4
        STD  R4, 0xB23(R0)
        STD  R2, 0xB24(R0)
        LDD  R0, 0xA83(R0)
        IADD R1, R7, 0xBFB7
        LDD  R4, 0xB(R6)
        ADD  R3, R0, R4
        LDM  R0, 0
        NOP
        NOT  R3
        STD  R3, 0xB25(R0)
        SWAP R3, R5
        MOV  R4, R7
        CMP  R3, R1
        LDM  R2, 0x0
        JN   hz9
        LDM  R2, 0x1
hz9:
        STD  R2, 0xB26(R0)
        INC  R4
        JN   hz10
        LDM  R2, 0x77
hz10:
        STD  R2, 0xB27(R0)
        SHL  R2, 0x17
        MOV  R5, R3
        NOT  R2
        STD  R2, 0xB28(R0)
        PUSH R6
        NOP
        NOP
        POP  R3
        IADD R7, R7, 0xC93
        LDM  R5, 0x598C
        LDD  R4, 0xA(R3)
        STD  R4, 0xB29(R0)
        LDM  R5, 0x4509
        SWAP R5, R4
        STD  R4, 0xB2A(R0)
        STD  R5, 0xB2B(R0)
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
0x0000090D
0x3D0DD574
0x00000902
0xCDBFA08F
0x0000093D
0x9855ECE8
0x00000908
0x85E76A06
0x00000929
0x6DB704C0
0x00000938
0x6793F997
0x00000937
0xF6604093
0x00000914
0x27B6458D
0x0000093D
0xE86CE0C2
0x0000092A
0xAA9E3422
0x00000930
0x11490D4A
0x0000091C
0x0C230C9E
0x00000915
0x9655389D
0x0000091D
0xCFCE51FB
0x0000091E
0x3D165EC9
0x00000904
0xAA94A745
