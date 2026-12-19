; ==========================================================================
; Program 473: Random stress 43
; Family: random   variant: -
; IN.PORT = 409B2403
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5E70A88A  R2=BCE15114  R3=54304801  R4=409B2403  R5=49F4DA0B  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(9): 900 D1B0476E 900 2E4FB891 5E70A88A BCE15114 54304801 409B2403 49F4DA0B
;   instructions executed: 363
; ==========================================================================
; Random stress 43
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x3574
        LDM  R2, 0xE8FE
        LDM  R3, 0x3373
        LDM  R4, 0x7E26
        LDM  R5, 0x9704
        SUB  R4, R4, R5
        IADD R1, R6, 0x29
        LDM  R5, 0x63
        STD  R7, 0xA(R1)
        ADD  R1, R6, R5
        JMP  rn1
        CMP  R2, R1
        ADD  R2, R2, R7
rn1:
        SHL  R4, 0x19
        CALL rs2
        SETC
        NOT  R2
        OUT  R6
        JC   rn2
        SWAP R4, R2
        SWAP R2, R5
rn2:
        CALL rs1
        MOV  R1, R2
        MOV  R3, R5
        IADD R1, R6, 0x24
        LDM  R5, 0x12
        LDD  R4, 0x4(R1)
        LDD  R2, 0x33(R6)
        PUSH R4
        POP  R2
        AND  R2, R0, R5
        LDM  R7, 0x6
rn3:
        IADD R4, R6, 0x1A
        LDM  R1, 0x3
        LDM  R3, 0x50
        LDD  R5, 0x4(R4)
        ADD  R3, R7, R5
        INT  1
        STD  R2, 0x19(R6)
        LDM  R4, 0x98E8
        LDM  R4, 0xB2DF
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        LDD  R4, 0x13(R6)
        JN   rn5
        SUB  R3, R7, R3
        STD  R4, 0x17(R6)
rn5:
        LDM  R7, 0x1
rn6:
        JN   rn8
        SUB  R3, R3, R3
rn8:
        ADD  R1, R6, R6
        IADD R1, R6, 0xE
        LDM  R3, 0x42
        STD  R4, 0x7(R1)
        IADD R1, R6, 0x27
        LDM  R2, 0x4A
        LDM  R3, 0xFFDA
        LDD  R3, 0xC(R1)
        STD  R2, 0x2C(R6)
        JC   rn9
        IADD R4, R4, 0x6551
rn9:
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        JC   rn10
        OUT  R7
        ADD  R2, R4, R7
rn10:
        NOT  R4
        JZ   rn11
        NOP
        ADD  R3, R5, R3
        CMP  R0, R4
        SUB  R1, R7, R1
rn11:
        SHR  R4, 0x8
        STD  R7, 0x2(R6)
        OUT  R3
        NOT  R1
        JZ   rn12
        INC  R3
        STD  R4, 0x12(R6)
rn12:
        JN   rn13
        SWAP R1, R4
rn13:
        SUB  R3, R5, R3
        OUT  R6
        SETC
        SETC
        JZ   rn14
        NOT  R5
        MOV  R3, R5
rn14:
        OUT  R5
        LDD  R1, 0x3E(R6)
        MOV  R5, R7
        IADD R4, R6, 0x24
        LDM  R3, 0xFFB3
        LDM  R2, 0xFFDB
        STD  R6, 0x5(R4)
        STD  R1, 0x2C(R6)
        PUSH R0
        ADD  R1, R1, R6
        LDD  R5, 0x3D(R6)
        STD  R2, 0x29(R6)
        POP  R2
        JMP  rn15
        LDD  R2, 0xB(R6)
        OUT  R4
        SUB  R5, R1, R5
        SWAP R5, R5
rn15:
        AND  R3, R1, R3
        STD  R1, 0x15(R6)
        CALL rs1
        NOP
        JZ   rn16
        LDD  R4, 0x36(R6)
        SHL  R3, 0xA
rn16:
        INC  R1
        CMP  R3, R3
        INT  0
        LDM  R7, 0x5
rn17:
        LDD  R5, 0x1(R6)
        LDD  R2, 0x24(R6)
        PUSH R4
        STD  R3, 0x1E(R6)
        POP  R2
        MOV  R1, R4
        NOP
        IADD R7, R7, -0x1
        JZ   rn18
        JMP  rn17
rn18:
        ADD  R2, R4, R4
        IN   R4
        SETC
        INC  R3
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        PUSH R3
        SHR  R4, 0x8
        SUB  R4, R3, R0
        STD  R2, 0x39(R6)
        POP  R5
        ADD  R2, R3, R6
        JC   rn19
        SWAP R3, R4
rn19:
        INT  0
        RET
rs2:
        AND  R3, R5, R2
        STD  R1, 0x2(R6)
        AND  R2, R1, R6
        JZ   rn20
        CMP  R5, R6
        SUB  R2, R2, R1
rn20:
        SUB  R1, R2, R1
        SHL  R5, 0x13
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
0x6BCA9DB1
0x49F4DA0B
0x7E9424F4
0x968944AE
0x5A1B37CD
0xB0420D99
0x2D99B92C
0x902C1F35
0x9DD5A7BF
0x25B4CC9B
0x27BD390B
0xDC5DA90C
0xB9125F66
0x8D01687E
0x553C31C7
0xFF422F34
0x9BE4E22F
0x5D84DE84
0x9779508D
0x0CA02B9E
0x4351EA33
0x184D20A3
0x77698A8D
0xC5ACA2A4
0x6C8C94EE
0x9315F6C9
0xDEAF6EAD
0x96AF6CFF
0xC911D64F
0xCE71CF27
0xD1B0476E
0xBAE2E538
0xE2135E54
0x9EB964E0
0x4479AFB9
0xAE9F2644
0x097C57BC
0xD26255B9
0xBC383A10
0xFDC83711
0xC1847FC5
0xD15C432B
0x061007E2
0x452C936B
0xADCE7CE6
0xB833BD19
0xAF023E1A
0x6AC580D4
0xEBFB8489
0xDB6FA61A
0xBCA40D4B
0xAA55EC96
0x98AEBC70
0x8BCA41AB
0x5E70A88A
0x767F927C
0x087F0CDF
0xBFA15822
0x6E1E2467
0xAACB23A2
0x46A95848
0xD02C2098
0xFA550352
0xA4186710
