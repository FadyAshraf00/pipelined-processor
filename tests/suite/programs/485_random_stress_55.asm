; ==========================================================================
; Program 485: Random stress 55
; Family: random   variant: -
; IN.PORT = A4FEB467
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=DAB8DFB0  R2=3C  R3=900  R4=900  R5=81D1  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(8): 0 0 A4FEB467 DAB8DFB0 3C 900 900 81D1
;   instructions executed: 260
; ==========================================================================
; Random stress 55
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x881C
        LDM  R2, 0x747
        LDM  R3, 0xF73B
        LDM  R4, 0x6CC7
        LDM  R5, 0x9C84
        IADD R4, R6, 0xD
        LDM  R5, 0x1E
        LDM  R3, 0xFFA1
        LDD  R4, 0x5(R4)
        IADD R5, R6, 0x8
        STD  R7, 0x5(R5)
        IADD R3, R6, 0xA
        LDM  R1, 0x39
        STD  R5, 0x7(R3)
        PUSH R0
        SWAP R1, R1
        ADD  R3, R3, R6
        NOT  R1
        POP  R2
        SUB  R1, R2, R4
        SHR  R3, 0x19
        PUSH R4
        SUB  R3, R0, R1
        ADD  R1, R1, R4
        POP  R5
        INT  0
        JZ   rn1
        MOV  R2, R2
        SETC
        NOT  R4
rn1:
        PUSH R0
        MOV  R2, R7
        SETC
        NOT  R2
        POP  R2
        OUT  R0
        OUT  R0
        INT  0
        STD  R3, 0x39(R6)
        JZ   rn2
        MOV  R1, R7
        MOV  R2, R6
rn2:
        INT  1
        PUSH R3
        POP  R5
        PUSH R1
        POP  R5
        SUB  R1, R5, R1
        LDD  R2, 0x3F(R6)
        PUSH R6
        SHL  R2, 0x12
        NOT  R5
        LDM  R3, 0x52AC
        POP  R2
        JZ   rn3
        MOV  R1, R6
        AND  R4, R7, R4
        SHR  R5, 0xC
rn3:
        IADD R5, R0, 0xD10E
        IADD R1, R6, 0x2D
        LDM  R4, 0xFFB3
        LDM  R5, 0xFFB4
        STD  R1, 0x8(R1)
        INT  0
        STD  R0, 0xA(R6)
        IN   R5
        IADD R5, R6, 0x30
        LDM  R2, 0x4F
        LDM  R1, 0x53
        STD  R7, 0x9(R5)
        INC  R1
        STD  R0, 0x11(R6)
        STD  R7, 0x1B(R6)
        PUSH R2
        ADD  R4, R5, R2
        ADD  R3, R0, R5
        LDM  R3, 0x8BBF
        POP  R2
        CMP  R4, R5
        SWAP R1, R4
        SETC
        JC   rn4
        ADD  R1, R1, R6
        AND  R2, R7, R5
        INC  R5
rn4:
        SETC
        IN   R3
        PUSH R2
        SHL  R4, 0x10
        MOV  R2, R1
        OUT  R3
        POP  R5
        LDM  R7, 0x3
rn5:
        JC   rn7
        LDD  R1, 0x39(R6)
        MOV  R3, R2
        IN   R2
        NOP
rn7:
        PUSH R5
        POP  R2
        LDD  R3, 0xB(R6)
        IADD R5, R6, 0x11
        LDM  R2, 0xFFC7
        LDM  R4, 0x2C
        STD  R1, 0x7(R5)
        IADD R7, R7, -0x1
        JZ   rn6
        JMP  rn5
rn6:
        PUSH R3
        SHR  R2, 0x14
        POP  R2
        PUSH R0
        ADD  R2, R0, R4
        POP  R4
        IADD R5, R3, 0x8F29
        JC   rn8
        ADD  R5, R6, R4
rn8:
        SUB  R3, R7, R3
        IADD R2, R6, 0xE9F8
        PUSH R6
        POP  R3
        INT  1
        JC   rn9
        SUB  R5, R7, R5
rn9:
        SHR  R4, 0x3
        IADD R5, R6, 0x3
        STD  R1, 0x3(R5)
        IADD R4, R6, 0x30
        STD  R6, 0x4(R4)
        ADD  R1, R5, R7
        INT  0
        SUB  R2, R0, R3
        CALL rs1
        PUSH R6
        SETC
        POP  R4
        STD  R0, 0x22(R6)
        MOV  R5, R3
        CALL rs1
        ADD  R3, R6, R0
        SUB  R1, R5, R4
        SUB  R2, R4, R1
        IADD R1, R4, 0x6FD1
        AND  R2, R4, R0
        CALL rs1
        JN   rn10
        ADD  R1, R4, R6
rn10:
        PUSH R2
        SWAP R4, R3
        POP  R4
        SUB  R4, R6, R0
        LDD  R1, 0x5(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        ADD  R5, R4, R1
        CMP  R4, R0
        NOP
        IADD R3, R6, 0x0
        LDM  R2, 0x3C
        STD  R2, 0xB(R3)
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
0x95A7AFA4
0x6C16CBC2
0x26597626
0xEEEA0188
0x4A2C3956
0xDAB8DFB0
0xF17416A0
0x49C9607D
0x7B2BDBC4
0x320CA593
0xF60712ED
0x83D4F250
0xD9E9E9BC
0x33B93D23
0xCB8DD713
0xA3F9762A
0x680EC557
0x633A2EB9
0x0D09D84A
0xFDEAADDD
0x1B9F61E4
0xA781F9A5
0x41FAF057
0xA6D9139E
0xAA6FE1FE
0x14791F73
0xAFCB16EB
0x3B51C887
0x2752A618
0xA6747677
0x775B7B71
0x9224E950
0x285B7F58
0x64ADBC52
0x7D7FCA86
0x9F2BCE3E
0xA736B218
0x73C1C5B6
0x988796DB
0x909EBDCA
0xC4D2DA37
0xD21D57EF
0x1A71596D
0x2462D52B
0xC3DB0B66
0x39BCBC47
0x590171AF
0x7E3F9B04
0x61BDFCE1
0x1707F949
0x93ABE7E4
0x976D4D97
0xBDA7A9E2
0x5995EA49
0x7A4E3D6E
0xB51E9444
0x8BDA65F0
0xE04B7C2B
0x998A402B
0xE76DA15E
0xB41E885B
0xE5FD70CB
0xBBE4E7B3
0x767FE45F
