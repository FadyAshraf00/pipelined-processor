; ==========================================================================
; Program 488: Random stress 58
; Family: random   variant: -
; IN.PORT = 1D30F68A
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8200000  R2=25  R3=1  R4=0  R5=DAFE1119  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(8): 0 CE666850 900 8200000 25 1 0 DAFE1119
;   instructions executed: 225
; ==========================================================================
; Random stress 58
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBE40
        LDM  R2, 0x3ECC
        LDM  R3, 0xBFD0
        LDM  R4, 0x6921
        LDM  R5, 0x666D
        IADD R3, R4, 0x19FB
        CALL rs1
        SUB  R3, R1, R5
        PUSH R6
        STD  R2, 0x38(R6)
        POP  R1
        INT  1
        SHL  R3, 0xB
        OUT  R0
        SWAP R5, R2
        NOT  R5
        JN   rn1
        SHR  R1, 0xD
        OUT  R7
rn1:
        JMP  rn2
        SHR  R3, 0x2
        NOT  R1
rn2:
        ADD  R1, R5, R3
        JN   rn3
        SWAP R1, R2
        IADD R2, R3, 0xA86
rn3:
        IADD R5, R7, 0xC4F7
        INT  1
        JN   rn4
        LDD  R2, 0x2C(R6)
        IN   R3
        LDD  R5, 0x1E(R6)
rn4:
        LDD  R1, 0x14(R6)
        STD  R4, 0x26(R6)
        JZ   rn5
        IADD R5, R1, 0xCFD9
        ADD  R2, R2, R2
rn5:
        IADD R2, R6, 0x1F
        LDD  R4, 0x5(R2)
        STD  R2, 0xD(R6)
        SETC
        SWAP R1, R5
        PUSH R2
        AND  R1, R6, R1
        POP  R5
        INC  R5
        PUSH R5
        NOT  R4
        SWAP R4, R1
        SUB  R3, R6, R4
        POP  R3
        ADD  R3, R1, R1
        INC  R1
        JC   rn6
        LDD  R2, 0x1E(R6)
        NOT  R2
        CMP  R1, R1
rn6:
        PUSH R5
        OUT  R1
        POP  R5
        NOT  R4
        NOP
        INT  1
        IADD R5, R6, 0x24
        LDM  R3, 0x17
        LDD  R5, 0x5(R5)
        SUB  R4, R5, R4
        IADD R2, R7, 0xC673
        JZ   rn7
        SUB  R4, R4, R4
        SHL  R2, 0x1E
        ADD  R2, R2, R0
rn7:
        IADD R4, R6, 0x1B
        LDD  R4, 0x1(R4)
        CALL rs1
        JN   rn8
        CMP  R6, R5
        MOV  R5, R5
        LDM  R1, 0xA061
rn8:
        CMP  R3, R1
        JZ   rn9
        SWAP R4, R4
        LDD  R2, 0x14(R6)
        STD  R1, 0xF(R6)
rn9:
        PUSH R1
        SHL  R4, 0x1F
        POP  R2
        INT  0
        IADD R5, R6, 0x12
        STD  R0, 0x5(R5)
        CMP  R4, R4
        MOV  R4, R7
        JN   rn10
        SWAP R5, R5
        LDD  R4, 0x24(R6)
rn10:
        OUT  R6
        CALL rs1
        LDM  R1, 0x841
        PUSH R1
        LDD  R3, 0x3E(R6)
        ADD  R5, R5, R0
        POP  R5
        SHL  R1, 0x15
        JN   rn11
        LDD  R2, 0x3D(R6)
        ADD  R3, R2, R3
rn11:
        JN   rn12
        CMP  R2, R6
        NOP
        STD  R6, 0xF(R6)
        SWAP R4, R5
rn12:
        IADD R3, R4, 0x2069
        AND  R3, R6, R1
        IADD R4, R6, 0x21
        LDM  R2, 0x25
        LDM  R5, 0xFFCF
        STD  R2, 0x9(R4)
        IADD R5, R6, 0x11
        LDD  R5, 0x2(R5)
        LDD  R4, 0x14(R6)
        INC  R3
        LDD  R4, 0x17(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        STD  R2, 0x2E(R6)
        STD  R5, 0x16(R6)
        INT  1
        PUSH R3
        POP  R3
        SHL  R5, 0x17
        IN   R3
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
0x08C63CB5
0xB9C73167
0x438D33E0
0x7D8F44D0
0x06BB2873
0xE71D3E1C
0xBE6F0F2C
0x25D65EC0
0x04C5A531
0x36143B8A
0x20FF6C8F
0x2361D589
0x933C1677
0x15EE5542
0x7D54D4FF
0x2EC4FEBA
0x435D116F
0x2FD7EF3D
0x23F735DA
0xDAFE1119
0x9E099527
0x7C87B71F
0xB7ED51CE
0x8F06A75F
0xBF0D1E10
0x365942FD
0x036ADB79
0x0D6C95C2
0xC5C4FDD0
0x7EAF71D9
0xE39B5C41
0xB521176A
0xE2F9AF49
0x4B6439EE
0xAFCA5741
0x878ADAFA
0x319997B0
0x53548A1C
0xA18C148A
0x299B3785
0xFE51B4D8
0xBAD90D46
0x8448D4B4
0x43C18D8D
0xFAEFFF10
0x94B4E13C
0x784B6254
0xB5430CC5
0xEAD4D151
0xE5FEA71F
0x2B35BDAC
0xAB5108C7
0xDDC919FA
0x19D4C922
0x0DA52213
0x8AE20121
0xB0D35B26
0xD0CB0E90
0xD43321FE
0x6905D26E
0xF2368CC7
0x30153B9B
0x768A0114
0x57E3092E
