; ==========================================================================
; Program 446: Random stress 16
; Family: random   variant: -
; IN.PORT = 9A68D4E3
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFC197  R2=5DB3F7D1  R3=28  R4=900  R5=91E  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(13): 900 30 5 4 3 2 1 5DB3F7D0 FFFFC197 5DB3F7D1 28 900 91E
;   instructions executed: 338
; ==========================================================================
; Random stress 16
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xD55A
        LDM  R2, 0xE66E
        LDM  R3, 0x3D17
        LDM  R4, 0x6899
        LDM  R5, 0xF82F
        OUT  R6
        CALL rs1
        STD  R3, 0x1A(R6)
        LDD  R5, 0x23(R6)
        SETC
        INC  R2
        SHL  R1, 0xE
        SUB  R1, R1, R1
        IADD R1, R2, 0xADB5
        JN   rn1
        NOT  R3
        STD  R2, 0x17(R6)
rn1:
        SUB  R1, R7, R5
        SUB  R1, R0, R7
        IADD R5, R6, 0x19
        STD  R0, 0x4(R5)
        SHR  R5, 0x15
        IADD R2, R6, 0x22
        LDM  R3, 0x12
        STD  R0, 0x1(R2)
        SHL  R5, 0x14
        IADD R5, R6, 0x27
        LDM  R3, 0x31
        STD  R6, 0xC(R5)
        INT  1
        SWAP R5, R2
        PUSH R4
        POP  R2
        IADD R2, R6, 0x26
        LDM  R5, 0xFFC1
        LDD  R5, 0x1(R2)
        NOT  R2
        SETC
        LDD  R1, 0xE(R6)
        SUB  R3, R2, R3
        JN   rn2
        STD  R5, 0x2(R6)
        LDM  R4, 0xC186
rn2:
        JZ   rn3
        ADD  R1, R1, R3
rn3:
        LDD  R3, 0xB(R6)
        IADD R5, R6, 0x12
        LDD  R5, 0x0(R5)
        LDD  R1, 0x30(R6)
        NOT  R5
        IADD R3, R6, 0x21
        LDM  R2, 0x61
        LDM  R5, 0xFFB0
        LDD  R5, 0x1(R3)
        LDD  R1, 0x17(R6)
        SHR  R5, 0x15
        IADD R2, R6, 0x3
        LDM  R5, 0x30
        LDD  R3, 0x2(R2)
        PUSH R7
        IN   R1
        NOT  R4
        OUT  R5
        POP  R5
        JN   rn4
        ADD  R1, R1, R0
rn4:
        CMP  R4, R5
        SUB  R1, R0, R1
        LDM  R3, 0x4985
        MOV  R2, R0
        INT  0
        STD  R5, 0x2D(R6)
        IN   R5
        IADD R4, R6, 0x12
        STD  R2, 0x0(R4)
        IN   R4
        LDD  R1, 0x8(R6)
        SETC
        NOT  R5
        NOT  R3
        INT  0
        ADD  R1, R1, R3
        IN   R5
        LDM  R7, 0x5
rn5:
        ADD  R3, R0, R5
        PUSH R2
        POP  R3
        IADD R5, R6, 0x1E
        LDM  R4, 0x3F
        LDD  R2, 0xB(R5)
        LDM  R3, 0xC197
        NOP
        INT  0
        OUT  R7
        INT  1
        IADD R7, R7, -0x1
        JZ   rn6
        JMP  rn5
rn6:
        IADD R4, R6, 0x24
        LDM  R1, 0x28
        LDD  R4, 0xF(R4)
        STD  R4, 0x15(R6)
        JC   rn7
        NOP
        STD  R7, 0x3B(R6)
        SWAP R3, R1
        STD  R4, 0x34(R6)
rn7:
        STD  R5, 0x10(R6)
        OUT  R2
        INC  R2
        SETC
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        MOV  R5, R7
        JZ   rn8
        ADD  R4, R1, R7
        SHR  R4, 0x5
rn8:
        INT  0
        IADD R1, R6, 0x19
        LDM  R5, 0xFFC1
        STD  R7, 0xF(R1)
        IN   R5
        LDM  R3, 0x1339
        LDM  R3, 0xE926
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
0xFAE1D7C4
0x350DDA76
0x7ABA8245
0x01AC5CE1
0x1DC6E85A
0x901C6574
0x84B0B042
0xE3850DB0
0x8A3B68AC
0xCFA56B7F
0x2B534EFB
0x554F6645
0xC72BB2B4
0x98440C17
0xCCAC6655
0x1E53F42C
0x460B9362
0x17CBC167
0xDD036B1A
0x3A4A1CB5
0x6B42E1AA
0x33BEB741
0x41DF45E4
0x9668A07E
0x40C5E30C
0x4DCFAD52
0x33F75792
0x130FAB1B
0xAB6271CC
0x1B735869
0x4580A74B
0xB9B268B7
0xAD95E3DB
0x07195B64
0x92BF1A0D
0xA8BA680F
0x59A0499D
0x6E539FA5
0xFB5D08FB
0xDA7B6630
0x7501CB3B
0x5DB3F7D0
0x1A6128D9
0x013E0F46
0x407F7969
0x2675FF4C
0xC7286EAF
0xC5B7C2E3
0x6ED8057E
0x9EE47BED
0xFC320BC8
0xA251351C
0x39E5C2A6
0x1E34C62D
0x24541B7E
0xAAF2A8FF
0xC45D6E35
0xE3845CE4
0xA381CC3E
0x02D6594F
0xE13968F3
0x76F99A3E
0x0A7BAAC2
0x050B55D2
