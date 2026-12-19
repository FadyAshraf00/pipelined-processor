; ==========================================================================
; Program 392: Hazard matrix 32
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=FFFF9886  R3=FFFF9886  R4=0  R5=924  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(7): FFFFEAEB 0 FFFF9886 FFFF9886 0 924 0
;   instructions executed: 272
; ==========================================================================
; Hazard matrix 32
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x7A4F
        LDM  R2, 0x2265
        LDM  R3, 0x4DC7
        LDM  R4, 0xBAC8
        LDM  R5, 0x8E35
        LDM  R7, 0x35BC
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB00(R0)
        MOV  R1, R6
        ADD  R3, R5, R5
        LDD  R3, 0xD(R1)
        STD  R3, 0xB01(R0)
        ADD  R1, R6, R0
        MOV  R2, R4
        LDM  R7, 0xE65A
        LDD  R5, 0x0(R1)
        STD  R5, 0xB02(R0)
        MOV  R3, R6
        SWAP R5, R3
        LDD  R4, 0x18(R6)
        MOV  R4, R1
        IADD R3, R7, 0x7E93
        LDD  R1, 0xA(R5)
        STD  R1, 0xB03(R0)
        IADD R1, R5, 0xFDDD
        MOV  R7, R1
        JZ   hz1
        LDM  R5, 0x77
hz1:
        STD  R5, 0xB04(R0)
        SWAP R7, R1
        IADD R3, R3, 0x323F
        ADD  R3, R3, R5
        ADD  R1, R5, R4
        STD  R7, 0x28(R6)
        INC  R7
        MOV  R1, R3
        LDM  R2, 0x404E
        LDM  R1, 0xC31D
        IADD R4, R7, 0x307C
        STD  R4, 0xB05(R0)
        MOV  R7, R6
        SWAP R7, R3
        STD  R7, 0x2(R3)
        MOV  R3, R5
        IADD R1, R1, 0x18AD
        LDD  R4, 0x10(R6)
        IADD R5, R4, 0x328E
        PUSH R3
        POP  R1
        STD  R1, 0xB06(R0)
        INC  R5
        ADD  R7, R7, R4
        MOV  R2, R5
        STD  R2, 0xB07(R0)
        ADD  R2, R5, R5
        NOP
        LDM  R3, 0xF5A2
        SUB  R7, R2, R7
        STD  R7, 0xB08(R0)
        LDM  R4, 0xFFFF
        LDM  R2, 0x8980
        SHL  R4, 0x14
        LDM  R2, 0x0
        JZ   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB09(R0)
        SHR  R1, 0x18
        JZ   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB0A(R0)
        INC  R3
        ADD  R1, R1, R1
        LDD  R7, 0x15(R6)
        SWAP R5, R3
        STD  R5, 0xB0B(R0)
        STD  R3, 0xB0C(R0)
        CMP  R7, R3
        LDM  R2, 0x0
        JZ   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB0D(R0)
        LDM  R1, 0xFFFF
        LDM  R7, 0x48AB
        SUB  R5, R1, R7
        JZ   hz5
        LDM  R4, 0x77
hz5:
        STD  R4, 0xB0E(R0)
        IADD R2, R4, 0xEA74
        LDM  R4, 0x5669
        ADD  R4, R4, R4
        LDD  R1, 0x10(R6)
        OUT  R2
        ADD  R5, R3, R4
        IADD R2, R1, 0x429
        CMP  R4, R5
        LDM  R3, 0x0
        JZ   hz6
        LDM  R3, 0x1
hz6:
        STD  R3, 0xB0F(R0)
        LDD  R5, 0xA81(R0)
        SWAP R7, R5
        STD  R7, 0xB10(R0)
        STD  R5, 0xB11(R0)
        SWAP R2, R5
        LDD  R3, 0x15(R6)
        IADD R7, R3, 0xD23
        AND  R5, R7, R2
        STD  R5, 0xB12(R0)
        LDM  R5, 0x0
        LDM  R2, 0x310C
        NOT  R5
        NOP
        LDM  R3, 0x0
        JZ   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB13(R0)
        CMP  R2, R4
        LDM  R5, 0x2432
        NOP
        JC   hz8
        LDM  R3, 0x77
