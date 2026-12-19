; ==========================================================================
; Program 410: Hazard matrix 50
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=7FFFFFC  R2=7FFFFFC  R3=FFFF8000  R4=D109A6F  R5=0  R6=900  R7=D101A6F
;   SP=FFF  Flags(C N Z)=000  OUT(9): 83CAB400 2 77 7FFFFFC 7FFFFFC FFFF8000 D109A6F 0 D101A6F
;   instructions executed: 289
; ==========================================================================
; Hazard matrix 50
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x127D
        LDM  R2, 0xA8D4
        LDM  R3, 0x1F18
        LDM  R4, 0xD570
        LDM  R5, 0x59
        LDM  R7, 0x4A5E
        PUSH R1
        ADD  R4, R2, R2
        POP  R3
        STD  R3, 0x2E(R6)
        LDM  R0, 0xF8EB
        MOV  R2, R5
        ADD  R4, R0, R5
        LDM  R0, 0
        NOP
        ADD  R3, R3, R2
        ADD  R1, R4, R7
        STD  R1, 0xB00(R0)
        IN   R2
        LDD  R7, 0x1C(R6)
        LDM  R7, 0xA0C6
        ADD  R4, R7, R2
        STD  R4, 0xB01(R0)
        LDD  R0, 0xA97(R0)
        ADD  R1, R4, R5
        MOV  R1, R2
        ADD  R3, R4, R0
        LDM  R0, 0
        IADD R4, R2, 0x416B
        LDM  R7, 0xC2B2
        IADD R7, R5, 0x5226
        OUT  R3
        LDM  R2, 0xFFFF
        LDM  R1, 0xDEDC
        CMP  R2, R1
        INT  0
        JZ   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB02(R0)
        SETC
        MOV  R3, R5
        JZ   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB03(R0)
        SWAP R4, R2
        INT  0
        ADD  R7, R4, R2
        STD  R7, 0xB04(R0)
        LDD  R5, 0xA9B(R0)
        LDD  R3, 0x12(R6)
        LDM  R7, 0x736B
        STD  R5, 0x5(R6)
        IADD R3, R1, 0x2E12
        LDD  R5, 0x0(R6)
        SWAP R1, R3
        STD  R1, 0xB05(R0)
        STD  R3, 0xB06(R0)
        SHR  R1, 0x1D
        LDM  R2, 0x96DB
        ADD  R7, R2, R5
        AND  R7, R3, R1
        STD  R7, 0xB07(R0)
        LDM  R3, 0x1
        MOV  R5, R3
        SHR  R3, 0x18
        NOP
        LDM  R5, 0x8AF5
        LDM  R7, 0x0
        JC   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB08(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB09(R0)
        STD  R4, 0xB0A(R0)
        AND  R3, R1, R1
        ADD  R1, R4, R2
        ADD  R2, R5, R2
        ADD  R5, R4, R2
        ADD  R4, R3, R7
        STD  R4, 0xB0B(R0)
        SHL  R1, 0x12
        SHL  R1, 0xB
        STD  R1, 0xB0C(R0)
        ADD  R4, R6, R0
        LDD  R2, 0x6(R4)
        STD  R2, 0xB0D(R0)
        LDM  R5, 0x906
        LDD  R2, 0x0(R5)
        STD  R2, 0xB0E(R0)
        LDD  R2, 0xA89(R0)
        ADD  R3, R2, R5
        STD  R3, 0xB0F(R0)
        LDM  R2, 0xFC7
        ADD  R1, R2, R1
        STD  R1, 0xB10(R0)
        IADD R7, R1, 0xB570
        NOP
        MOV  R2, R5
        IADD R5, R2, 0xC679
        STD  R7, 0x4(R6)
        LDD  R1, 0xA93(R0)
        LDD  R2, 0x18(R6)
        NOP
        ADD  R5, R1, R2
        STD  R5, 0xB11(R0)
        IADD R4, R1, 0x9B7B
        ADD  R1, R1, R1
        LDM  R3, 0x2BC1
        NOP
        CMP  R4, R5
        LDM  R3, 0x0
        JC   hz4
        LDM  R3, 0x1
hz4:
        STD  R3, 0xB12(R0)
        IN   R3
        NOP
        STD  R1, 0x8(R3)
        SWAP R2, R7
        CMP  R4, R2
        LDM  R5, 0x0
        JN   hz5
        LDM  R5, 0x1
hz5:
        STD  R5, 0xB13(R0)
        PUSH R6
        LDD  R3, 0x16(R6)
        IADD R3, R3, 0x8BBD
        POP  R4
        LDD  R1, 0xD(R4)
        STD  R1, 0xB14(R0)
        ADD  R3, R6, R0
        MOV  R1, R7
        ADD  R7, R7, R1
        LDM  R4, 0x752F
        STD  R2, 0x6(R3)
        INC  R5
        LDM  R3, 0xF32A
        MOV  R4, R2
        OUT  R5
        LDD  R3, 0xA8A(R0)
        LDM  R2, 0x6813
        STD  R7, 0x5(R3)
        LDD  R3, 0xA91(R0)
        ADD  R2, R1, R5
        NOP
        MOV  R1, R2
        PUSH R3
        POP  R4
        STD  R4, 0xB15(R0)
        LDM  R2, 0x93C
        LDM  R3, 0x8EBC
        LDD  R3, 0x8(R2)
        STD  R3, 0xB16(R0)
        SWAP R1, R3
        MOV  R2, R3
        LDM  R7, 0xC69E
        MOV  R2, R5
        INC  R1
        STD  R1, 0xB17(R0)
        LDM  R5, 0x920
        MOV  R1, R7
        NOP
        STD  R1, 0x3(R5)
        LDM  R1, 0x4DC7
        CALL hz_add
        STD  R5, 0xB18(R0)
        ADD  R2, R7, R3
        LDM  R4, 0xF9CF
        LDM  R5, 0x7050
        INC  R2
        STD  R2, 0xB19(R0)
        SHL  R1, 0xF
        NOP
        LDM  R5, 0x0
        JN   hz6
        LDM  R5, 0x77
hz6:
        STD  R5, 0xB1A(R0)
        IADD R2, R6, 0x18
        LDM  R4, 0xC06E
        LDD  R5, 0x14(R6)
        LDD  R1, 0x7(R2)
        STD  R1, 0xB1B(R0)
        NOT  R3
        ADD  R4, R1, R7
        ADD  R4, R2, R7
        NOT  R3
        STD  R3, 0xB1C(R0)
        LDM  R1, 0x7FFF
        LDM  R2, 0xC177
        SHR  R1, 0x7
        LDM  R5, 0x70D0
        LDM  R1, 0x0
        JZ   hz7
        LDM  R1, 0x77
hz7:
        STD  R1, 0xB1D(R0)
        MOV  R2, R6
        SWAP R4, R2
        LDD  R5, 0xC(R4)
        STD  R5, 0xB1E(R0)
        SWAP R1, R4
        INT  1
        STD  R4, 0xC(R6)
        PUSH R4
        LDD  R3, 0x0(R6)
        IADD R4, R3, 0x1C83
        POP  R2
        MOV  R1, R4
        OUT  R2
        LDM  R1, 0x8000
        LDM  R2, 0xB64D
        SHL  R1, 0x3
        MOV  R4, R2
        LDM  R3, 0xA8A3
        LDM  R7, 0x0
        JC   hz8
        LDM  R7, 0x77
hz8:
        STD  R7, 0xB1F(R0)
        LDM  R3, 0x8000
        MOV  R7, R3
        AND  R5, R3, R7
        MOV  R1, R3
        NOP
        MOV  R2, R4
        JZ   hz9
        LDM  R5, 0x77
hz9:
        STD  R5, 0xB20(R0)
        IN   R1
        LDD  R7, 0x11(R6)
        LDD  R4, 0x5(R6)
        SHR  R1, 0x10
        STD  R1, 0xB21(R0)
        SWAP R1, R5
        NOT  R1
        STD  R1, 0xB22(R0)
        SHR  R1, 0x5
        ADD  R7, R3, R4
        ADD  R2, R7, R5
        MOV  R2, R1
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
0x0000092E
0xCE49CC4A
0x00000929
0x401E643F
0x0000093F
0x8C5CC881
0x00000921
0x6B824806
0x0000090D
0x46D6B56D
0x00000939
0xC30A8A7D
0x00000936
0xE1AB80AC
0x00000926
0xB577243F
0x00000915
0x32B278AF
0x00000906
0x4A588EBD
0x00000929
0x1B857901
0x00000928
0x83CB099A
0x00000921
0x7014D59F
0x00000907
0x0D109A6F
0x0000090C
0x91B41B39
0x0000093F
0x4C4D671A
