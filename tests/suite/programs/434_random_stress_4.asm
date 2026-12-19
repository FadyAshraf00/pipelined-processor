; ==========================================================================
; Program 434: Random stress 4
; Family: random   variant: -
; IN.PORT = 93DF0561
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=91B  R2=14B1605B  R3=EB4E9FA4  R4=4F  R5=905  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(15): 92C 0 FFFFFFFF B398E3DD FFFFFFE8 FFFFFFE7 FFFFFFE6 FFFFFFE5 FFFFFFE4 FFFFFFE3 91B 14B1605B EB4E9FA4 4F 905
;   instructions executed: 506
; ==========================================================================
; Random stress 4
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x80E3
        LDM  R2, 0x89CA
        LDM  R3, 0x2A47
        LDM  R4, 0x4C02
        LDM  R5, 0x2007
        LDD  R4, 0x2E(R6)
        PUSH R1
        SUB  R5, R1, R2
        SUB  R2, R0, R2
        POP  R1
        IADD R2, R2, 0x6FD5
        SWAP R4, R3
        ADD  R5, R5, R5
        INC  R3
        AND  R5, R3, R5
        LDD  R3, 0x2C(R6)
        NOT  R5
        SETC
        CALL rs1
        ADD  R2, R2, R6
        IADD R4, R6, 0x6
        LDM  R1, 0xFFA3
        LDD  R2, 0x0(R4)
        IADD R4, R6, 0xE
        STD  R6, 0x4(R4)
        CALL rs2
        SHR  R5, 0x13
        SUB  R5, R7, R5
        JC   rn1
        MOV  R4, R3
rn1:
        MOV  R2, R3
        CMP  R4, R0
        OUT  R2
        JZ   rn2
        ADD  R2, R2, R6
        IADD R4, R6, 0xF868
rn2:
        JZ   rn3
        SWAP R2, R4
        IADD R1, R1, 0x2551
        IN   R2
        NOP
rn3:
        NOP
        AND  R1, R1, R7
        ADD  R1, R0, R2
        LDM  R7, 0x3
rn4:
        PUSH R3
        SWAP R2, R1
        POP  R5
        SHR  R4, 0x19
        IADD R2, R6, 0x1B
        LDM  R4, 0xFFA7
        LDM  R4, 0xD
        STD  R0, 0x1(R2)
        CALL rs1
        IADD R7, R7, -0x1
        JZ   rn5
        JMP  rn4
rn5:
        IADD R3, R6, 0x7
        STD  R2, 0xB(R3)
        SHR  R1, 0x12
        SETC
        ADD  R1, R1, R1
        INC  R4
        PUSH R4
        POP  R3
        OUT  R1
        JN   rn6
        NOT  R1
rn6:
        JMP  rn7
        ADD  R5, R5, R7
        IADD R1, R1, 0x215E
        LDM  R2, 0xE6C4
        IN   R4
rn7:
        LDM  R7, 0x2
rn8:
        OUT  R1
        PUSH R3
        SETC
        POP  R3
        CALL rs2
        SETC
        SWAP R5, R2
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        SHL  R2, 0x1E
        STD  R3, 0x27(R6)
        ADD  R5, R4, R3
        NOT  R3
        CALL rs2
        SUB  R4, R4, R2
        INT  1
        IN   R1
        LDD  R2, 0x12(R6)
        CALL rs2
        LDD  R3, 0x2D(R6)
        PUSH R6
        POP  R4
        JZ   rn10
        NOT  R5
        SETC
rn10:
        JZ   rn11
        NOP
        CMP  R4, R3
        AND  R4, R7, R4
rn11:
        INC  R2
        JN   rn12
        NOP
        ADD  R3, R1, R3
rn12:
        LDM  R7, 0x6
rn13:
        INT  1
        AND  R5, R2, R2
        INC  R2
        NOT  R5
        JN   rn15
        STD  R4, 0x19(R6)
        NOP
        ADD  R3, R3, R0
rn15:
        OUT  R5
        IADD R7, R7, -0x1
        JZ   rn14
        JMP  rn13
rn14:
        INT  0
        STD  R6, 0x33(R6)
        LDM  R5, 0x6FAE
        IADD R3, R6, 0x11
        LDM  R4, 0x2F
        LDD  R2, 0x1(R3)
        CALL rs2
        ADD  R3, R2, R4
        IADD R3, R6, 0x2C
        STD  R0, 0x6(R3)
        SHR  R2, 0xB
        LDD  R5, 0x16(R6)
        IADD R4, R6, 0xD
        LDM  R1, 0x6
        LDD  R2, 0x4(R4)
        LDD  R4, 0x4(R6)
        CALL rs1
        JC   rn16
        SHL  R2, 0x1A
        LDD  R3, 0x2C(R6)
rn16:
        AND  R5, R6, R7
        SUB  R5, R6, R5
        CALL rs1
        CMP  R1, R5
        IADD R5, R6, 0x5
        LDM  R4, 0x4F
        LDD  R1, 0xD(R5)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SETC
        PUSH R2
        CMP  R5, R3
        SHL  R3, 0x8
        POP  R3
        NOT  R3
        JC   rn17
        SHL  R1, 0xB
        NOT  R5
rn17:
        SETC
        RET
rs2:
        AND  R3, R1, R6
        INT  1
        IADD R3, R6, 0x2C
        LDM  R2, 0x16
        STD  R6, 0x6(R3)
        NOT  R5
        LDD  R1, 0xC(R6)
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
0x19DAB25B
0x8C3ECE2A
0x4AB7E994
0xA6A52A96
0xB7BCC424
0x3A4A403F
0x1B26A9BE
0x494E0C53
0xFB0C6DDC
0xABC2F568
0x2FE3B219
0xCE692E7B
0xB398E3DD
0x3F783CF3
0x63CABB70
0xB02F3335
0x3959BBF7
0x14B1605B
0x96F88709
0x097222BA
0x4C6E93BE
0xFBCA3CA1
0x34EE6DC7
0xAD179447
0xA1126842
0xFFB4AC7C
0xDE6A1E29
0xEEF06AFD
0x06D36CDC
0x4FDACBB7
0x4B421BC2
0xD056457E
0x77FF30DC
0xC3E249AB
0xD25174FD
0xD4D0D6F8
0xC8768701
0x1CA58187
0x2269D6B2
0xE4F3502B
0xDE21D21A
0x2F6C65F1
0x74B22F36
0xA7E7A39B
0x3BF778AE
0x21C7B576
0xE733C4BC
0x32043160
0xEC8E2C21
0x98A7CCF7
0xD6CCFD70
0x02C2A20F
0x4D8ED4AD
0x3E5CDE65
0x5073A029
0x621F055E
0xB1DA0A3F
0xEC245A17
0x282EB4CA
0x37868879
0x8D99FC75
0xD5BD4CD6
0x044F765B
0x628A120F
