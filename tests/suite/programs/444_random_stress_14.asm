; ==========================================================================
; Program 444: Random stress 14
; Family: random   variant: -
; IN.PORT = 309B3B98
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=309B3B98  R2=967  R3=5A00000  R4=909  R5=FFFFFFB3  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(25): FFFFF700 FFFFF700 FFFFF700 FFFFF700 FFFFF700 FFFFF700 0 0 0 0 4 4 4 4 FFFFFFFF 0 FFFFBEFB 0 4A 925 309B3B98 967 5A00000 909 FFFFFFB3
;   instructions executed: 1038
; ==========================================================================
; Random stress 14
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xDE95
        LDM  R2, 0xCD20
        LDM  R3, 0x1BE1
        LDM  R4, 0x5EB6
        LDM  R5, 0x4715
        JC   rn1
        SUB  R5, R6, R5
        ADD  R3, R3, R1
rn1:
        JZ   rn2
        NOP
rn2:
        LDM  R5, 0x8497
        SETC
        JC   rn3
        ADD  R4, R0, R5
        MOV  R4, R0
        CMP  R2, R1
rn3:
        PUSH R3
        NOP
        STD  R4, 0x2A(R6)
        NOT  R4
        POP  R1
        IADD R4, R6, 0x20
        LDM  R2, 0xFFA9
        STD  R7, 0xE(R4)
        CMP  R3, R6
        IADD R4, R6, 0x2F
        LDM  R3, 0xFFB9
        LDD  R4, 0x7(R4)
        IN   R4
        STD  R2, 0x1(R6)
        STD  R2, 0x15(R6)
        PUSH R0
        IADD R1, R3, 0xD98B
        SUB  R1, R0, R6
        INC  R5
        POP  R3
        PUSH R0
        IN   R4
        POP  R5
        LDM  R7, 0x5
rn4:
        IADD R5, R6, 0x1B
        LDM  R3, 0xFFAD
        STD  R4, 0xC(R5)
        MOV  R5, R1
        STD  R2, 0xC(R6)
        ADD  R3, R3, R2
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        PUSH R2
        AND  R4, R7, R0
        SUB  R3, R2, R2
        POP  R2
        CALL rs1
        SETC
        LDM  R7, 0x6
rn6:
        LDD  R3, 0x2F(R6)
        IADD R2, R6, 0x0
        STD  R0, 0xB(R2)
        SWAP R3, R2
        PUSH R2
        POP  R2
        AND  R5, R7, R4
        ADD  R3, R1, R2
        IADD R3, R6, 0xA391
        PUSH R0
        ADD  R3, R3, R2
        LDD  R4, 0x2F(R6)
        POP  R4
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        AND  R1, R6, R3
        SHR  R3, 0x12
        AND  R5, R0, R0
        INT  0
        CMP  R6, R7
        LDM  R7, 0x4
rn8:
        INT  0
        CALL rs1
        STD  R2, 0xF(R6)
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        SUB  R2, R4, R2
        PUSH R5
        POP  R5
        IADD R2, R6, 0x1D
        LDM  R1, 0x4
        LDM  R5, 0xFFFF
        LDD  R2, 0x6(R2)
        JN   rn10
        NOP
        ADD  R4, R4, R2
        STD  R4, 0x20(R6)
        CMP  R6, R0
rn10:
        SUB  R5, R5, R0
        CALL rs2
        LDM  R7, 0x4
rn11:
        LDD  R2, 0x1D(R6)
        JC   rn13
        CMP  R5, R6
        SETC
        SUB  R4, R7, R4
        STD  R4, 0xD(R6)
rn13:
        NOT  R3
        CALL rs1
        SUB  R3, R7, R2
        IADD R7, R7, -0x1
        JZ   rn12
        JMP  rn11
rn12:
        NOP
        JZ   rn14
        IADD R4, R0, 0xFE05
rn14:
        LDM  R5, 0xC56F
        JN   rn15
        CMP  R5, R2
rn15:
        IADD R4, R6, 0x3
        LDM  R2, 0xFFA4
        STD  R6, 0xD(R4)
        INC  R4
        LDM  R7, 0x6
rn16:
        STD  R5, 0x2D(R6)
        INC  R1
        AND  R1, R7, R3
        IADD R4, R0, 0x5912
        JZ   rn18
        SWAP R4, R5
rn18:
        SHL  R2, 0x12
        AND  R3, R3, R7
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        CALL rs3
        INC  R5
        PUSH R0
        MOV  R2, R4
        STD  R2, 0x34(R6)
        POP  R3
        NOT  R4
        JN   rn19
        STD  R1, 0xB(R6)
