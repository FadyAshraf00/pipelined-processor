; ==========================================================================
; Program 480: Random stress 50
; Family: random   variant: -
; IN.PORT = 9EFBF63E
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3E62  R2=0  R3=3338  R4=FFFFFFB0  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(10): FFFFFEC5 667 0 0 0 3E62 0 3338 FFFFFFB0 0
;   instructions executed: 294
; ==========================================================================
; Random stress 50
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xC2
        LDM  R2, 0xBE9D
        LDM  R3, 0x81E0
        LDM  R4, 0x9FAE
        LDM  R5, 0x7E49
        IADD R1, R6, 0x26
        LDD  R1, 0x4(R1)
        AND  R1, R6, R0
        SHL  R2, 0x14
        STD  R1, 0xD(R6)
        CALL rs1
        LDD  R1, 0xE(R6)
        IADD R1, R6, 0x13
        STD  R2, 0x0(R1)
        LDM  R7, 0x1
rn1:
        SETC
        NOT  R5
        LDM  R4, 0x5070
        NOT  R4
        PUSH R5
        ADD  R5, R2, R5
        POP  R4
        SUB  R4, R1, R4
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        NOP
        IADD R5, R6, 0x15
        STD  R7, 0x9(R5)
        SUB  R1, R2, R0
        NOT  R2
        MOV  R1, R2
        CALL rs1
        NOT  R2
        PUSH R7
        NOP
        POP  R1
        SHL  R3, 0x5
        SETC
        SHL  R4, 0x8
        STD  R2, 0x26(R6)
        PUSH R2
        POP  R4
        JN   rn3
        SHR  R1, 0xB
rn3:
        IADD R2, R6, 0x12
        LDM  R5, 0x31
        LDM  R4, 0xFFE8
        LDD  R2, 0xE(R2)
        PUSH R0
        AND  R1, R6, R6
        LDM  R3, 0xFF61
        IADD R2, R7, 0xB0E3
        POP  R5
        IADD R2, R6, 0x24
        LDM  R5, 0xFFBF
        LDD  R4, 0xD(R2)
        IADD R2, R6, 0x4
        LDM  R3, 0x1E
        LDD  R3, 0xF(R2)
        NOP
        LDM  R7, 0x6
rn4:
        JN   rn6
        SHR  R2, 0x9
rn6:
        NOP
        PUSH R4
        LDD  R3, 0xC(R6)
        POP  R3
        STD  R2, 0x24(R6)
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        PUSH R0
        ADD  R5, R5, R0
        INC  R2
        POP  R1
        PUSH R1
        IN   R4
        NOP
        POP  R5
        PUSH R5
        MOV  R2, R6
        LDD  R5, 0x15(R6)
        ADD  R1, R1, R2
        POP  R4
        SHL  R3, 0x9
        SHR  R1, 0xB
        IADD R5, R6, 0x1AA8
        LDM  R2, 0x667C
        STD  R2, 0x5(R6)
        LDM  R1, 0x6D7F
        JN   rn7
        LDD  R5, 0x1C(R6)
        NOT  R5
        IN   R3
        SHR  R5, 0x16
rn7:
        JC   rn8
        SHR  R5, 0xB
        INC  R5
        SETC
        MOV  R4, R5
rn8:
        JZ   rn9
        SHL  R1, 0x1
        ADD  R3, R7, R1
        SUB  R4, R4, R5
rn9:
        OUT  R4
        INT  1
        CMP  R0, R1
        STD  R5, 0x11(R6)
        SUB  R3, R3, R1
        CMP  R5, R7
        IADD R3, R2, 0x8BA5
        LDD  R3, 0x29(R6)
        JN   rn10
        MOV  R5, R1
rn10:
        SWAP R1, R4
        STD  R1, 0x34(R6)
        STD  R0, 0xA(R6)
        SUB  R5, R3, R4
        IADD R4, R6, 0x4
        LDM  R5, 0xFFB9
        STD  R3, 0x5(R4)
        JC   rn11
        SHR  R2, 0x4
rn11:
        MOV  R5, R3
        STD  R4, 0x1E(R6)
        SHL  R3, 0x1C
        STD  R1, 0x19(R6)
        JZ   rn12
        LDD  R4, 0x8(R6)
        STD  R3, 0x14(R6)
        AND  R5, R4, R1
        SHR  R5, 0x4
rn12:
        INC  R4
        LDM  R7, 0x4
rn13:
        CMP  R5, R1
        ADD  R3, R3, R3
        IADD R1, R6, 0xDD76
        PUSH R6
        ADD  R3, R3, R2
        SHL  R4, 0x11
        OUT  R2
        POP  R4
        IADD R4, R6, 0x2C
        LDM  R5, 0xFFB0
        STD  R3, 0xF(R4)
        PUSH R5
        LDD  R2, 0x27(R6)
        STD  R1, 0x22(R6)
        POP  R4
        JZ   rn15
        SETC
        AND  R2, R0, R0
        SUB  R5, R4, R5
        STD  R2, 0x3B(R6)
rn15:
        IADD R7, R7, -0x1
        JZ   rn14
        JMP  rn13
rn14:
        LDM  R1, 0x3E62
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        IADD R5, R6, 0x24
        LDD  R1, 0x3(R5)
        LDM  R5, 0x57B9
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
0x8DB49BD4
0xA1ED34CE
0xD311B697
0x39525712
0x8D50F4AA
0x73E7F50B
0x2BF98649
0x7D77DDC9
0x73D282C9
0x5CD9EF30
0x684CDF80
0x1364C631
0xD08503F8
0xD7EA30BA
0xAEB8DF1B
0x52DFCDEE
0xEA798B29
0x9F26B977
0xF776D144
0xCC8B83AD
0xFFAA170C
0x24242BB8
0x898D60B0
0x1EA9187E
0x2878D0D7
0x0FE1A7BC
0xAA1E726D
0xC531F8FA
0xB10FA519
0x6364E2ED
0xCAA68B2C
0x9C1BC73E
0x6F10F0FD
0xB783673A
0x07C40B3B
0x162EE8A6
0x5D49312D
0xD271AC66
0x72BC63EB
0xA8E7F581
0x9CDCB517
0x362E7ED0
0x40D289DD
0x7DB44D84
0xFA1F5A4D
0xE1DE07CB
0x6FBB5A61
0xBDDB5302
0xC9A8E1D9
0x53804A39
0x34864A33
0x36F3933F
0x67A02526
0x48DDA921
0x2CD82D6B
0xC0A5BCFE
0xC23744E9
0xCBC48CE7
0xCCF4FA89
0xBE913FFF
0x67A56DA0
0xF3FC1C0C
0x07CD9D5B
0x12BF142B
