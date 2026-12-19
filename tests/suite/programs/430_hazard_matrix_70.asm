; ==========================================================================
; Program 430: Hazard matrix 70
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFF7F0F  R2=6C37  R3=77  R4=BC63722F  R5=1744  R6=900  R7=17BB
;   SP=FFF  Flags(C N Z)=000  OUT(10): 3400 3 FFFFFFFE 87A211BD FFFF7F0F 6C37 77 BC63722F 1744 17BB
;   instructions executed: 253
; ==========================================================================
; Hazard matrix 70
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x431B
        LDM  R2, 0xFDAF
        LDM  R3, 0xA86D
        LDM  R4, 0x59ED
        LDM  R5, 0xFEB
        LDM  R7, 0xB43B
        LDM  R1, 0x18D6
        CALL hz_add
        STD  R5, 0xB00(R0)
        AND  R7, R2, R3
        LDD  R3, 0x7(R6)
        MOV  R5, R2
        STD  R7, 0x1C(R6)
        SUB  R3, R4, R7
        LDD  R2, 0x4(R6)
        ADD  R5, R1, R1
        ADD  R4, R4, R1
        MOV  R7, R3
        STD  R7, 0xB01(R0)
        SUB  R5, R5, R2
        LDM  R3, 0x0
        JC   hz1
        LDM  R3, 0x77
hz1:
        STD  R3, 0xB02(R0)
        LDM  R1, 0x1A96
        CALL hz_add
        STD  R5, 0xB03(R0)
        INC  R1
        NOP
        LDM  R2, 0xD8AF
        LDM  R1, 0x0
        JC   hz2
        LDM  R1, 0x77
hz2:
        STD  R1, 0xB04(R0)
        IN   R4
        LDD  R5, 0x10(R6)
        IADD R2, R3, 0x8095
        SUB  R1, R4, R3
        STD  R1, 0xB05(R0)
        LDD  R3, 0xA95(R0)
        IADD R1, R2, 0x8765
        LDM  R5, 0x82D3
        NOP
        ADD  R4, R3, R1
        STD  R4, 0xB06(R0)
        MOV  R1, R6
        SWAP R1, R4
        LDM  R5, 0x4255
        STD  R5, 0xA(R4)
        LDD  R7, 0xA89(R0)
        AND  R5, R4, R7
        STD  R5, 0xB07(R0)
        SHR  R1, 0x2
        LDD  R7, 0x3(R6)
        ADD  R4, R3, R1
        STD  R4, 0xB08(R0)
        IN   R7
        AND  R4, R7, R4
        STD  R4, 0xB09(R0)
        SHL  R4, 0x5
        NOP
        MOV  R1, R2
        MOV  R7, R1
        OUT  R4
        LDD  R0, 0xA9D(R0)
        LDD  R7, 0x14(R6)
        ADD  R2, R7, R4
        ADD  R5, R1, R0
        LDM  R0, 0
        ADD  R1, R5, R3
        STD  R1, 0xB0A(R0)
        SHR  R4, 0xC
        ADD  R3, R2, R3
        MOV  R2, R1
        OUT  R4
        PUSH R7
        POP  R3
        LDD  R1, 0x1D(R6)
        MOV  R7, R2
        MOV  R5, R2
        IADD R1, R3, 0x1CD8
        STD  R1, 0xB0B(R0)
        ADD  R2, R6, R0
        STD  R3, 0xA(R2)
        LDM  R3, 0xB52A
        LDM  R4, 0x4910
        ADD  R2, R4, R5
        IADD R7, R3, 0xC94B
        STD  R7, 0xB0C(R0)
        LDM  R4, 0x1
        LDM  R7, 0xD6DC
        AND  R2, R4, R7
        JC   hz3
        LDM  R7, 0x77
hz3:
        STD  R7, 0xB0D(R0)
        NOT  R4
        ADD  R7, R7, R1
        ADD  R3, R7, R2
        MOV  R3, R1
        OUT  R4
        SWAP R1, R7
        IADD R1, R1, 0x16CD
        MOV  R5, R3
        NOP
        SHL  R7, 0x3
        STD  R7, 0xB0E(R0)
        LDD  R0, 0xA83(R0)
        ADD  R3, R7, R0
        LDM  R0, 0
        ADD  R5, R1, R1
        AND  R7, R3, R7
        STD  R7, 0xB0F(R0)
        LDD  R4, 0xA97(R0)
        ADD  R1, R7, R7
        NOP
        LDM  R2, 0x907B
        OUT  R4
        AND  R4, R1, R7
        NOP
        SUB  R2, R1, R4
        STD  R2, 0xB10(R0)
        LDD  R5, 0xA8D(R0)
        MOV  R3, R1
        ADD  R4, R7, R7
        SUB  R7, R5, R7
        STD  R7, 0xB11(R0)
        LDM  R5, 0x92C
        STD  R7, 0xB(R5)
        IN   R5
        IADD R4, R4, 0x949A
        LDM  R2, 0xB524
        ADD  R3, R4, R5
        STD  R3, 0xB12(R0)
        LDM  R0, 0xF591
        NOP
        ADD  R4, R2, R0
        LDM  R0, 0
        LDD  R3, 0x12(R6)
        IADD R5, R5, 0xA42
        LDD  R5, 0x1F(R6)
        SHR  R4, 0x2
        STD  R4, 0xB13(R0)
        IADD R5, R5, 0x5BC2
        MOV  R4, R2
        MOV  R1, R3
        JN   hz4
        LDM  R5, 0x77
