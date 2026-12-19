; ==========================================================================
; Program 475: Random stress 45
; Family: random   variant: -
; IN.PORT = FBF344A8
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=A698774  R2=FFFFF6FF  R3=FFFFFFFF  R4=FFFFFFFF  R5=4376  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(5): A698774 FFFFF6FF FFFFFFFF FFFFFFFF 4376
;   instructions executed: 249
; ==========================================================================
; Random stress 45
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xE7CA
        LDM  R2, 0x174E
        LDM  R3, 0xBB64
        LDM  R4, 0x1EF1
        LDM  R5, 0x4FFE
        IADD R4, R6, 0x1
        LDM  R2, 0x1A
        LDM  R1, 0x17
        STD  R1, 0x7(R4)
        AND  R2, R3, R6
        SHR  R2, 0x1F
        CALL rs1
        STD  R4, 0x35(R6)
        PUSH R3
        MOV  R1, R7
        POP  R4
        PUSH R6
        POP  R5
        LDD  R1, 0x10(R6)
        JC   rn1
        INC  R4
rn1:
        ADD  R1, R1, R7
        NOP
        STD  R4, 0x17(R6)
        SUB  R4, R2, R7
        PUSH R1
        CMP  R7, R2
        POP  R4
        INC  R4
        SUB  R4, R4, R4
        CMP  R5, R2
        NOT  R2
        IN   R1
        CALL rs1
        CALL rs1
        INT  0
        LDM  R7, 0x5
rn2:
        STD  R1, 0x1B(R6)
        MOV  R5, R1
        LDD  R4, 0x2A(R6)
        IADD R4, R6, 0x1
        LDD  R2, 0x0(R4)
        SHL  R5, 0x1A
        PUSH R1
        MOV  R3, R1
        POP  R2
        IADD R4, R6, 0x17
        LDM  R3, 0x44
        LDD  R4, 0x2(R4)
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        IADD R2, R2, 0xEE8C
        MOV  R4, R0
        CMP  R0, R3
        PUSH R2
        SWAP R3, R3
        STD  R3, 0x23(R6)
        POP  R3
        LDD  R3, 0x8(R6)
        SHR  R4, 0x1F
        LDM  R7, 0x3
rn4:
        LDD  R3, 0x1C(R6)
        PUSH R7
        LDD  R3, 0x26(R6)
        POP  R3
        IN   R1
        INT  1
        STD  R2, 0xC(R6)
        AND  R1, R7, R0
        JC   rn6
        SUB  R3, R0, R3
        ADD  R2, R2, R2
        SHL  R1, 0xF
rn6:
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        IADD R3, R6, 0x17
        LDM  R2, 0x22
        LDD  R5, 0x9(R3)
        STD  R2, 0xA(R6)
        CALL rs1
        SETC
        JC   rn7
        CMP  R4, R1
        SHL  R2, 0xA
rn7:
        SETC
        SUB  R4, R1, R4
        MOV  R2, R6
        CMP  R5, R6
        PUSH R1
        NOT  R2
        INC  R1
        POP  R3
        LDM  R5, 0x4376
        CMP  R4, R0
        LDD  R1, 0x29(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        AND  R2, R1, R4
        STD  R3, 0x2F(R6)
        NOT  R1
        RET
rs2:
        AND  R4, R6, R3
        IN   R4
        SUB  R5, R7, R3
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
0x918EAB10
0x211C6EA2
0xB2866971
0x122CFEAE
0x8231C625
0x64F10F92
0x1CF0244D
0x73F708AC
0x8C22D75F
0x9C4F2618
0xDA2D577E
0xDDD696F3
0xE2F60183
0xEBAAE825
0x468575D9
0x1C69BC1A
0x028588E2
0xDD3C9B1C
0xC3C05046
0x512C5126
0xCA9CC990
0x1FA236AB
0x9FC012F4
0x539213CE
0x1A3D0734
0x39934772
0xEF60F8A4
0x3DD6ACE6
0x90B672C9
0x2406C477
0x346EFFDA
0x5AD8A6EB
0xD9CDB61F
0x4BA1CEE1
0xC56CDB03
0xF0471295
0x75BDF27D
0x56D0C473
0x147DF13F
0x48F3995E
0xAFC5DC37
0x0A698774
0x66465C9C
0x5718F187
0x666FD2EE
0x8A9A9C00
0x16A5C077
0x78604EE2
0xC1086602
0x608DAF82
0x95B4BA54
0x58844DC9
0xB4314500
0xCFC5BD5C
0x1BBCABD2
0x019AE2BD
0x2780B012
0x701BFD62
0x4469E098
0xB67EF5B5
0x3D4AF1F6
0x2BFD560C
0xCEC56680
0xE369F461
