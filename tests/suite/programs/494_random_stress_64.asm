; ==========================================================================
; Program 494: Random stress 64
; Family: random   variant: -
; IN.PORT = 87C53DEE
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=90C  R2=2F  R3=DA0ECF0B  R4=1  R5=DA0ECF0B  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(7): FFFFD892 43E29 90C 2F DA0ECF0B 1 DA0ECF0B
;   instructions executed: 275
; ==========================================================================
; Random stress 64
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x4F16
        LDM  R2, 0xC3DA
        LDM  R3, 0x97B1
        LDM  R4, 0xE42E
        LDM  R5, 0xFD8A
        CALL rs1
        IADD R3, R6, 0x10
        LDD  R3, 0x3(R3)
        MOV  R4, R5
        NOT  R4
        AND  R4, R6, R2
        SUB  R4, R2, R4
        IADD R1, R6, 0x1B
        LDM  R5, 0x55
        LDD  R5, 0xF(R1)
        JMP  rn1
        INC  R2
        SWAP R1, R2
rn1:
        PUSH R3
        SUB  R2, R1, R2
        IADD R5, R7, 0x751B
        AND  R2, R0, R7
        POP  R1
        JN   rn2
        SETC
        CMP  R4, R5
rn2:
        LDM  R5, 0x275B
        CMP  R4, R3
        IADD R2, R6, 0x13
        LDM  R4, 0xA
        LDD  R5, 0x4(R2)
        PUSH R4
        ADD  R1, R6, R2
        SETC
        POP  R4
        SUB  R3, R4, R3
        JN   rn3
        STD  R4, 0x16(R6)
        ADD  R5, R5, R3
        MOV  R3, R4
        SUB  R5, R7, R5
rn3:
        LDD  R2, 0x20(R6)
        IN   R5
        IADD R3, R6, 0xE
        LDM  R1, 0x25
        LDM  R2, 0xFFD9
        LDD  R4, 0x9(R3)
        INT  0
        PUSH R5
        SHL  R5, 0x2
        LDD  R1, 0x24(R6)
        POP  R3
        ADD  R1, R2, R5
        CMP  R6, R5
        CMP  R4, R2
        IN   R3
        SUB  R5, R7, R5
        IADD R5, R7, 0x9E14
        CALL rs1
        MOV  R5, R4
        CALL rs1
        CALL rs1
        IADD R3, R6, 0xA
        LDM  R4, 0xFFE7
        LDD  R3, 0xB(R3)
        SUB  R5, R4, R4
        PUSH R2
        LDD  R1, 0x30(R6)
        LDM  R2, 0xB82C
        POP  R1
        JZ   rn4
        STD  R4, 0x3C(R6)
        AND  R3, R6, R0
rn4:
        LDM  R2, 0xD892
        CALL rs1
        IADD R3, R6, 0xC
        LDM  R5, 0x2
        LDD  R1, 0x5(R3)
        ADD  R4, R4, R1
        PUSH R2
        POP  R1
        OUT  R2
        IN   R3
        IADD R5, R6, 0x2E
        LDM  R2, 0x4E
        STD  R4, 0x2(R5)
        IADD R5, R6, 0x2D
        LDM  R1, 0x4A
        LDM  R1, 0x61
        LDD  R1, 0xE(R5)
        SUB  R2, R3, R2
        SHR  R2, 0x7
        CALL rs1
        SHR  R2, 0x6
        SHR  R3, 0x12
        SETC
        ADD  R5, R2, R4
        AND  R1, R2, R1
        CALL rs1
        SHL  R1, 0x6
        ADD  R5, R4, R2
        CMP  R2, R5
        LDM  R7, 0x3
rn5:
        IADD R1, R6, 0x6
        LDD  R5, 0x2(R1)
        INT  1
        PUSH R7
        POP  R1
        ADD  R1, R1, R7
        ADD  R5, R5, R6
        STD  R3, 0x16(R6)
        SHR  R5, 0x19
        LDD  R4, 0xA(R6)
        IADD R7, R7, -0x1
        JZ   rn6
        JMP  rn5
rn6:
        ADD  R4, R4, R4
        ADD  R3, R3, R7
        SWAP R5, R2
        PUSH R2
        LDD  R4, 0x37(R6)
        SETC
        POP  R2
        SUB  R3, R5, R6
        NOT  R3
        STD  R6, 0x29(R6)
        INC  R4
        OUT  R5
        CALL rs1
        IADD R4, R6, 0x16
        LDD  R3, 0x5(R4)
        LDM  R7, 0x5
rn7:
        LDD  R3, 0x2(R6)
        SUB  R5, R2, R5
        AND  R4, R7, R2
        MOV  R5, R3
        IADD R7, R7, -0x1
        JZ   rn8
        JMP  rn7
rn8:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        IADD R1, R6, 0xC
        STD  R7, 0x3(R1)
        STD  R2, 0x26(R6)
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
0x541F7476
0x5F1F4E5F
0xDA0ECF0B
0x28DE4722
0xEB69A0D8
0x30032E93
0xD945265B
0x81AE62D2
0x5FB3408F
0x80BD91AB
0x18A7EA10
0xCF7BD07A
0x611DA8FE
0x73FF7F6F
0x89FAB61E
0xFD9F3C9A
0xD93733CD
0xCBDEAB73
0x2EFBB3AF
0xCDBBC6DA
0x07A128A4
0xFDFE623E
0xE7D8847B
0xCC453705
0x71B242E7
0x833EF61E
0xE63C4F22
0xA99E5EE1
0x4FEB57E1
0xCE086F9F
0x54F08CCE
0xAD4849CE
0xDE7A6FAA
0x7D0AB8F9
0xBEA78622
0x81586328
0x7EEC8084
0x6AD58236
0x82CA3E48
0x0E346969
0x19C4D04E
0xD1FB836D
0x60C84F56
0x36785965
0x3B9E26AE
0x1D612642
0x100F9B10
0x858318A5
0x8974285A
0x955FB356
0x9D20EC35
0xAB905127
0x02B5C121
0xD15443E7
0x66BA0591
0x6A9EB8B3
0x135BFCE7
0xC9A9FC9A
0x6CC125EC
0xBF57C24C
0xA2396AF5
0x3553E252
0xB5FF570A
0x49B985F5
