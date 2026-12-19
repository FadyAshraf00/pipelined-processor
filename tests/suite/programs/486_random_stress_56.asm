; ==========================================================================
; Program 486: Random stress 56
; Family: random   variant: -
; IN.PORT = 1CEF5646
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=90C  R2=47B28D7  R3=2DA5E11D  R4=20  R5=20  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(13): 900 0 F237E26C 0 4 3 2 1 90C 47B28D7 2DA5E11D 20 20
;   instructions executed: 309
; ==========================================================================
; Random stress 56
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x16A3
        LDM  R2, 0xE1D3
        LDM  R3, 0xF3F1
        LDM  R4, 0xA76D
        LDM  R5, 0x26FF
        JZ   rn1
        ADD  R1, R1, R7
        OUT  R6
        AND  R2, R2, R3
        NOP
rn1:
        IADD R4, R4, 0x9097
        LDM  R5, 0x1A23
        IADD R3, R6, 0x22
        LDM  R5, 0x3A
        LDM  R4, 0xFFBD
        STD  R0, 0xA(R3)
        SUB  R1, R1, R6
        LDD  R2, 0x35(R6)
        SUB  R1, R1, R1
        NOT  R1
        PUSH R3
        LDM  R4, 0xD7C2
        POP  R1
        SHL  R5, 0xC
        IADD R3, R6, 0x2B
        LDM  R5, 0xFF9F
        STD  R0, 0x9(R3)
        AND  R3, R3, R0
        IADD R3, R6, 0x15
        STD  R5, 0x1(R3)
        LDD  R3, 0x8(R6)
        SWAP R3, R5
        CALL rs1
        CALL rs1
        SETC
        LDM  R7, 0x5
rn2:
        SHL  R3, 0x1F
        SHL  R4, 0x11
        LDD  R2, 0x12(R6)
        IADD R2, R6, 0xA
        LDM  R4, 0x5
        LDM  R1, 0xFFAE
        LDD  R3, 0xF(R2)
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        OUT  R0
        SHL  R1, 0xD
        JN   rn4
        SUB  R3, R7, R1
        SHR  R3, 0x15
rn4:
        SETC
        LDD  R1, 0x1E(R6)
        JN   rn5
        CMP  R7, R3
rn5:
        LDD  R5, 0x20(R6)
        JN   rn6
        STD  R1, 0x19(R6)
        IN   R5
        LDD  R2, 0x7(R6)
rn6:
        OUT  R5
        OUT  R7
        NOT  R1
        IADD R1, R7, 0xAEFD
        AND  R1, R1, R7
        INC  R4
        PUSH R0
        IADD R3, R2, 0x47A9
        POP  R3
        PUSH R1
        SETC
        ADD  R1, R1, R5
        POP  R3
        PUSH R6
        SHR  R1, 0x4
        CMP  R4, R1
        STD  R4, 0x3(R6)
        POP  R2
        ADD  R1, R4, R6
        SHR  R4, 0x13
        IADD R5, R6, 0x12
        LDD  R1, 0x2(R5)
        STD  R3, 0x37(R6)
        STD  R2, 0x8(R6)
        SETC
        NOT  R1
        SUB  R1, R4, R1
        SWAP R2, R5
        LDD  R5, 0x13(R6)
        INC  R4
        MOV  R1, R3
        ADD  R5, R0, R0
        INT  0
        JN   rn7
        NOP
        SUB  R5, R5, R6
        SETC
rn7:
        JC   rn8
        SHR  R3, 0x18
rn8:
        IADD R3, R6, 0x1E
        STD  R3, 0xE(R3)
        ADD  R5, R4, R7
        JC   rn9
        CMP  R4, R1
rn9:
        LDD  R1, 0x8(R6)
        LDM  R7, 0x4
rn10:
        OUT  R7
        STD  R7, 0x2E(R6)
        JN   rn12
        SHL  R3, 0x1B
        NOT  R3
rn12:
        SUB  R1, R0, R1
        AND  R1, R6, R0
        JN   rn13
        ADD  R3, R3, R3
        ADD  R2, R2, R6
        INC  R5
rn13:
        IADD R5, R6, 0xC
        STD  R0, 0x7(R5)
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        JZ   rn14
        INC  R2
rn14:
        JN   rn15
        LDD  R3, 0x27(R6)
        AND  R2, R0, R2
        SHR  R2, 0xA
        LDD  R2, 0x2A(R6)
rn15:
        JC   rn16
        INC  R3
        STD  R2, 0x2E(R6)
        IADD R3, R3, 0x579
        SWAP R3, R3
rn16:
        NOT  R3
        INT  0
        NOP
        SHR  R3, 0x19
        IADD R4, R6, 0x17
        LDM  R5, 0x20
        LDD  R3, 0xA(R4)
        IADD R4, R6, 0x1C
        LDD  R3, 0xC(R4)
        PUSH R5
        POP  R4
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        JZ   rn17
        SHR  R1, 0xE
rn17:
        SUB  R4, R0, R4
        PUSH R5
        CMP  R0, R7
        LDM  R5, 0xDF5E
        SETC
        POP  R1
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
0xDC9A9AD2
0xD14E1E0C
0xF5317373
0x7EFE1F8D
0x28E6DEB7
0x337C116E
0x343F7E86
0x7D9FF1A0
0xB781C4FC
0xC32B6B46
0xD81D47AC
0xE252BD4C
0xEE216247
0x2DB90659
0xFF9A9DE6
0xFB19EB19
0x0C47F21E
0x87394104
0xFFD48FC3
0x78086B82
0x0931F2D5
0x4517ABE2
0xAA860AC5
0x3C8DD69E
0x7C5FBA7D
0x314D7290
0x81A85D51
0x9E7BA08D
0xAB6E1F83
0x0969C0FD
0xC22A5684
0xD0749DBA
0xF237E26C
0xE81058C4
0xD11E4B7A
0x648E5DB6
0xF57BB7E9
0x484DDA83
0x6B7A11B7
0x0084C643
0x2DA5E11D
0x350C0393
0x047B28D7
0x69154C1E
0xDA68D9F2
0xBAF8A07F
0x0A73DDD5
0x458E4587
0xE87A53CB
0xA14AB1A5
0x9CD9CEE1
0x56EA8A4D
0x9ACDD7BB
0x1F9FFE48
0xE729C157
0x63013ED2
0xCF6FC097
0xF65B9C41
0x3225AC05
0xCB3F1F74
0xD6106CBE
0x0EA032A6
0x8D9E56C3
0x0438F1AF
