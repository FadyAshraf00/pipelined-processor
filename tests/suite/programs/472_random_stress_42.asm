; ==========================================================================
; Program 472: Random stress 42
; Family: random   variant: -
; IN.PORT = 32D30E3A
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFF602  R2=45B0  R3=C4848030  R4=6DAD  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(8): 0 4CE8F588 C48396E4 FFFFF602 45B0 C4848030 6DAD 0
;   instructions executed: 333
; ==========================================================================
; Random stress 42
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x8E5B
        LDM  R2, 0xFF0
        LDM  R3, 0xB5ED
        LDM  R4, 0x29C3
        LDM  R5, 0xF56F
        SHL  R2, 0xD
        AND  R1, R5, R2
        IN   R1
        INC  R3
        INC  R4
        NOP
        IADD R2, R6, 0x2F
        LDM  R5, 0x3A
        LDM  R1, 0xFFC6
        LDD  R5, 0xE(R2)
        JMP  rn1
        SHL  R5, 0x11
rn1:
        IADD R1, R1, 0xCC9
        SHL  R2, 0x19
        PUSH R6
        SHL  R2, 0x1C
        INC  R5
        POP  R4
        LDD  R4, 0xD(R6)
        INT  1
        ADD  R1, R1, R7
        IADD R5, R6, 0x29
        STD  R3, 0xC(R5)
        ADD  R4, R1, R1
        LDM  R1, 0x8E8B
        IN   R3
        INC  R3
        PUSH R3
        NOP
        POP  R3
        CALL rs3
        STD  R3, 0x5(R6)
        PUSH R2
        SUB  R3, R6, R3
        SHR  R4, 0x5
        CMP  R4, R6
        POP  R4
        IADD R2, R6, 0x24
        STD  R5, 0x8(R2)
        JZ   rn2
        STD  R3, 0x2E(R6)
        IN   R1
        STD  R2, 0x38(R6)
        STD  R1, 0x7(R6)
rn2:
        IADD R5, R4, 0x4A50
        AND  R4, R4, R3
        AND  R1, R2, R6
        PUSH R4
        SETC
        POP  R3
        MOV  R3, R3
        ADD  R3, R3, R1
        NOT  R4
        PUSH R3
        POP  R5
        IADD R2, R6, 0x26
        LDM  R4, 0xFFC9
        LDD  R3, 0x7(R2)
        LDD  R1, 0x7(R6)
        LDM  R2, 0x9C11
        CALL rs2
        PUSH R2
        STD  R4, 0xB(R6)
        ADD  R4, R1, R4
        POP  R5
        IADD R1, R6, 0x1F
        LDM  R5, 0x13
        LDD  R2, 0xB(R1)
        INT  1
        ADD  R2, R0, R4
        SETC
        CALL rs2
        LDM  R7, 0x1
rn3:
        SHR  R5, 0x8
        IADD R2, R6, 0x10
        LDD  R1, 0xE(R2)
        SUB  R4, R6, R4
        INT  1
        STD  R5, 0x2(R6)
        PUSH R1
        SUB  R4, R4, R4
        OUT  R4
        STD  R4, 0x15(R6)
        POP  R5
        CALL rs3
        NOP
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        SHL  R1, 0x2
        OUT  R1
        IADD R5, R6, 0x29
        LDM  R1, 0x5B
        LDM  R1, 0x26
        STD  R5, 0x3(R5)
        IN   R3
        JZ   rn5
        SETC
        SUB  R1, R4, R6
        NOT  R3
        SWAP R1, R2
rn5:
        INT  0
        SUB  R2, R4, R2
        LDM  R3, 0xDB4F
        ADD  R5, R5, R0
        INT  0
        SHL  R4, 0x1E
        INC  R2
        LDM  R7, 0x2
rn6:
        SWAP R3, R5
        SUB  R3, R6, R3
        JN   rn8
        CMP  R4, R7
