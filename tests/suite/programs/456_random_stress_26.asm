; ==========================================================================
; Program 456: Random stress 26
; Family: random   variant: -
; IN.PORT = 42C4DF3C
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3D  R2=3D  R3=F4DFD11C  R4=43FA6057  R5=91A  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(6): 0 3D 3D F4DFD11C 43FA6057 91A
;   instructions executed: 278
; ==========================================================================
; Random stress 26
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xD55F
        LDM  R2, 0x2D85
        LDM  R3, 0x8E31
        LDM  R4, 0xC53B
        LDM  R5, 0xE86
        NOP
        ADD  R2, R1, R6
        AND  R5, R7, R4
        PUSH R2
        ADD  R3, R3, R0
        SETC
        SWAP R5, R2
        POP  R3
        IADD R2, R6, 0x23
        STD  R7, 0x7(R2)
        STD  R5, 0x2A(R6)
        MOV  R2, R6
        SETC
        ADD  R1, R3, R0
        LDM  R1, 0x4E5C
        SHR  R4, 0x5
        LDM  R7, 0x2
rn1:
        LDM  R1, 0x9970
        PUSH R3
        CMP  R5, R1
        POP  R5
        PUSH R2
        POP  R1
        STD  R4, 0x22(R6)
        IADD R4, R6, 0x24
        LDM  R1, 0x51
        STD  R3, 0xD(R4)
        NOP
        PUSH R2
        STD  R6, 0x25(R6)
        POP  R1
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        INT  1
        INC  R2
        AND  R2, R2, R1
        AND  R1, R3, R6
        PUSH R1
        SUB  R3, R6, R3
        POP  R3
        PUSH R4
        SHL  R5, 0x16
        MOV  R5, R2
        SHR  R4, 0x9
        POP  R2
        CALL rs1
        SWAP R3, R4
        LDD  R4, 0xD(R6)
        SUB  R3, R7, R3
        NOT  R4
        SUB  R5, R0, R0
        PUSH R7
        LDD  R2, 0x3E(R6)
        NOT  R1
        STD  R5, 0x1F(R6)
        POP  R4
        SHL  R1, 0x9
        PUSH R0
        LDD  R5, 0x27(R6)
        LDM  R3, 0x40F5
        AND  R1, R7, R5
        POP  R1
        JN   rn3
        SWAP R3, R3
rn3:
        NOT  R5
        IN   R2
        IADD R3, R6, 0x2C
        LDM  R2, 0x60
        LDM  R5, 0x32
        STD  R2, 0x2(R3)
        IADD R5, R6, 0x12
        LDM  R1, 0x1C
        LDM  R2, 0x43
        LDD  R1, 0x0(R5)
        PUSH R3
        SWAP R3, R5
        POP  R1
        IADD R3, R6, 0x11
        LDM  R2, 0xA
        LDM  R5, 0x3
        STD  R5, 0xD(R3)
        INC  R5
        LDM  R7, 0x6
rn4:
        PUSH R7
        STD  R2, 0x2D(R6)
        STD  R2, 0x3A(R6)
        POP  R1
        LDM  R1, 0x8544
        JC   rn6
        SUB  R5, R7, R5
rn6:
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        JC   rn7
        ADD  R5, R6, R1
        SUB  R4, R6, R4
rn7:
        JZ   rn8
        STD  R1, 0x16(R6)
rn8:
        LDD  R2, 0x17(R6)
        AND  R4, R1, R3
        INC  R3
        SUB  R5, R5, R3
        SHL  R5, 0x16
        INC  R1
        SHL  R4, 0x5
        JC   rn9
        AND  R3, R2, R7
rn9:
        IADD R4, R6, 0x1C
        LDM  R3, 0x27
        LDD  R2, 0xB(R4)
        LDD  R1, 0x3B(R6)
        ADD  R5, R1, R2
        CALL rs1
        INT  0
        IADD R4, R6, 0x5B63
        INT  1
        PUSH R0
        POP  R1
        SUB  R2, R4, R0
        ADD  R1, R3, R6
        IADD R1, R6, 0x23
        LDM  R2, 0xFFC5
        LDD  R4, 0x0(R1)
        LDD  R1, 0x17(R6)
        IADD R3, R6, 0x23
        STD  R3, 0xA(R3)
        SHR  R2, 0x15
        MOV  R3, R1
        JC   rn10
        SUB  R5, R5, R7
        INC  R1
        LDM  R1, 0xFB58
        INC  R4
rn10:
        ADD  R3, R3, R4
        OUT  R0
        JMP  rn11
        LDM  R1, 0x81E9
        INC  R5
        NOT  R4
        NOT  R3
rn11:
        NOT  R4
        SETC
        NOP
        JC   rn12
        SHL  R4, 0x18
rn12:
        SHR  R2, 0x1A
        CALL rs1
        SUB  R5, R2, R4
        IADD R4, R6, 0x1A
        LDM  R2, 0x3D
        STD  R7, 0x8(R4)
        NOT  R3
        ADD  R4, R4, R1
        CALL rs1
        INT  0
        SWAP R4, R4
        CMP  R5, R5
        SWAP R5, R4
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        NOT  R5
        MOV  R1, R2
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
0xAF792716
0xE93C08EC
0xD3168BCD
0x2A538BFA
0x455DCC30
0xDEC1B976
0x9E613198
0x62F8C1A7
0x0258DA7D
0x72DB17B5
0x7A9C6DD9
0x76F35F28
0x3A7D25DE
0x46DC6C5A
0x9D6CF040
0xA025291E
0xB831D38B
0x5DABE9C7
0xBE745FF6
0x9E5A1C8B
0x790C9AEC
0x289DC752
0xB85B6BD5
0x4F1A8F3C
0x3837CB54
0xB3A6DC35
0x3A0FADAA
0xEC30CBFE
0xDD3142A7
0x532C5F92
0x7715B972
0xFA805435
0x31C0CC32
0xC3931472
0x3CC36DBD
0xBC059FA7
0xBA6CEAAC
0x94E682A8
0x973027FA
0x148DB344
0x62A489CF
0x458234EB
0x876299DE
0x08CCC31D
0x855F9EFD
0xA52BBD04
0x3F3AE748
0xCF2C2FFB
0x0C8D49B0
0x605EB597
0x6E2224C8
0xA9CACDA0
0x34E453DD
0x0413AA3A
0x065C0975
0x33A5ACE4
0xD5467900
0x6335CEE8
0x05F334A3
0x734F12C8
0x9446D857
0x324E6A52
0xE33B3458
0x69837C0B
