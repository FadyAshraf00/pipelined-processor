; ==========================================================================
; Program 455: Random stress 25
; Family: random   variant: -
; IN.PORT = F4A220A3
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=74B90898  R2=74B90898  R3=92D  R4=74B89E51  R5=C2774BCC  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(15): 919 900 913 900 900 51F9ACE8 900 3E 0 51 74B90898 74B90898 92D 74B89E51 C2774BCC
;   instructions executed: 398
; ==========================================================================
; Random stress 25
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x196C
        LDM  R2, 0xFA49
        LDM  R3, 0xC724
        LDM  R4, 0x64A9
        LDM  R5, 0xFAD4
        SHL  R2, 0x14
        CMP  R3, R6
        STD  R5, 0xD(R6)
        ADD  R1, R1, R0
        IADD R3, R6, 0xA
        LDM  R2, 0x3F
        LDD  R4, 0xE(R3)
        ADD  R5, R5, R0
        INT  1
        JC   rn1
        LDD  R5, 0x5(R6)
        STD  R3, 0xE(R6)
rn1:
        ADD  R3, R1, R5
        IADD R5, R6, 0x19
        LDM  R2, 0x5F
        STD  R3, 0x5(R5)
        LDM  R7, 0x2
rn2:
        OUT  R5
        JN   rn4
        MOV  R3, R5
        NOP
        STD  R3, 0x15(R6)
        ADD  R1, R1, R3
rn4:
        OUT  R6
        SHR  R1, 0x1E
        IADD R5, R6, 0x13
        LDM  R2, 0xFFD2
        STD  R1, 0xF(R5)
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        AND  R4, R1, R0
        JMP  rn5
        SETC
        LDM  R4, 0x228E
        SUB  R1, R3, R0
rn5:
        ADD  R2, R2, R2
        JN   rn6
        LDD  R4, 0x3F(R6)
        NOT  R2
rn6:
        SETC
        INC  R1
        INC  R2
        SWAP R3, R5
        SETC
        CALL rs2
        CALL rs1
        INC  R1
        SWAP R3, R5
        JN   rn7
        OUT  R4
rn7:
        JN   rn8
        IADD R2, R6, 0x2394
        OUT  R1
        IADD R1, R3, 0xDD98
        NOT  R1
rn8:
        JZ   rn9
        SETC
        SUB  R3, R5, R0
rn9:
        JN   rn10
        MOV  R3, R2
        IN   R5
rn10:
        IADD R4, R4, 0x711F
        PUSH R5
        ADD  R2, R2, R2
        POP  R1
        LDM  R7, 0x1
rn11:
        MOV  R3, R4
        AND  R4, R7, R7
        STD  R7, 0xF(R6)
        IADD R3, R6, 0xE
        LDM  R4, 0x1B
        LDD  R2, 0x9(R3)
        LDD  R2, 0x25(R6)
        IADD R7, R7, -0x1
        JZ   rn12
        JMP  rn11
rn12:
        INT  0
        CALL rs2
        NOP
        IADD R5, R6, 0x18
        LDM  R4, 0xFFB2
        STD  R4, 0xA(R5)
        LDD  R2, 0x2F(R6)
        CALL rs1
        ADD  R5, R2, R4
        ADD  R5, R5, R1
        LDM  R1, 0x7B09
        ADD  R4, R4, R7
        SHL  R3, 0x12
        SUB  R3, R7, R3
        PUSH R5
        POP  R4
        LDD  R2, 0x4(R6)
        IADD R1, R4, 0xB0E4
        IADD R5, R2, 0x3950
        SUB  R4, R1, R6
        OUT  R6
        JN   rn13
        MOV  R1, R3
rn13:
        IADD R1, R6, 0xD3EF
        ADD  R5, R5, R5
        IN   R2
        SHR  R3, 0x5
        SHL  R2, 0xB
        SUB  R1, R7, R2
        PUSH R0
        INC  R4
        POP  R1
        SETC
        IADD R4, R6, 0x8
        LDM  R2, 0x3E
        LDD  R4, 0xA(R4)
        JN   rn14
        SUB  R5, R0, R5
        SUB  R1, R5, R1
rn14:
        JZ   rn15
        STD  R0, 0x24(R6)
        OUT  R2
        STD  R0, 0x30(R6)
        INC  R4
rn15:
        LDD  R3, 0x1C(R6)
        INT  0
        PUSH R6
        LDD  R4, 0x2E(R6)
        CMP  R3, R3
        POP  R1
        PUSH R2
        POP  R3
        JMP  rn16
        LDM  R5, 0x80E2
        STD  R4, 0x3F(R6)
        STD  R0, 0xE(R6)
        STD  R3, 0x2D(R6)
