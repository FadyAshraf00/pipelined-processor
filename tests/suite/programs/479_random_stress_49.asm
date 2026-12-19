; ==========================================================================
; Program 479: Random stress 49
; Family: random   variant: -
; IN.PORT = 827353F5
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFF9C36  R2=78CD65  R3=7560DC1E  R4=4E69412  R5=4E69412  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(8): 900 0 901 FFFF9C36 78CD65 7560DC1E 4E69412 4E69412
;   instructions executed: 513
; ==========================================================================
; Random stress 49
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xBAD9
        LDM  R2, 0xB157
        LDM  R3, 0x48FB
        LDM  R4, 0xDA25
        LDM  R5, 0x72C8
        IADD R1, R6, 0x11
        LDM  R5, 0xFFB2
        LDM  R3, 0xFFC9
        LDD  R2, 0x8(R1)
        ADD  R3, R3, R0
        CALL rs1
        NOP
        STD  R5, 0x37(R6)
        IADD R1, R6, 0x16
        LDM  R5, 0x38
        LDM  R4, 0xFFF3
        STD  R5, 0x2(R1)
        IADD R4, R6, 0x2
        LDD  R5, 0x7(R4)
        PUSH R0
        LDD  R3, 0x10(R6)
        STD  R6, 0x27(R6)
        POP  R1
        SUB  R5, R5, R5
        JMP  rn1
        SUB  R5, R3, R5
        AND  R5, R6, R1
        NOT  R2
rn1:
        CALL rs3
        MOV  R2, R4
        PUSH R7
        SWAP R1, R4
        ADD  R4, R5, R5
        IN   R4
        POP  R4
        LDM  R7, 0x6
rn2:
        SHR  R1, 0x12
        CALL rs2
        PUSH R7
        INC  R1
        POP  R3
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        SUB  R2, R2, R2
        STD  R3, 0x3C(R6)
        JN   rn4
        OUT  R6
        INC  R5
rn4:
        SWAP R2, R5
        OUT  R5
        NOT  R4
        IADD R2, R6, 0x2F
        LDM  R4, 0xFFBB
        STD  R5, 0x2(R2)
        INT  0
        SHL  R2, 0x17
        PUSH R4
        SETC
        POP  R2
        IADD R5, R6, 0x1
        STD  R6, 0x6(R5)
        SWAP R2, R4
        CMP  R5, R0
        MOV  R4, R5
        LDD  R1, 0x1C(R6)
        AND  R5, R1, R5
        SETC
        SHR  R3, 0xB
        LDM  R7, 0x1
rn5:
        CALL rs2
        SUB  R3, R0, R2
        PUSH R0
        SETC
        POP  R2
        SUB  R2, R0, R1
        AND  R2, R4, R7
        IADD R7, R7, -0x1
        JZ   rn6
        JMP  rn5
rn6:
        CALL rs1
        IADD R3, R6, 0x14
        LDM  R2, 0x5A
        STD  R0, 0x0(R3)
        CALL rs1
        LDD  R3, 0x1E(R6)
        IN   R1
        INT  0
        JZ   rn7
        STD  R3, 0x6(R6)
        OUT  R4
        LDD  R3, 0x1F(R6)
        STD  R2, 0x35(R6)
rn7:
        SHL  R3, 0xA
        SUB  R4, R5, R4
        STD  R3, 0x11(R6)
        SUB  R2, R1, R1
        PUSH R1
        POP  R5
        INC  R3
        ADD  R5, R5, R1
        PUSH R4
        POP  R3
        IADD R5, R5, 0xEC28
        CALL rs2
        INC  R3
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        STD  R5, 0x14(R6)
        AND  R1, R4, R1
        INT  0
        LDD  R5, 0x39(R6)
        ADD  R5, R7, R3
        STD  R5, 0x2F(R6)
        INT  1
        SWAP R3, R1
        RET
rs2:
        NOT  R2
        INT  0
        JZ   rn8
        SWAP R4, R5
        NOT  R5
        STD  R6, 0x23(R6)
        IADD R1, R6, 0x9336
rn8:
        PUSH R6
        STD  R2, 0x28(R6)
        MOV  R2, R7
        POP  R3
        JZ   rn9
        SETC
        LDD  R3, 0x2A(R6)
        LDD  R2, 0x2E(R6)
        NOT  R5
rn9:
        JZ   rn10
        IN   R5
        IN   R5
        SHR  R2, 0x7
        ADD  R5, R7, R4
rn10:
        RET
rs3:
        INT  1
        PUSH R6
        POP  R4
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
0x8601D11B
0xADAC4B78
0xEEF0DFC4
0x7461261C
0xFF457272
0x8F2149E2
0x011E3971
0x0BBF3102
0x5D10C90F
0x8E815C64
0x4CF39B9B
0x4371E01E
0x7BD36F2F
0x23AD5142
0x5C8517A3
0xE251185C
0xE9BFBB7F
0x5AC9EA79
0x9921653E
0x422882B2
0x0203791B
0x809E515A
0x3D7D2AD0
0x6AAD4355
0xED783E7D
0x0C41DD75
0xE56D899E
0x3A26F39E
0x43EEABD3
0x5F1FA652
0x152ABAE3
0x152D5284
0xC1974DD4
0x3CCCA252
0xDF51F71B
0x54368FF2
0x4D3B70A1
0xF530AC8B
0x59C3B84A
0x8824D6C4
0x98EB22C0
0x127D14AC
0x7560DC1D
0x40F0BBBE
0x2E147E8F
0x10F7D905
0x3C66B2AD
0xEA685C12
0x41FE2231
0xCC273255
0x8CC23765
0x29A82381
0x39579475
0xAF592F4D
0x6F4E5443
0xF91462F0
0xA63174A4
0x51E7CE8F
0xD5FD0053
0x4AB73ABB
0x9CB17174
0x0E961011
0x5901EBAD
0x9AED68E8