rn8:
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        PUSH R7
        POP  R2
        LDD  R5, 0x3B(R6)
        MOV  R3, R0
        ADD  R2, R5, R0
        IADD R5, R4, 0x53FB
        NOT  R5
        ADD  R2, R2, R5
        JC   rn9
        SHL  R1, 0x13
        SUB  R4, R4, R5
        LDD  R4, 0x14(R6)
        IADD R5, R5, 0xE73F
rn9:
        IN   R4
        IN   R1
        SWAP R3, R4
        IADD R2, R6, 0x2B
        STD  R0, 0xE(R2)
        SETC
        CALL rs3
        AND  R5, R6, R3
        SHR  R2, 0x3
        LDD  R1, 0x13(R6)
        INT  0
        AND  R1, R0, R0
        IADD R3, R6, 0x11
        LDM  R4, 0x32
        LDD  R2, 0xC(R3)
        IADD R4, R6, 0x24
        LDM  R3, 0x62
        LDM  R2, 0x49
        LDD  R3, 0x1(R4)
        SETC
        STD  R5, 0x2D(R6)
        OUT  R3
        IADD R1, R6, 0x1F
        LDM  R4, 0xFFC8
        STD  R0, 0x6(R1)
        LDM  R7, 0x4
rn10:
        JMP  rn12
        SWAP R4, R5
rn12:
        LDD  R4, 0x2A(R6)
        IADD R1, R6, 0x1E
        LDD  R5, 0x4(R1)
        LDM  R5, 0x7026
        ADD  R5, R5, R5
        IADD R1, R6, 0x2C
        LDM  R4, 0xFFA5
        LDD  R2, 0x6(R1)
        IADD R4, R6, 0x1F
        STD  R3, 0xC(R4)
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        ADD  R3, R3, R6
        NOT  R2
        ADD  R3, R3, R5
        PUSH R7
        NOP
        CMP  R4, R0
        NOT  R4
        POP  R5
        LDM  R4, 0x45B0
        PUSH R4
        IN   R1
        IADD R4, R6, 0x64AD
        LDM  R1, 0xF602
        POP  R2
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        IADD R2, R1, 0xCD51
        SWAP R4, R5
        PUSH R1
        POP  R5
        CMP  R6, R5
        OUT  R5
        RET
rs2:
        CMP  R4, R1
        LDD  R2, 0x2B(R6)
        STD  R5, 0x2E(R6)
        LDM  R3, 0xCD9A
        PUSH R4
        SUB  R5, R6, R5
        LDM  R4, 0x8B7
        INC  R1
        POP  R5
        RET
rs3:
        ADD  R3, R3, R2
        IN   R3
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
0x59B3627C
0x9C67B8A1
0x29877FF3
0x4C686AD6
0xEB07C68D
0xF0CC2DDA
0x3968C1F7
0x68EF7B5A
0x27FFB1F2
0x1B997E6E
0x3C36C572
0xED6BA5B0
0xF892B00D
0x7D49E1DC
0xE88BDAC6
0x9EDB7421
0x8BD5C91F
0x029DC4C5
0x9049EFB9
0x263AC508
0xB22B5525
0xE015C33E
0x755BC93E
0xCA35D3D6
0x901E8866
0x343902F9
0xD7F89EAB
0x5119C1BC
0x2D6F933B
0xAC913075
0xD33A3D62
0x119395C0
0x0D6C0983
0xCCA8A85B
0x47822273
0x036642F5
0x35EBB4E7
0xC48396E4
0xC98876DA
0xA308D354
0x445F5CCB
0x993A8487
0xA2686DD0
0x73D76352
0xBD72BE8B
0x10D8B71D
0xB9768D37
0x11F2D3AA
0xE10FD691
0x15BF2BFE
0x2CF9CD7D
0x78E87104
0xDBC09A6D
0x3B615D7C
0xE3AA397E
0xDA3861EE
0x9B2CE37D
0x7AD11ABA
0x3D54349E
0xBD347EF7
0x32885E79
0xC213A606
0x14C9CBED
0xE2AE5C17
