; ==========================================================================
; Program 458: Random stress 28
; Family: random   variant: -
; IN.PORT = 5059F85D
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=91A  R2=5059F85E  R3=5CA556DE  R4=0  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): 6221CF0F 909 91A 5059F85E 5CA556DE 0 0
;   instructions executed: 297
; ==========================================================================
; Random stress 28
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF39C
        LDM  R2, 0x3A97
        LDM  R3, 0xA083
        LDM  R4, 0x1F23
        LDM  R5, 0xD41F
        IN   R3
        LDM  R7, 0x4
rn1:
        SWAP R1, R4
        STD  R2, 0x22(R6)
        AND  R1, R7, R6
        ADD  R2, R2, R2
        SUB  R4, R5, R4
        SUB  R4, R4, R0
        SETC
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        IADD R5, R6, 0x27
        STD  R3, 0x7(R5)
        CALL rs1
        NOP
        SWAP R2, R1
        INT  1
        LDD  R1, 0x1(R6)
        OUT  R3
        IADD R1, R2, 0x8BCD
        IN   R5
        JC   rn3
        CMP  R5, R3
        LDD  R1, 0x14(R6)
rn3:
        IADD R4, R6, 0x5
        LDM  R5, 0xFFCF
        LDM  R5, 0xFFBA
        LDD  R3, 0x7(R4)
        NOP
        INT  0
        JC   rn4
        ADD  R5, R3, R0
        LDM  R3, 0x3233
        NOT  R1
rn4:
        SHL  R4, 0x18
        SUB  R4, R3, R1
        SUB  R1, R3, R1
        NOT  R4
        INT  0
        LDD  R2, 0x16(R6)
        STD  R4, 0x3C(R6)
        STD  R3, 0x31(R6)
        IADD R2, R6, 0x1A
        LDM  R1, 0xFFDD
        LDM  R4, 0x42
        STD  R7, 0x1(R2)
        AND  R3, R6, R1
        JN   rn5
        SUB  R5, R1, R5
rn5:
        ADD  R5, R3, R5
        MOV  R1, R3
        SHL  R5, 0x1F
        STD  R0, 0x35(R6)
        SWAP R3, R5
        MOV  R4, R2
        CALL rs1
        IADD R1, R6, 0x7
        LDM  R4, 0xFFF2
        STD  R4, 0x3(R1)
        LDD  R1, 0x31(R6)
        CMP  R3, R7
        JMP  rn6
        ADD  R5, R5, R0
        SUB  R4, R1, R4
rn6:
        NOT  R2
        LDD  R2, 0x23(R6)
        AND  R5, R5, R2
        IADD R2, R6, 0x1D
        LDM  R1, 0x47
        STD  R5, 0x2(R2)
        JC   rn7
        STD  R2, 0x1D(R6)
        STD  R4, 0x21(R6)
rn7:
        IN   R3
        NOT  R1
        CALL rs1
        CMP  R0, R1
        IADD R2, R6, 0x2B
        LDD  R3, 0xD(R2)
        SWAP R4, R5
        JN   rn8
        STD  R5, 0x19(R6)
        NOT  R5
        MOV  R1, R7
        SHL  R5, 0x1B
rn8:
        CALL rs1
        LDM  R7, 0x5
rn9:
        AND  R1, R0, R5
        PUSH R0
        STD  R1, 0x23(R6)
        CMP  R6, R4
        SHR  R4, 0x1B
        POP  R2
        IN   R2
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        PUSH R1
        LDM  R3, 0xA786
        SUB  R4, R1, R4
        SUB  R4, R1, R6
        POP  R1
        ADD  R4, R6, R5
        PUSH R6
        POP  R1
        PUSH R5
        NOT  R1
        POP  R5
        SUB  R3, R4, R3
        SUB  R5, R7, R5
        INT  1
        IADD R3, R6, 0x9
        LDD  R1, 0xB(R3)
        OUT  R3
        PUSH R2
        SHL  R1, 0x7
        SHR  R5, 0x5
        POP  R1
        LDD  R5, 0x24(R6)
        JN   rn11
        ADD  R5, R7, R5
        LDD  R4, 0x3E(R6)
        ADD  R4, R5, R7
        NOT  R1
rn11:
        PUSH R5
        IADD R4, R6, 0x8B19
        INC  R4
        POP  R4
        JC   rn12
        CMP  R5, R1
        SUB  R3, R4, R3
rn12:
        SWAP R1, R3
        SETC
        IADD R5, R7, 0x36F5
        JZ   rn13
        STD  R3, 0x27(R6)
        NOP
        SETC
rn13:
        ADD  R2, R2, R0
        PUSH R7
        SHL  R5, 0xE
        INC  R2
        SWAP R1, R3
        POP  R4
        IADD R1, R6, 0x1A
        LDD  R5, 0x9(R1)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        JZ   rn14
        LDD  R3, 0x26(R6)
        SUB  R3, R1, R3
        SUB  R3, R6, R3
        IADD R1, R3, 0xFFC5
rn14:
        IN   R4
        JMP  rn15
        SHL  R2, 0x8
        OUT  R4
        AND  R4, R3, R4
        NOT  R3
rn15:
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
0x224B5FBC
0x5C10A73E
0x33805FCD
0x759F6061
0x7DBA9CB5
0x2214A030
0x4E7211B3
0x7BD4E175
0xED33CD45
0x12DABCA2
0x6D2B8772
0xBA031075
0x7AA09B69
0x9E1C9DFA
0x95E8459C
0xBA0FE4FB
0x515F6394
0x4754A0FF
0x37C2B52F
0x0D8EA748
0xC0426E4D
0xB3A99672
0xE7DD68EA
0x87E6E4F3
0xF1B751CA
0xCB9AB46C
0x52903406
0x1F3778B9
0x24CAF450
0x65BE1B38
0x9008048B
0x8535CF84
0x389D3F7F
0xA9451D95
0xAA9D49D7
0xFDDCBAC9
0x5CA55FE7
0x85F80CDA
0x6221C60F
0xA570E2E6
0x3938B85C
0x3DC1A3C8
0x99C90183
0x3875379F
0x42AF118B
0x37D648D1
0x5F708A30
0x272BF027
0x3E8A0B0F
0xF8C96360
0xAA6B2A22
0x623CF14B
0x481EB9E8
0xB9C53104
0x21BF490E
0x749352DE
0x24C0632F
0xBAAC5D99
0x6600F492
0x7DBB5C32
0x6EF92D1C
0xB532E2CF
0xB9789B19
0x7BB7BEAA
