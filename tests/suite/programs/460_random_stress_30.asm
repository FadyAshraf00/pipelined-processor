; ==========================================================================
; Program 460: Random stress 30
; Family: random   variant: -
; IN.PORT = DCD1158
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=0  R3=7878B08B  R4=907  R5=27  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=001  OUT(9): 0 FFFFFF9D A324E9CE 0 1 0 7878B08B 907 27
;   instructions executed: 564
; ==========================================================================
; Random stress 30
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x7F05
        LDM  R2, 0xEEFA
        LDM  R3, 0x5017
        LDM  R4, 0x10C0
        LDM  R5, 0xE5E
        SUB  R3, R6, R4
        IADD R5, R5, 0x74C3
        PUSH R1
        SUB  R4, R1, R4
        IN   R3
        ADD  R2, R2, R4
        POP  R5
        ADD  R4, R5, R1
        PUSH R7
        ADD  R4, R4, R6
        SHL  R2, 0x17
        POP  R3
        PUSH R6
        CMP  R1, R0
        POP  R5
        ADD  R1, R1, R3
        NOT  R3
        IADD R3, R6, 0xB
        LDM  R2, 0xFFAF
        LDM  R5, 0x0
        LDD  R3, 0x1(R3)
        SUB  R2, R1, R2
        JC   rn1
        OUT  R7
        SHR  R2, 0xA
        AND  R1, R5, R7
        ADD  R2, R2, R3
rn1:
        MOV  R5, R1
        JC   rn2
        CMP  R1, R6
        STD  R1, 0x19(R6)
rn2:
        SHL  R2, 0x1
        CALL rs1
        MOV  R2, R5
        CMP  R7, R4
        INT  1
        SUB  R2, R1, R0
        SUB  R4, R2, R6
        SWAP R1, R5
        LDM  R4, 0xA098
        LDD  R5, 0x28(R6)
        LDM  R1, 0xC83D
        LDM  R7, 0x1
rn3:
        SHR  R2, 0x5
        ADD  R4, R4, R2
        JC   rn5
        SUB  R4, R3, R1
        NOT  R3
rn5:
        PUSH R3
        ADD  R2, R2, R2
        SHL  R4, 0x1D
        CMP  R3, R7
        POP  R1
        PUSH R1
        STD  R6, 0x1D(R6)
        POP  R3
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        JMP  rn6
        SETC
rn6:
        LDD  R3, 0x1F(R6)
        JMP  rn7
        SHL  R1, 0x1E
        STD  R6, 0x23(R6)
rn7:
        SWAP R4, R3
        SUB  R1, R2, R1
        IADD R2, R6, 0x7
        STD  R7, 0xC(R2)
        STD  R4, 0x2C(R6)
        OUT  R0
        PUSH R6
        SUB  R2, R3, R3
        ADD  R5, R5, R4
        SETC
        POP  R5
        CMP  R2, R6
        LDD  R3, 0x32(R6)
        IADD R3, R6, 0x4
        LDM  R5, 0xFF9D
        LDD  R2, 0x8(R3)
        SHL  R4, 0xA
        NOT  R1
        JN   rn8
        SETC
        MOV  R2, R2
        NOP
rn8:
        OUT  R5
        JMP  rn9
        ADD  R1, R6, R5
rn9:
        IN   R5
        PUSH R7
        INC  R1
        INC  R2
        POP  R5
        AND  R3, R4, R1
        INC  R4
        IADD R5, R6, 0x1D
        LDM  R3, 0x2C
        LDD  R3, 0x8(R5)
        INC  R5
        SWAP R2, R4
        SHL  R5, 0x11
        AND  R3, R3, R4
        NOT  R5
        JN   rn10
        SWAP R4, R3
        MOV  R2, R2
        ADD  R3, R3, R6
        STD  R4, 0x29(R6)
rn10:
        STD  R3, 0x30(R6)
        NOP
        LDM  R1, 0x492C
        SWAP R2, R2
        STD  R6, 0x4(R6)
        INT  1
        STD  R4, 0x22(R6)
        AND  R1, R5, R7
        IADD R5, R6, 0x2C
        STD  R1, 0x4(R5)
        CALL rs1
        ADD  R4, R4, R0
        OUT  R5
        INT  0
        STD  R4, 0x35(R6)
        NOT  R1
        LDM  R5, 0x3B6A
        STD  R2, 0x1E(R6)
        JZ   rn11
        IN   R1
        LDD  R2, 0x11(R6)
        CMP  R2, R6
        MOV  R3, R7
rn11:
        IADD R1, R6, 0x2E
        LDD  R5, 0x5(R1)
        SETC
        NOP
        LDM  R7, 0x6
