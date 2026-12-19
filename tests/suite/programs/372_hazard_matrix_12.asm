; ==========================================================================
; Program 372: Hazard matrix 12
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=0  R5=A9143E88  R6=900  R7=1D90
;   SP=FFF  Flags(C N Z)=110  OUT(8): 86DA49A FFFFFFFF 0 0 0 0 A9143E88 1D90
;   instructions executed: 254
; ==========================================================================
; Hazard matrix 12
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x4266
        LDM  R2, 0x92E9
        LDM  R3, 0xCA9D
        LDM  R4, 0x1C8E
        LDM  R5, 0x54DB
        LDM  R7, 0xF6FB
        PUSH R5
        ADD  R7, R7, R4
        NOP
        POP  R2
        AND  R1, R2, R5
        STD  R1, 0xB00(R0)
        AND  R5, R3, R5
        NOP
        LDM  R1, 0x9917
        LDM  R1, 0x8C65
        JC   hz1
        LDM  R2, 0x77
hz1:
        STD  R2, 0xB01(R0)
        MOV  R3, R6
        LDD  R5, 0x9(R6)
        IADD R4, R7, 0xB81A
        STD  R7, 0x4(R3)
        LDD  R1, 0xA88(R0)
        IADD R7, R4, 0x2E3
        STD  R4, 0x2(R1)
        LDM  R3, 0xA179
        LDM  R5, 0x4EBC
        ADD  R4, R4, R5
        LDD  R4, 0xF(R6)
        IADD R1, R3, 0x881
        STD  R1, 0xB02(R0)
        IN   R2
        LDM  R1, 0x80D0
        LDM  R3, 0x499C
        LDM  R1, 0x198B
        STD  R3, 0x7(R2)
        LDD  R0, 0xA81(R0)
        IADD R5, R7, 0xB28B
        IADD R1, R2, 0xB04A
        ADD  R3, R1, R0
        LDM  R0, 0
        ADD  R2, R4, R5
        LDD  R5, 0xA(R6)
        LDD  R5, 0x2(R6)
        NOT  R3
        STD  R3, 0xB03(R0)
        AND  R4, R7, R5
        MOV  R3, R4
        STD  R3, 0xB04(R0)
        LDD  R0, 0xA93(R0)
        LDD  R3, 0x10(R6)
        ADD  R7, R1, R0
        LDM  R0, 0
        ADD  R2, R7, R2
        STD  R2, 0xB05(R0)
        LDM  R4, 0x922
        LDD  R5, 0x9(R4)
        STD  R5, 0xB06(R0)
        NOT  R4
        NOP
        MOV  R3, R5
        LDM  R1, 0x0
        JN   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB07(R0)
        IADD R3, R4, 0x946E
        AND  R5, R5, R3
        STD  R5, 0xB08(R0)
        LDD  R3, 0xA93(R0)
        MOV  R7, R4
        LDM  R5, 0xDC2A
        LDM  R7, 0xE88F
        OUT  R3
        ADD  R3, R1, R5
        NOP
        LDM  R7, 0xF8AE
        CMP  R3, R4
        LDM  R3, 0x0
        JN   hz3
        LDM  R3, 0x1
hz3:
        STD  R3, 0xB09(R0)
        PUSH R1
        POP  R2
        ADD  R1, R5, R2
        STD  R1, 0xB0A(R0)
        LDD  R2, 0xA9C(R0)
        STD  R4, 0x1(R2)
        SHR  R2, 0xE
        MOV  R3, R2
        LDM  R1, 0x0
        JC   hz4
        LDM  R1, 0x77
hz4:
        STD  R1, 0xB0B(R0)
        IN   R5
        IADD R2, R7, 0x7839
        LDD  R7, 0xA(R5)
        STD  R7, 0xB0C(R0)
        PUSH R6
        ADD  R4, R5, R4
        POP  R1
        LDM  R7, 0x1246
        NOP
        STD  R7, 0x9(R1)
        LDM  R0, 0x1E9A
        ADD  R7, R3, R0
        LDM  R0, 0
        INT  0
        SUB  R4, R7, R5
        STD  R4, 0xB0D(R0)
        NOT  R5
        IADD R7, R2, 0xE957
        SWAP R7, R5
        STD  R7, 0xB0E(R0)
        STD  R5, 0xB0F(R0)
        MOV  R2, R6
        LDM  R3, 0x6FF8
        LDD  R1, 0x9(R2)
        STD  R1, 0xB10(R0)
        INC  R7
        LDM  R1, 0x0
        JZ   hz5
        LDM  R1, 0x77
