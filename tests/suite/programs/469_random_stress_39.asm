; ==========================================================================
; Program 469: Random stress 39
; Family: random   variant: -
; IN.PORT = B78D1489
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=800  R2=900  R3=7FFF  R4=2E2A  R5=FFFFFFE1  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(13): 900 0 30000000 30000000 30000000 0 900 900 800 900 7FFF 2E2A FFFFFFE1
;   instructions executed: 403
; ==========================================================================
; Random stress 39
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x5722
        LDM  R2, 0x5F68
        LDM  R3, 0xDC3E
        LDM  R4, 0xFCF3
        LDM  R5, 0xC6BB
        SHL  R3, 0x2
        NOT  R2
        JZ   rn1
        IADD R2, R0, 0xBEAA
        ADD  R1, R1, R5
        CMP  R5, R0
        IN   R5
rn1:
        JN   rn2
        LDM  R4, 0xCC76
        SHR  R4, 0x7
        OUT  R6
rn2:
        SUB  R4, R4, R4
        JC   rn3
        SHL  R4, 0xB
rn3:
        SUB  R4, R0, R5
        PUSH R6
        STD  R3, 0x3E(R6)
        AND  R4, R3, R0
        LDD  R2, 0x3B(R6)
        POP  R3
        CMP  R7, R2
        PUSH R7
        SHL  R3, 0x6
        NOT  R2
        POP  R2
        IADD R3, R6, 0x10
        LDM  R4, 0x43
        STD  R1, 0x1(R3)
        LDM  R3, 0x4298
        SWAP R1, R3
        IADD R5, R6, 0x2A
        LDM  R1, 0xFFAE
        LDM  R3, 0xC
        LDD  R3, 0xF(R5)
        JN   rn4
        NOT  R2
        ADD  R3, R5, R1
        IN   R1
rn4:
        OUT  R6
        IN   R4
        PUSH R6
        NOP
        ADD  R4, R2, R5
        POP  R1
        SHR  R5, 0xF
        PUSH R1
        SHL  R1, 0x11
        AND  R2, R5, R2
        POP  R1
        AND  R2, R1, R7
        ADD  R2, R2, R1
        STD  R1, 0x1B(R6)
        AND  R2, R1, R7
        SUB  R3, R2, R3
        SHL  R3, 0x19
        STD  R1, 0xD(R6)
        STD  R3, 0x0(R6)
        AND  R5, R1, R4
        PUSH R7
        LDD  R4, 0x39(R6)
        POP  R3
        PUSH R1
        LDD  R1, 0x1D(R6)
        POP  R5
        PUSH R6
        POP  R5
        STD  R3, 0x13(R6)
        STD  R1, 0x14(R6)
        STD  R4, 0x35(R6)
        INT  1
        IADD R3, R6, 0x1E
        LDM  R4, 0x52
        LDM  R1, 0x10
        LDD  R5, 0xA(R3)
        OUT  R7
        NOP
        CALL rs1
        STD  R3, 0x1B(R6)
        JN   rn5
        SETC
rn5:
        CMP  R5, R4
        MOV  R3, R7
        PUSH R1
        ADD  R2, R2, R3
        STD  R0, 0x3C(R6)
        SETC
        POP  R3
        AND  R3, R5, R3
        CMP  R5, R1
        STD  R2, 0x33(R6)
        IN   R1
        PUSH R4
        ADD  R5, R5, R3
        POP  R4
        SUB  R2, R3, R6
        IADD R5, R6, 0x11
        LDM  R4, 0xFFC5
        LDM  R1, 0xFF9F
        LDD  R3, 0xD(R5)
        NOP
        PUSH R7
        SHL  R2, 0xE
        POP  R3
        SHL  R1, 0x1
        PUSH R1
        POP  R3
        SETC
        IADD R4, R6, 0x6
        STD  R1, 0xE(R4)
        PUSH R2
        LDD  R1, 0x4(R6)
        POP  R3
        LDD  R1, 0x1(R6)
        JN   rn6
        IN   R3
        SUB  R3, R5, R4
        IADD R3, R1, 0x1EC4
        ADD  R1, R1, R2
rn6:
        STD  R7, 0x3E(R6)
        LDD  R3, 0x12(R6)
        SHL  R4, 0x1B
        LDD  R3, 0x39(R6)
        LDM  R7, 0x3
rn7:
        JZ   rn9
        INC  R2
