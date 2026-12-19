; ==========================================================================
; Program 474: Random stress 44
; Family: random   variant: -
; IN.PORT = 401DDC69
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=10000000  R2=0  R3=901  R4=2571  R5=930  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(16): 0 3 2 1 401E5990 0 E5BBDD1C 401DDC69 0 A2F7A0D3 0 10000000 0 901 2571 930
;   instructions executed: 417
; ==========================================================================
; Random stress 44
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x6771
        LDM  R2, 0xC8F9
        LDM  R3, 0x30D8
        LDM  R4, 0x6422
        LDM  R5, 0x4858
        JZ   rn1
        LDD  R1, 0x1C(R6)
rn1:
        INT  0
        SWAP R4, R4
        SETC
        LDD  R4, 0x1A(R6)
        NOP
        LDD  R4, 0x37(R6)
        PUSH R0
        STD  R1, 0x10(R6)
        LDD  R4, 0x1F(R6)
        POP  R1
        ADD  R1, R5, R6
        STD  R1, 0x8(R6)
        CALL rs2
        IADD R5, R1, 0xD71B
        IADD R3, R6, 0x18
        LDM  R4, 0xFFC7
        STD  R3, 0xC(R3)
        IADD R2, R6, 0x15
        LDD  R2, 0x3(R2)
        LDM  R5, 0x3F1F
        JN   rn2
        OUT  R0
        LDD  R3, 0x1C(R6)
rn2:
        NOT  R3
        PUSH R0
        CMP  R0, R6
        IADD R4, R0, 0x4197
        SHL  R5, 0x1C
        POP  R5
        PUSH R2
        SWAP R5, R1
        STD  R4, 0x0(R6)
        ADD  R2, R2, R4
        POP  R1
        JC   rn3
        ADD  R5, R5, R2
rn3:
        SUB  R2, R3, R2
        CALL rs2
        MOV  R5, R6
        LDD  R5, 0xA(R6)
        INC  R1
        STD  R0, 0x3B(R6)
        IADD R2, R0, 0x1B8B
        LDM  R7, 0x3
rn4:
        ADD  R4, R4, R7
        INC  R1
        MOV  R3, R4
        OUT  R7
        SHL  R3, 0x1F
        SHL  R2, 0x10
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        JC   rn6
        LDD  R3, 0x1F(R6)
        SUB  R3, R5, R2
        NOT  R5
        INC  R4
rn6:
        JMP  rn7
        MOV  R2, R3
        SHL  R4, 0x1C
rn7:
        SETC
        INT  1
        AND  R4, R4, R2
        IN   R4
        JN   rn8
        IADD R2, R4, 0x7D27
        STD  R6, 0x1C(R6)
rn8:
        NOT  R3
        JMP  rn9
        LDM  R2, 0xE359
rn9:
        CALL rs2
        IADD R5, R6, 0x18
        STD  R0, 0xE(R5)
        CALL rs1
        INT  0
        PUSH R1
        POP  R2
        AND  R4, R5, R3
        PUSH R4
        OUT  R0
        OUT  R1
        NOT  R4
        POP  R5
        ADD  R5, R4, R1
        PUSH R1
        POP  R3
        ADD  R1, R1, R5
        IN   R2
        JMP  rn10
        INC  R2
        LDM  R5, 0x3266
        SWAP R5, R1
        SUB  R3, R5, R3
rn10:
        OUT  R2
        STD  R2, 0x3C(R6)
        CALL rs2
        NOT  R2
        IADD R2, R6, 0x8
        LDM  R1, 0xFFFA
        STD  R7, 0x1(R2)
        INC  R5
        ADD  R1, R1, R4
        PUSH R5
        NOP
        POP  R2
        JC   rn11
        ADD  R3, R0, R4
rn11:
        NOT  R3
        IN   R3
        LDD  R3, 0x23(R6)
        SUB  R4, R1, R4
        AND  R2, R1, R7
        IN   R1
        SUB  R3, R7, R1
        SHR  R4, 0x1C
        IN   R5
        LDD  R3, 0x10(R6)
        JN   rn12
        INC  R3
rn12:
        CALL rs1
        AND  R3, R2, R6
        CALL rs2
        IADD R2, R6, 0x17
        LDM  R4, 0xFFC0
        STD  R4, 0x2(R2)
        NOP
        SETC
        NOT  R4
        SWAP R2, R3
        ADD  R1, R3, R5
        CALL rs2
        LDD  R1, 0x15(R6)
        OUT  R1
        SETC
        CALL rs2
        SHL  R4, 0x1
        SHL  R3, 0x1E
        STD  R3, 0x24(R6)
        JC   rn13
        NOT  R1
        ADD  R3, R3, R4
rn13:
        JZ   rn14
        LDD  R4, 0x27(R6)
        IN   R2
rn14:
        LDM  R3, 0xD50
        IADD R2, R6, 0x25
        STD  R7, 0xF(R2)
        INT  0
        IADD R2, R6, 0x19
        STD  R4, 0x1(R2)
        INT  0
        SUB  R3, R5, R3
        NOT  R5
        PUSH R1
        STD  R2, 0x25(R6)
        NOP
        INC  R3
        POP  R4
        JC   rn15
        LDM  R4, 0xEF4B
        NOP
rn15:
        IADD R1, R6, 0x8
        LDD  R2, 0x0(R1)
        IADD R2, R6, 0x3
        LDD  R4, 0x2(R2)
        MOV  R2, R0
        LDD  R3, 0x8(R6)
        STD  R3, 0x2F(R6)
        SHL  R4, 0xA
        CALL rs1
        MOV  R3, R6
        SHR  R5, 0x4
        INC  R3
        JC   rn16
        MOV  R1, R7
rn16:
        MOV  R1, R4
        JMP  rn17
        ADD  R3, R3, R5
rn17:
        IADD R5, R6, 0x30
        STD  R2, 0xD(R5)
        SHL  R1, 0x1C
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SWAP R3, R5
        AND  R5, R0, R6
        SETC
        SHR  R4, 0x10
        OUT  R2
        RET
rs2:
        LDM  R1, 0xFEB0
        NOT  R4
        NOT  R5
        INT  1
        PUSH R4
        LDD  R1, 0x9(R6)
        POP  R4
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
0x098FEA46
0x1F3F41E4
0x808E223D
0x31B68FA6
0xD7949960
0xA5C95C7B
0x1E953E93
0xD26F88DE
0x829E2A1A
0xE5BBDD1C
0x0340070B
0xD261C6A1
0x867F395D
0x4979C223
0x68E9050D
0x930EC18F
0x5E0FD57C
0xC9617213
0xEB343597
0xB906F569
0xC83B460A
0xA2F7A0D3
0x1E9EDFAB
0xBB5A4AB0
0xD74AF1D3
0x4A069658
0xD0E9150B
0x7335D64E
0x5C932D28
0x44D4148A
0x74600B86
0x50820653
0xFC911C69
0xCE227BA9
0x428D9600
0x82F4985F
0x8296AFA7
0x2FB0E8D6
0x6AE7E052
0xB2495604
0x33310449
0x5B93977C
0x20D23115
0xB366C7E3
0x1EEDABBA
0xC13A0EB1
0xD74B8A72
0x30A6BE97
0x8DB3C303
0x5CEAB4F7
0xBC5CADEE
0x16E61AFE
0xC8FD0812
0x77AFC7A6
0x8E25017D
0x3A02DA31
0x2250643D
0x11DF4478
0xECCCA9A1
0x3FC3E2B8
0x78074EE2
0xF604174D
0xD07F897A
0xB69B2812