hz8:
        STD  R3, 0xB14(R0)
        SHL  R2, 0xD
        ADD  R4, R4, R5
        IADD R4, R2, 0x4AC6
        STD  R4, 0xB15(R0)
        INC  R1
        INT  0
        SWAP R1, R7
        STD  R7, 0xB16(R0)
        STD  R1, 0xB17(R0)
        ADD  R1, R4, R3
        ADD  R4, R5, R4
        LDM  R7, 0xF9F9
        MOV  R4, R1
        STD  R4, 0xB18(R0)
        ADD  R7, R4, R1
        LDD  R1, 0x2(R6)
        IADD R4, R3, 0xAAC5
        AND  R5, R4, R7
        STD  R5, 0xB19(R0)
        IADD R7, R3, 0xA5C4
        MOV  R7, R1
        INT  1
        LDM  R4, 0x0
        JC   hz9
        LDM  R4, 0x77
hz9:
        STD  R4, 0xB1A(R0)
        LDD  R2, 0xA96(R0)
        NOP
        LDM  R7, 0x502
        ADD  R7, R1, R1
        LDD  R7, 0x2(R2)
        STD  R7, 0xB1B(R0)
        SHL  R2, 0x16
        MOV  R1, R5
        LDM  R4, 0x279
        MOV  R4, R3
        JN   hz10
        LDM  R7, 0x77
hz10:
        STD  R7, 0xB1C(R0)
        MOV  R4, R3
        MOV  R7, R3
        LDD  R1, 0xC(R6)
        NOT  R4
        STD  R4, 0xB1D(R0)
        AND  R3, R7, R4
        ADD  R4, R4, R5
        LDM  R7, 0x99A
        ADD  R7, R2, R3
        STD  R7, 0xB1E(R0)
        ADD  R1, R3, R4
        ADD  R3, R2, R7
        NOP
        SHL  R1, 0x19
        STD  R1, 0xB1F(R0)
        LDM  R2, 0x93F
        STD  R1, 0x2(R2)
        LDD  R0, 0xA83(R0)
        IADD R3, R3, 0x8926
        ADD  R2, R7, R3
        ADD  R5, R7, R0
        LDM  R0, 0
        STD  R5, 0x7(R6)
        SWAP R4, R1
        ADD  R2, R1, R5
        ADD  R3, R3, R2
        MOV  R7, R2
        AND  R1, R3, R4
        STD  R1, 0xB20(R0)
        MOV  R4, R6
        LDD  R3, 0x3(R4)
        STD  R3, 0xB21(R0)
        SUB  R5, R7, R4
        LDD  R3, 0x15(R6)
        INC  R5
        STD  R5, 0xB22(R0)
        MOV  R3, R6
        SWAP R3, R2
        LDM  R7, 0xF67D
        LDD  R3, 0x0(R6)
        ADD  R4, R3, R3
        STD  R4, 0xA(R2)
        PUSH R2
        LDD  R3, 0xA(R6)
        MOV  R4, R2
        POP  R5
        SUB  R1, R5, R1
        STD  R1, 0xB23(R0)
        SHR  R3, 0x8
        NOT  R3
        STD  R3, 0xB24(R0)
        SWAP R7, R4
        LDD  R1, 0x8(R6)
        ADD  R7, R1, R2
        IADD R2, R5, 0x8F86
        AND  R1, R5, R4
        STD  R1, 0xB25(R0)
        IADD R5, R6, 0x24
        LDM  R3, 0x771B
        LDM  R1, 0x8E5B
        ADD  R7, R7, R7
        LDD  R4, 0xD(R5)
        STD  R4, 0xB26(R0)
        ADD  R4, R2, R2
        INC  R4
        STD  R4, 0xB27(R0)
        MOV  R4, R6
        SWAP R3, R4
        ADD  R1, R5, R1
        LDD  R4, 0xF(R3)
        STD  R4, 0xB28(R0)
        PUSH R2
        ADD  R2, R4, R2
        POP  R3
        NOP
        LDD  R1, 0x1C(R6)
        NOP
        AND  R7, R3, R1
        STD  R7, 0xB29(R0)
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
0x00000900
0x24F5A762
0x00000902
0x10703909
0x00000905
0x909D70F7
0x00000916
0x51894C38
0x00000932
0x753CCA62
0x00000902
0x40334978
0x0000091D
0x538FE438
0x00000934
0x07884983
0x00000931
0x8E5F5E34
0x00000919
0xA04AA6A5
0x0000090D
0x052EF318
0x0000092B
0xCB070360
0x0000091D
0x6F853038
0x00000937
0xC4D50DF4
0x00000907
0xE43BF921
0x00000936
0xA656DB2B