rn9:
        INT  0
        SHL  R2, 0x4
        OUT  R4
        STD  R1, 0x1C(R6)
        PUSH R3
        INC  R3
        SWAP R2, R2
        POP  R5
        IADD R7, R7, -0x1
        JZ   rn8
        JMP  rn7
rn8:
        SWAP R5, R3
        AND  R3, R3, R0
        SHR  R1, 0x1
        INC  R2
        LDM  R7, 0x5
rn10:
        IN   R5
        LDD  R3, 0x29(R6)
        SUB  R2, R7, R2
        SHR  R1, 0x12
        NOT  R2
        IADD R2, R6, 0x23
        LDM  R5, 0x34
        LDM  R1, 0x4A
        STD  R3, 0xB(R2)
        SUB  R5, R6, R5
        AND  R1, R2, R1
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        IADD R5, R6, 0x15
        LDD  R1, 0x8(R5)
        IADD R1, R3, 0x9D34
        LDD  R2, 0x2C(R6)
        SHL  R4, 0x17
        CALL rs1
        ADD  R5, R5, R7
        JC   rn12
        LDD  R2, 0x2A(R6)
        INC  R3
        SUB  R1, R0, R1
        ADD  R4, R5, R0
rn12:
        IADD R3, R4, 0x545F
        PUSH R4
        AND  R4, R7, R5
        STD  R4, 0x3A(R6)
        POP  R3
        CALL rs1
        PUSH R4
        SUB  R5, R1, R7
        CMP  R3, R1
        INC  R5
        POP  R2
        SUB  R3, R6, R3
        SHL  R5, 0x4
        IADD R5, R6, 0x4
        LDM  R1, 0x31
        LDM  R4, 0xFF9F
        LDD  R1, 0x0(R5)
        LDD  R1, 0x8(R6)
        SHR  R4, 0xB
        CMP  R3, R2
        IADD R1, R6, 0x1
        LDM  R2, 0x54
        LDD  R2, 0xD(R1)
        INC  R4
        SHL  R4, 0x14
        OUT  R7
        NOP
        ADD  R3, R3, R6
        NOT  R2
        SHL  R5, 0x10
        CALL rs1
        MOV  R4, R6
        IADD R2, R6, 0x19
        LDD  R2, 0xA(R2)
        IADD R5, R6, 0x15
        LDM  R4, 0xFFE4
        LDM  R1, 0x41
        STD  R7, 0x3(R5)
        NOP
        CALL rs1
        CALL rs1
        STD  R2, 0x18(R6)
        ADD  R2, R5, R1
        ADD  R1, R7, R6
        LDM  R7, 0x2
rn13:
        PUSH R5
        AND  R2, R7, R0
        IADD R4, R7, 0x2E29
        POP  R2
        NOT  R3
        MOV  R2, R6
        SHR  R3, 0x11
        OUT  R2
        IADD R7, R7, -0x1
        JZ   rn14
        JMP  rn13
rn14:
        AND  R1, R4, R6
        INC  R5
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SHL  R4, 0x12
        IADD R1, R6, 0xC
        LDM  R5, 0xFFE0
        LDM  R3, 0x1
        LDD  R2, 0x8(R1)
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
0x1245D7FC
0xEB87717D
0xB6597B2E
0x2EDA4759
0x36C6FE34
0x24B26E66
0x7119B6C4
0x6E51CF7B
0x8C33F635
0x03BE99A1
0xCC2F21DE
0xBEE77FE0
0xFAA23F64
0x53651C76
0xBCDAA580
0xE0240101
0x7F391E6E
0xD61EBE0A
0xF5C8401F
0x320FDF19
0x0E4CFB9C
0xCCDC8D3B
0xA749DA6D
0x66CD7A8F
0x158D94DC
0x22154E1D
0x4BE57D70
0xA9A241F4
0x14126EF6
0x7C033CBC
0xFC2AA3CF
0x210A3AB5
0xE70ADD1C
0x47952217
0x910A70DB
0x30CE8F99
0xDDDED0C7
0xF3238B00
0xF1DAD1CB
0xF93C9B71
0x2FB07465
0xF0B9DAC5
0x254A5CC0
0x41E529F7
0x84D35DA3
0x2EF8808B
0x34D06739
0x14DABDB8
0xCC0EE5B8
0x2FA5D1BB
0xBDDD8840
0xD8D6FA27
0x65719989
0x233D811A
0x495D0FE1
0x5D7FDF54
0xD9C57578
0x9E1D3781
0x8B86E331
0x4CE545D0
0x196B2776
0x5F571C1B
0x48C0A3FF
0xD550572F