rn19:
        OUT  R4
        INT  1
        PUSH R4
        POP  R2
        LDD  R1, 0x1F(R6)
        ADD  R1, R0, R4
        ADD  R5, R5, R7
        IADD R5, R6, 0x1F
        LDM  R1, 0x3D
        STD  R6, 0xB(R5)
        LDM  R1, 0xB5FA
        PUSH R5
        SUB  R2, R7, R2
        STD  R0, 0x3A(R6)
        LDD  R2, 0x29(R6)
        POP  R2
        CALL rs3
        SHR  R2, 0x1C
        INT  1
        LDD  R3, 0x35(R6)
        ADD  R5, R5, R1
        INC  R1
        CALL rs2
        SETC
        STD  R2, 0x3B(R6)
        STD  R0, 0x29(R6)
        ADD  R1, R1, R6
        IN   R3
        IADD R2, R6, 0xFE7A
        STD  R4, 0x2C(R6)
        SETC
        JC   rn20
        ADD  R5, R5, R6
rn20:
        OUT  R0
        STD  R5, 0x23(R6)
        PUSH R7
        NOP
        ADD  R3, R0, R2
        POP  R3
        PUSH R3
        POP  R2
        CALL rs1
        CALL rs2
        CMP  R1, R7
        CALL rs2
        STD  R4, 0x3C(R6)
        SHL  R5, 0x1B
        IADD R3, R4, 0x2573
        CALL rs3
        SHR  R4, 0xA
        LDD  R4, 0x23(R6)
        LDD  R3, 0x24(R6)
        STD  R6, 0xA(R6)
        ADD  R3, R3, R0
        LDM  R3, 0xB255
        OUT  R5
        LDM  R1, 0x2018
        STD  R5, 0x3B(R6)
        SHR  R4, 0x17
        LDM  R7, 0x2
rn21:
        NOP
        NOP
        SWAP R2, R4
        LDD  R1, 0x3A(R6)
        AND  R3, R2, R0
        LDD  R2, 0x33(R6)
        IADD R4, R6, 0x2B
        STD  R0, 0xD(R4)
        IADD R7, R7, -0x1
        JZ   rn22
        JMP  rn21
rn22:
        SHL  R1, 0x1D
        IADD R5, R6, 0x24
        LDM  R1, 0x4A
        LDD  R4, 0xB(R5)
        CALL rs1
        CALL rs2
        IADD R1, R6, 0x30
        LDM  R3, 0x2D
        LDD  R1, 0xB(R1)
        IADD R5, R6, 0x25
        STD  R5, 0xD(R5)
        NOP
        JZ   rn23
        SHR  R1, 0x15
        SHL  R3, 0x15
        OUT  R5
rn23:
        IADD R4, R6, 0x9
        LDM  R2, 0xFFA2
        LDM  R5, 0xFFB3
        STD  R4, 0xA(R4)
        SUB  R2, R4, R2
        IN   R1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        LDD  R4, 0x17(R6)
        INT  0
        SHL  R2, 0x14
        OUT  R1
        JN   rn24
        SUB  R2, R6, R7
        LDD  R3, 0x34(R6)
        LDM  R5, 0xC09E
        LDM  R3, 0xACC3
rn24:
        RET
rs2:
        LDD  R3, 0x2E(R6)
        INT  1
        STD  R2, 0x15(R6)
        SWAP R5, R4
        LDD  R4, 0x29(R6)
        RET
rs3:
        INC  R2
        IADD R2, R6, 0x8324
        PUSH R5
        ADD  R4, R0, R3
        NOP
        SUB  R3, R0, R0
        POP  R3
        INT  1
        INT  1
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
0x8591D581
0x24540870
0x9EDA53E9
0x3670DBA4
0x9385ABBF
0xF2E84181
0x8DE4EE8F
0x53585048
0x8845B053
0x28DDA09A
0xD62B0C68
0x698DDE37
0x64068A5A
0xBA0C9D46
0x5E939659
0x64C6C550
0x5683DFBD
0xF95A763B
0x58240B21
0xABF21854
0x679698E4
0x9252C888
0x91F2EB4B
0x1C10C020
0x056F6BE8
0xA61048F3
0x61860E38
0x4317EDB8
0xBB657BC7
0x4ED161EA
0xA7AFA233
0x398DB021
0x990569EF
0x3AA2E324
0x713F2A02
0x231C5146
0x6BD39048
0xD8EBEC1A
0xA639D939
0xD21FB68C
0x614DFC21
0x71D75F70
0x25D4AF18
0x33779281
0x6D0645EF
0x7F9CC41F
0x0BE3FF64
0xFCA64576
0xCEA90631
0xBDEF56A2
0x1796A7F9
0xB09B528E
0xDF31C3CB
0x9DACB19F
0xECF825BD
0xDC8034AE
0xD190E624
0x8F64C876
0x63F87552
0x2A66224C
0xAFACAA2E
0xA7E08126
0xBA1F3C19
0xB7C3C926