hz4:
        STD  R5, 0xB14(R0)
        INC  R3
        MOV  R5, R4
        ADD  R1, R2, R2
        MOV  R7, R3
        STD  R7, 0xB15(R0)
        MOV  R4, R6
        SWAP R4, R2
        ADD  R3, R7, R7
        ADD  R7, R3, R4
        STD  R4, 0x2(R2)
        IADD R4, R3, 0x16CC
        LDM  R1, 0x77B4
        CMP  R1, R4
        LDM  R1, 0x0
        JZ   hz5
        LDM  R1, 0x1
hz5:
        STD  R1, 0xB16(R0)
        AND  R1, R2, R4
        IADD R7, R7, 0x2138
        LDM  R3, 0xF815
        ADD  R5, R4, R7
        CMP  R2, R1
        LDM  R7, 0x0
        JN   hz6
        LDM  R7, 0x1
hz6:
        STD  R7, 0xB17(R0)
        SWAP R5, R2
        IADD R3, R2, 0x91E3
        LDD  R4, 0x15(R6)
        SWAP R4, R5
        STD  R4, 0xB18(R0)
        STD  R5, 0xB19(R0)
        IADD R7, R3, 0xEAA3
        SUB  R1, R3, R7
        STD  R1, 0xB1A(R0)
        SHL  R5, 0x2
        LDM  R7, 0x766D
        LDM  R4, 0x0
        JZ   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB1B(R0)
        SWAP R5, R1
        NOP
        IADD R5, R4, 0x275A
        PUSH R1
        POP  R4
        STD  R4, 0xB1C(R0)
        CMP  R5, R2
        JC   hz8
        LDM  R2, 0x77
hz8:
        STD  R2, 0xB1D(R0)
        SWAP R2, R1
        IADD R1, R2, 0xDB27
        STD  R1, 0xB1E(R0)
        LDM  R7, 0x7FFF
        MOV  R1, R7
        SHL  R7, 0xD
        NOP
        NOP
        MOV  R2, R4
        LDM  R7, 0x0
        JC   hz9
        LDM  R7, 0x77
hz9:
        STD  R7, 0xB1F(R0)
        LDM  R1, 0x1744
        CALL hz_add
        STD  R5, 0xB20(R0)
        LDM  R7, 0x8000
        LDM  R4, 0x8AE9
        INC  R7
        MOV  R4, R3
        JZ   hz10
        LDM  R2, 0x77
hz10:
        STD  R2, 0xB21(R0)
        AND  R1, R3, R5
        ADD  R3, R4, R3
        ADD  R7, R3, R7
        AND  R2, R4, R1
        STD  R2, 0xB22(R0)
        SETC
        NOP
        JZ   hz11
        LDM  R3, 0x77
hz11:
        STD  R3, 0xB23(R0)
        LDD  R0, 0xA8D(R0)
        NOP
        ADD  R1, R0, R2
        LDM  R0, 0
        ADD  R7, R5, R3
        LDD  R2, 0x3(R6)
        IADD R2, R5, 0x54F3
        SWAP R1, R4
        STD  R4, 0xB24(R0)
        STD  R1, 0xB25(R0)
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
0x0000091C
0xDE443C4F
0x00000926
0x50BEA987
0x0000090B
0x59F9C95B
0x00000917
0xE5D299BD
0x0000090C
0x37EF3812
0x00000938
0x78DD724B
0x0000090E
0xBC635B2B
0x00000920
0x92D791D2
0x0000090A
0x3E0C56A9
0x0000093F
0xFD02A0C6
0x00000936
0xDD81B7D8
0x00000910
0x87A211BD
0x00000905
0x5CDB9DF5
0x00000908
0x2C7ED0FA
0x0000090E
0xA918EED0
0x00000901
0xB35178E7