rn16:
        ADD  R3, R3, R2
        PUSH R0
        LDM  R5, 0x1897
        SWAP R2, R1
        LDD  R4, 0x7(R6)
        POP  R3
        SWAP R5, R3
        ADD  R1, R1, R7
        SWAP R3, R1
        IADD R1, R6, 0x7
        LDM  R2, 0xFF9E
        LDD  R3, 0x5(R1)
        IADD R4, R6, 0x22
        LDM  R1, 0xFFCC
        STD  R6, 0xE(R4)
        AND  R5, R3, R4
        IADD R1, R6, 0x17
        LDM  R4, 0x47
        LDD  R5, 0x1(R1)
        JN   rn17
        NOT  R2
        SHR  R4, 0xE
rn17:
        CALL rs2
        LDD  R4, 0x8(R6)
        OUT  R7
        PUSH R6
        INC  R5
        ADD  R1, R4, R4
        LDD  R3, 0xD(R6)
        POP  R3
        CALL rs1
        JZ   rn18
        IADD R5, R7, 0x38D
        SETC
        NOT  R2
        LDD  R4, 0x0(R6)
rn18:
        NOP
        MOV  R4, R4
        CALL rs2
        SETC
        SUB  R1, R5, R6
        JZ   rn19
        SUB  R1, R4, R1
        STD  R4, 0x16(R6)
        OUT  R3
rn19:
        LDM  R7, 0x1
rn20:
        JZ   rn22
        CMP  R6, R7
        IADD R1, R1, 0x952B
        MOV  R2, R5
        SUB  R1, R0, R6
rn22:
        NOP
        LDD  R1, 0x9(R6)
        JZ   rn23
        SUB  R4, R5, R4
        STD  R0, 0x22(R6)
        ADD  R3, R3, R6
        NOT  R4
rn23:
        IADD R7, R7, -0x1
        JZ   rn21
        JMP  rn20
rn21:
        LDD  R3, 0x32(R6)
        LDM  R5, 0xE3C2
        PUSH R6
        POP  R4
        SWAP R1, R5
        ADD  R1, R5, R2
        SHL  R5, 0x5
        STD  R1, 0x29(R6)
        IADD R3, R6, 0x7
        LDM  R2, 0xFFAE
        LDD  R3, 0x7(R3)
        INT  0
        CALL rs1
        JC   rn24
        ADD  R5, R5, R0
        SWAP R2, R3
rn24:
        JZ   rn25
        SHR  R2, 0x8
        SETC
rn25:
        INT  0
        ADD  R5, R5, R0
        PUSH R2
        IADD R2, R1, 0x4A64
        STD  R6, 0x26(R6)
        SETC
        POP  R2
        CALL rs2
        JC   rn26
        LDD  R1, 0x37(R6)
rn26:
        AND  R4, R4, R4
        SHR  R1, 0x11
        IADD R2, R6, 0xC
        LDD  R5, 0xC(R2)
        INT  1
        CMP  R5, R2
        ADD  R5, R2, R2
        STD  R6, 0x12(R6)
        IADD R1, R6, 0x2
        LDM  R3, 0xFFD1
        LDM  R2, 0x19
        LDD  R1, 0x6(R1)
        IADD R1, R6, 0x9
        LDD  R4, 0xB(R1)
        IADD R3, R6, 0x2D
        LDM  R5, 0x5
        LDD  R2, 0x9(R3)
        IADD R2, R4, 0x6A47
        PUSH R2
        LDD  R5, 0x32(R6)
        POP  R1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        LDD  R1, 0x3E(R6)
        IADD R3, R6, 0x22
        LDM  R5, 0x10
        STD  R3, 0x4(R3)
        RET
rs2:
        SETC
        JZ   rn27
        MOV  R4, R6
        STD  R1, 0x2F(R6)
rn27:
        IADD R5, R6, 0x2A
        LDM  R3, 0x51
        STD  R2, 0xB(R5)
        SUB  R1, R7, R4
        ADD  R5, R4, R0
        MOV  R5, R3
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
0xAF7B03D8
0x7460BBFE
0xB9785DAB
0x493B6BF4
0x055BCFBA
0x66AB616C
0x4503E033
0x8987ED01
0x05C4BCA7
0x6D155D4B
0x0B1C6709
0x5AA8D676
0x8DFD4F57
0x99623951
0xFDD88435
0x2A3D0D39
0xC8E468CB
0x0CCB6892
0x9233380E
0x73D125FB
0x74B89E51
0x5DE19F35
0x4406AF83
0xA468E482
0xAD34B4D3
0x65AA294F
0xA70D7CD0
0x1B359C64
0x53C1CFF0
0x61CFE6FF
0x66EC8E78
0xC3F2077A
0x9269C769
0x697E26EC
0xB078457F
0xBFC11AFB
0xE9E43336
0xF671096D
0x8FCC9FE8
0x525AB6BB
0x1E55C199
0x1A9CAB17
0xD54C344E
0x1BE452C2
0xECF6B9A9
0x4C6772BF
0xAB57BA11
0x6CD34A29
0xBAC84141
0xBFC59E44
0xC2774BCC
0xCCD86033
0x55ABD7F2
0x033645C1
0x116127C5
0x1DA18529
0xBA74A3DA
0x5964B524
0x505C6648
0xC02D636A
0x444D8C0D
0x6B14F057
0x51F9ACE7
0x4C01EF59