hz5:
        STD  R1, 0xB11(R0)
        IADD R4, R6, 0x3
        LDM  R7, 0x1801
        STD  R3, 0xD(R4)
        IN   R1
        LDD  R5, 0x1D(R6)
        NOP
        IADD R7, R2, 0x14A4
        SHL  R1, 0x19
        STD  R1, 0xB12(R0)
        AND  R7, R1, R5
        MOV  R2, R1
        NOT  R7
        STD  R7, 0xB13(R0)
        SHR  R1, 0xF
        LDD  R2, 0xF(R6)
        NOP
        CMP  R1, R7
        LDM  R1, 0x0
        JZ   hz6
        LDM  R1, 0x1
hz6:
        STD  R1, 0xB14(R0)
        LDM  R3, 0xFFFF
        MOV  R7, R3
        NOT  R3
        LDM  R1, 0x0
        JZ   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB15(R0)
        NOT  R1
        LDD  R7, 0x8(R6)
        LDM  R5, 0x2BD5
        MOV  R5, R1
        STD  R5, 0xB16(R0)
        ADD  R4, R5, R1
        AND  R7, R4, R5
        STD  R7, 0xB17(R0)
        AND  R5, R1, R1
        OUT  R5
        LDD  R5, 0xA85(R0)
        ADD  R1, R2, R7
        ADD  R7, R5, R2
        STD  R7, 0xB18(R0)
        LDD  R0, 0xA81(R0)
        NOP
        ADD  R7, R1, R1
        ADD  R2, R0, R7
        LDM  R0, 0
        NOP
        MOV  R1, R3
        SUB  R7, R4, R2
        STD  R7, 0xB19(R0)
        AND  R5, R3, R4
        NOP
        LDD  R1, 0xD(R6)
        AND  R2, R2, R5
        STD  R2, 0xB1A(R0)
        PUSH R6
        POP  R1
        IADD R2, R3, 0x5E12
        MOV  R2, R5
        LDD  R5, 0x14(R6)
        STD  R5, 0xE(R1)
        NOT  R1
        MOV  R7, R2
        NOP
        MOV  R3, R2
        SHR  R1, 0x6
        STD  R1, 0xB1B(R0)
        SHR  R2, 0x1C
        LDM  R7, 0xFB5B
        ADD  R1, R5, R7
        MOV  R7, R5
        ADD  R4, R2, R5
        STD  R4, 0xB1C(R0)
        AND  R1, R3, R7
        MOV  R4, R2
        SWAP R2, R1
        STD  R2, 0xB1D(R0)
        STD  R1, 0xB1E(R0)
        SWAP R4, R1
        ADD  R7, R5, R7
        IADD R7, R2, 0x7932
        CMP  R3, R4
        LDM  R3, 0x0
        JZ   hz8
        LDM  R3, 0x1
hz8:
        STD  R3, 0xB1F(R0)
        PUSH R6
        LDD  R7, 0x17(R6)
        NOP
        POP  R5
        MOV  R3, R4
        ADD  R7, R4, R1
        STD  R2, 0x2(R5)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB20(R0)
        NOT  R2
        NOP
        MOV  R4, R2
        STD  R4, 0xB21(R0)
        LDM  R5, 0x92C
        IADD R7, R4, 0x1D91
        LDD  R2, 0x8(R5)
        STD  R2, 0xB22(R0)
        MOV  R1, R3
        LDD  R2, 0xF(R6)
        MOV  R5, R7
        LDD  R5, 0x1B(R6)
        PUSH R1
        POP  R4
        STD  R4, 0xB23(R0)
        LDD  R5, 0xA87(R0)
        NOT  R5
        STD  R5, 0xB24(R0)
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
0x00000930
0x510DA66C
0x00000926
0x75798B6F
0x00000939
0xCE1F9A8C
0x00000915
0x56EBC177
0x00000912
0x0B205195
0x00000903
0x4A0CAB75
0x0000090B
0x2C1203C8
0x00000925
0x3B45FB80
0x00000914
0x1D0928AE
0x00000929
0x086DA49A
0x00000912
0x68C53739
0x00000926
0xDDC01D29
0x00000922
0xCFA1A058
0x00000902
0x7A848F04
0x00000906
0x4151D205
0x00000918
0xA438749F
