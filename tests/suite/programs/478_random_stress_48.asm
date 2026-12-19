; ==========================================================================
; Program 478: Random stress 48
; Family: random   variant: -
; IN.PORT = C6454225
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2  R2=E9F8A7C4  R3=ECCA1829  R4=FFFFFFD1  R5=6CB6A674  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(8): 0 A72DC99A A72DC99A 2 E9F8A7C4 ECCA1829 FFFFFFD1 6CB6A674
;   instructions executed: 230
; ==========================================================================
; Random stress 48
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x42F4
        LDM  R2, 0xAFCB
        LDM  R3, 0xBB2E
        LDM  R4, 0xB260
        LDM  R5, 0x87FA
        JZ   rn1
        SHL  R5, 0x15
        SWAP R2, R5
        NOT  R5
        SUB  R2, R6, R1
rn1:
        SHR  R1, 0x6
        STD  R5, 0x22(R6)
        SHL  R1, 0x12
        ADD  R4, R5, R5
        JMP  rn2
        OUT  R4
        MOV  R3, R7
rn2:
        SHR  R5, 0x18
        SHL  R1, 0x9
        IADD R5, R1, 0xAD3D
        SWAP R2, R2
        JN   rn3
        SUB  R2, R5, R2
rn3:
        IN   R3
        LDD  R3, 0xD(R6)
        AND  R1, R6, R7
        IADD R3, R6, 0x4F20
        INT  1
        JZ   rn4
        ADD  R3, R3, R1
        STD  R3, 0x34(R6)
        MOV  R3, R6
        INC  R4
rn4:
        PUSH R6
        LDD  R2, 0x1C(R6)
        NOT  R3
        SWAP R4, R2
        POP  R3
        IN   R5
        LDD  R5, 0x3F(R6)
        ADD  R4, R4, R4
        OUT  R7
        INC  R5
        AND  R4, R5, R4
        CALL rs2
        LDD  R3, 0x3B(R6)
        IADD R3, R0, 0x398B
        INT  0
        JC   rn5
        MOV  R2, R1
rn5:
        INC  R1
        ADD  R1, R2, R0
        MOV  R4, R7
        LDD  R3, 0x3F(R6)
        PUSH R7
        ADD  R5, R5, R2
        MOV  R5, R3
        POP  R5
        IN   R1
        CMP  R5, R5
        CALL rs1
        JMP  rn6
        STD  R5, 0x37(R6)
rn6:
        PUSH R3
        NOP
        AND  R5, R7, R2
        ADD  R2, R5, R3
        POP  R4
        AND  R1, R7, R3
        AND  R2, R4, R6
        SUB  R4, R2, R4
        SETC
        JN   rn7
        SETC
rn7:
        NOP
        PUSH R7
        SHL  R2, 0x1D
        POP  R1
        PUSH R7
        POP  R4
        INT  0
        AND  R2, R5, R1
        NOT  R3
        ADD  R1, R1, R6
        JN   rn8
        MOV  R1, R6
rn8:
        NOP
        IADD R2, R6, 0x2C
        LDM  R3, 0x55
        LDM  R4, 0x2C
        LDD  R4, 0x9(R2)
        LDD  R4, 0x25(R6)
        NOT  R4
        PUSH R4
        SHL  R1, 0x6
        POP  R5
        SUB  R3, R7, R5
        CALL rs2
        ADD  R5, R5, R7
        IADD R1, R6, 0x1C
        LDM  R4, 0xFFDA
        LDM  R4, 0xFFD1
        STD  R5, 0xF(R1)
        CMP  R0, R5
        IADD R2, R6, 0x13
        LDM  R1, 0x2
        LDD  R2, 0x0(R2)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        AND  R3, R3, R0
        IADD R4, R6, 0x11
        LDM  R2, 0x30
        LDD  R4, 0x8(R4)
        IADD R1, R6, 0x27
        LDD  R2, 0x1(R1)
        CMP  R2, R7
        IADD R4, R6, 0xC
        LDM  R2, 0x4E
        STD  R4, 0x4(R4)
        STD  R2, 0xF(R6)
        RET
rs2:
        IADD R3, R0, 0x979
        INT  0
        IADD R1, R6, 0x9
        LDD  R2, 0x1(R1)
        INT  1
        JZ   rn9
        LDM  R4, 0xE076
        LDD  R4, 0x39(R6)
        OUT  R4
        CMP  R1, R5
rn9:
        IADD R1, R6, 0xE
        LDD  R3, 0x0(R1)
        NOP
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
.ORG 900
0x6CE68798
0x7EF4A195
0xD175AB70
0x6020348E
0x815CA088
0xBDF463CF
0xFC6E77DF
0x9C4E0F11
0xED42EA69
0xB3BE8940
0xD09F6D0A
0x516FA6A8
0xD0A4AB14
0xAC36A5DE
0xECCA1829
0x2C6E2DEA
0x9A17C322
0x1CA5EBFD
0x96B2BF17
0xE9F8A7C4
0xE7B76F96
0x1ED81895
0x4FC797BA
0x32DA92AD
0x9A19D830
0x557132B3
0xCE591025
0x2CBB1794
0x394CC7E6
0xA0B198A8
0xB0D4719B
0x1D584982
0xCA9B5D53
0xD6827C77
0x57479C7B
0x70377B74
0x67A9F428
0x9349598B
0x96D6DFFC
0xC7DF4CA3
0xBDAE6261
0xF9D872ED
0x60E02F92
0xE45013D4
0xC77A9FDB
0x1D44D0EB
0x1463FCBF
0x6FC565CF
0x668B184F
0xAE515C54
0xB4686ED6
0x72200BF1
0x2C4B8B2F
0xB824536C
0x458328B4
0x27AF74C1
0x3EE0B190
0xA72DC99A
0xB3B477A3
0xD67ED94A
0x3E998D7E
0xC93705F5
0x314CEC84
0xF52259C1
