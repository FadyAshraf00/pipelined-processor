; ==========================================================================
; Program 436: Random stress 6
; Family: random   variant: -
; IN.PORT = 9EB7A372
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=EEEE1F7A  R3=91D  R4=92C  R5=92C  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(5): 0 EEEE1F7A 91D 92C 92C
;   instructions executed: 287
; ==========================================================================
; Random stress 6
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBF2A
        LDM  R2, 0xD84A
        LDM  R3, 0x72C5
        LDM  R4, 0x6568
        LDM  R5, 0xB338
        JC   rn1
        STD  R1, 0x0(R6)
        ADD  R4, R5, R4
rn1:
        SWAP R4, R3
        ADD  R4, R4, R4
        CALL rs1
        IN   R2
        ADD  R3, R3, R1
        IN   R5
        LDD  R3, 0xD(R6)
        IADD R5, R6, 0x17
        STD  R1, 0x3(R5)
        IADD R5, R6, 0x20
        LDD  R4, 0x1(R5)
        SUB  R5, R7, R6
        SWAP R2, R3
        IADD R4, R6, 0x20
        LDD  R3, 0x7(R4)
        CALL rs1
        NOP
        JZ   rn2
        NOP
        ADD  R2, R2, R0
rn2:
        LDD  R3, 0x13(R6)
        IADD R2, R6, 0x9
        STD  R2, 0xA(R2)
        CALL rs1
        STD  R3, 0x36(R6)
        STD  R4, 0x4(R6)
        LDM  R7, 0x3
rn3:
        LDM  R2, 0xC8A8
        ADD  R3, R3, R4
        INC  R5
        SHL  R3, 0x4
        PUSH R4
        POP  R4
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        JN   rn5
        SHL  R3, 0x7
rn5:
        SUB  R5, R1, R5
        STD  R1, 0x2C(R6)
        LDM  R7, 0x2
rn6:
        MOV  R3, R1
        SWAP R1, R3
        SUB  R2, R1, R2
        SHR  R3, 0x5
        IADD R2, R4, 0x181
        JZ   rn8
        STD  R6, 0x13(R6)
        LDD  R4, 0x5(R6)
rn8:
        MOV  R4, R2
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        INC  R4
        CALL rs1
        SWAP R2, R3
        PUSH R1
        POP  R3
        STD  R2, 0x33(R6)
        ADD  R5, R5, R4
        IADD R3, R6, 0x18
        LDM  R2, 0x5C
        LDD  R4, 0x3(R3)
        NOT  R4
        IADD R1, R6, 0x14
        LDM  R5, 0x27
        STD  R4, 0xA(R1)
        JZ   rn9
        ADD  R1, R2, R6
        STD  R4, 0x30(R6)
        SWAP R5, R4
        LDM  R5, 0xBE4B
rn9:
        INC  R1
        LDM  R7, 0x1
rn10:
        JN   rn12
        LDM  R4, 0xF578
        LDD  R3, 0x33(R6)
        ADD  R5, R1, R3
rn12:
        INT  0
        IADD R3, R6, 0x1D
        LDM  R4, 0xFFDD
        LDD  R2, 0xE(R3)
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        SHR  R5, 0x2
        STD  R3, 0x24(R6)
        AND  R2, R5, R7
        INT  1
        LDD  R1, 0x19(R6)
        IADD R5, R6, 0xE
        STD  R2, 0x9(R5)
        JZ   rn13
        STD  R6, 0x15(R6)
        CMP  R7, R6
        CMP  R7, R0
        STD  R3, 0x35(R6)
rn13:
        CMP  R1, R0
        CALL rs1
        AND  R2, R4, R0
        SETC
        IADD R4, R6, 0x17
        LDD  R5, 0x0(R4)
        AND  R4, R6, R2
        IADD R4, R6, 0x2F
        STD  R7, 0x0(R4)
        PUSH R5
        LDD  R1, 0x18(R6)
        POP  R2
        JZ   rn14
        SHR  R1, 0xA
        STD  R2, 0x2A(R6)
        LDD  R5, 0x21(R6)
rn14:
        CALL rs1
        SHL  R1, 0x16
        ADD  R5, R5, R6
        IN   R5
        CALL rs1
        CALL rs1
        IADD R2, R6, 0x26
        LDD  R1, 0x4(R2)
        NOP
        IADD R5, R7, 0xD0FE
        NOP
        JZ   rn15
        ADD  R1, R1, R5
        IADD R5, R6, 0x6C23
        SWAP R5, R4
        LDM  R5, 0xD6CA
rn15:
        CALL rs1
        ADD  R1, R1, R7
        STD  R3, 0x21(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INC  R5
        NOP
        SHL  R1, 0x11
        IADD R4, R6, 0x2C
        STD  R0, 0x1(R4)
        AND  R5, R4, R4
        LDD  R2, 0xD(R6)
        JC   rn16
        MOV  R1, R0
rn16:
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
0xC81AA4CF
0x7CA4A704
0x94139FDC
0x7630B74F
0x25A80342
0x4BB95E18
0x9ACCAF75
0x1748B846
0xE34B4E85
0xEDB234DA
0x700769AB
0x8EAB891C
0xE7EBD599
0xEEEE1F7A
0xB2B5A86F
0x7D3F64A0
0xB19ED421
0x3920C5B8
0xC4C52C61
0xDF0CD3B7
0xC0B859C4
0x23344731
0x8014C771
0x29E5C329
0x93350DE9
0x2878A8C7
0x1D808854
0xB68922EA
0xBD858F47
0xA8E8E851
0x3AE3ACDE
0x0F03FF44
0xA18FEB13
0xB537980A
0xB0BBDE01
0xFCED0CFF
0x0F59DB3F
0xF2B82FEB
0x660D0E3A
0x01F9391D
0x6A076386
0x42BE49D0
0x3ED39B01
0x2CE6E1E6
0x45201DA0
0x9A3B76A8
0x83213DBA
0x310117E6
0x995FED47
0x7A6AB437
0xE0D72549
0x69B3EAA7
0x152F7FCA
0x2E3406BC
0x0D84BE8F
0x40052135
0x02E1CDDA
0x8475E121
0xC719A93E
0xF72AAF37
0x5F0BABBB
0x19F57C0D
0xE7D5C275
0xDB22EF35