rn12:
        SHR  R1, 0x4
        CMP  R5, R3
        PUSH R4
        POP  R3
        LDD  R4, 0x26(R6)
        IN   R3
        JN   rn14
        IN   R3
rn14:
        CALL rs1
        PUSH R0
        SUB  R3, R3, R3
        POP  R2
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        OUT  R1
        IADD R4, R6, 0x4
        LDM  R2, 0x28
        LDD  R5, 0xE(R4)
        JN   rn15
        SETC
        SWAP R3, R3
rn15:
        IADD R5, R6, 0x28
        LDM  R1, 0xFFB5
        LDD  R3, 0x3(R5)
        LDM  R7, 0x5
rn16:
        SETC
        IADD R3, R6, 0x1C
        LDM  R2, 0x35
        STD  R4, 0x9(R3)
        LDM  R5, 0x47A2
        IADD R7, R7, -0x1
        JZ   rn17
        JMP  rn16
rn17:
        SUB  R5, R0, R5
        MOV  R2, R2
        SETC
        PUSH R5
        STD  R2, 0x1D(R6)
        ADD  R1, R3, R1
        IN   R5
        POP  R2
        NOT  R1
        IN   R5
        CALL rs1
        INT  1
        SUB  R2, R7, R6
        NOP
        JN   rn18
        STD  R6, 0x2F(R6)
        CMP  R3, R7
        STD  R1, 0x31(R6)
rn18:
        JC   rn19
        NOT  R5
        SHR  R3, 0x1E
        SUB  R4, R3, R5
        SUB  R3, R1, R3
rn19:
        IADD R3, R6, 0x22
        LDM  R2, 0xFFD0
        LDM  R4, 0xFFC6
        LDD  R4, 0x7(R3)
        NOP
        IADD R1, R6, 0x30
        LDM  R3, 0x4C
        LDM  R2, 0xFFD7
        LDD  R1, 0x3(R1)
        SWAP R1, R4
        PUSH R7
        SUB  R1, R4, R1
        POP  R3
        IN   R4
        LDM  R7, 0x6
rn20:
        JMP  rn22
        ADD  R2, R2, R1
        SHR  R5, 0x10
        SUB  R4, R5, R7
        NOP
rn22:
        LDM  R3, 0x75C1
        AND  R5, R2, R2
        LDD  R3, 0x12(R6)
        SETC
        IADD R7, R7, -0x1
        JZ   rn21
        JMP  rn20
rn21:
        SHL  R4, 0x1B
        SHR  R4, 0x1F
        LDD  R3, 0xA(R6)
        SWAP R1, R4
        CALL rs1
        JN   rn23
        SUB  R3, R5, R7
rn23:
        IADD R3, R6, 0x3
        LDM  R5, 0x27
        STD  R4, 0x0(R3)
        INT  1
        LDD  R2, 0xF(R6)
        IADD R4, R6, 0x7
        LDM  R2, 0xFFF8
        STD  R6, 0x3(R4)
        INT  1
        AND  R2, R7, R3
        LDD  R3, 0xB(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        NOP
        ADD  R5, R5, R1
        SETC
        JZ   rn24
        SETC
rn24:
        ADD  R4, R4, R4
        IADD R5, R4, 0xB5DE
        PUSH R0
        LDM  R2, 0x673D
        SUB  R4, R2, R0
        POP  R3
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
0xAB74BFF8
0xDE9E13FB
0x12CFE802
0xF6BF1E6C
0xCF9AB5C1
0x3A1A4EF0
0xD590AF8E
0xF53B3CE9
0xE2541994
0x152DC545
0x42C63C3F
0x7878B08B
0xD19299F7
0xF0A8AAD4
0x3058F0E8
0x2066DCDC
0xE4E356E8
0x6A8BBB67
0x6EF35917
0xAE3C7735
0xB6F6D4FA
0x0BE19992
0x5181DA66
0x6E3AFE13
0xCB05425F
0x1A62386A
0xA2966666
0xFD96B7FB
0x2A02B2C2
0x05815A31
0xA3149D17
0xBEE623D1
0x71EB516A
0x05A2334A
0x00A287A8
0xBAA5BE04
0x5BA49B55
0xFAEEB1A3
0xB819E47D
0xE87126C1
0x020C0102
0x3F070A81
0xD22F1934
0xD172A4EC
0xF2F393B9
0x8B56D556
0x802A0E1C
0x03A300DF
0x19DC5244
0x221A944F
0xEF410C2B
0x7E12CB30
0x36BE536F
0x75762EC6
0xF3E9B2D6
0xB79E6290
0x453E7BB4
0x4E39C323
0xB136C25B
0x3101401B
0xB118FD5E
0x25B95EDE
0xF01CDA8B
0xAB95CE97
