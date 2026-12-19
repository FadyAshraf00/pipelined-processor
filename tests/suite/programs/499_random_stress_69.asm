; ==========================================================================
; Program 499: Random stress 69
; Family: random   variant: -
; IN.PORT = FD533BB0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=92F  R2=124  R3=922  R4=FFFFE1CA  R5=0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(5): 92F 124 922 FFFFE1CA 0
;   instructions executed: 224
; ==========================================================================
; Random stress 69
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x267D
        LDM  R2, 0x5786
        LDM  R3, 0x3CA3
        LDM  R4, 0x1548
        LDM  R5, 0xFBBF
        PUSH R6
        CMP  R7, R7
        SUB  R4, R0, R4
        LDM  R4, 0x96EA
        POP  R5
        IADD R1, R2, 0x7699
        NOT  R1
        ADD  R2, R2, R5
        LDD  R1, 0x3F(R6)
        NOT  R2
        SHL  R1, 0x7
        SHL  R4, 0x1C
        IADD R4, R6, 0x12
        STD  R4, 0x0(R4)
        IN   R5
        IADD R5, R6, 0x26
        LDM  R1, 0xFFEB
        LDD  R4, 0x2(R5)
        PUSH R4
        LDD  R2, 0x2(R6)
        NOP
        AND  R3, R0, R3
        POP  R2
        ADD  R4, R0, R7
        CALL rs1
        JC   rn1
        IADD R2, R1, 0x35D6
        LDM  R3, 0x6D5C
        SETC
        STD  R2, 0x28(R6)
rn1:
        INT  0
        LDM  R3, 0xF5CB
        LDM  R7, 0x6
rn2:
        IADD R4, R6, 0x2F
        LDM  R3, 0xFFC3
        STD  R2, 0xB(R4)
        SWAP R4, R5
        JMP  rn4
        SHL  R1, 0x16
        CMP  R2, R1
        AND  R4, R6, R4
rn4:
        NOP
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        NOT  R4
        ADD  R4, R0, R1
        SWAP R4, R1
        SHR  R2, 0x1E
        ADD  R5, R7, R5
        INC  R4
        IADD R5, R6, 0x22
        STD  R3, 0x9(R5)
        SETC
        IADD R3, R2, 0xDB25
        SUB  R5, R0, R5
        IADD R2, R3, 0x6A5
        STD  R2, 0x36(R6)
        IADD R4, R6, 0x11
        LDM  R5, 0x9
        LDD  R4, 0xA(R4)
        MOV  R5, R0
        STD  R4, 0x35(R6)
        CMP  R1, R7
        CALL rs1
        JC   rn5
        SUB  R2, R6, R2
        ADD  R3, R6, R6
        MOV  R3, R6
        STD  R4, 0x0(R6)
rn5:
        PUSH R0
        SHL  R4, 0xA
        POP  R4
        CALL rs1
        SHR  R2, 0x3
        IADD R1, R6, 0x22
        STD  R0, 0xB(R1)
        STD  R6, 0x16(R6)
        SWAP R3, R1
        LDD  R4, 0x36(R6)
        INT  0
        MOV  R5, R7
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        AND  R2, R0, R0
        IADD R3, R6, 0x2F
        LDM  R4, 0x15
        STD  R3, 0xB(R3)
        ADD  R5, R3, R0
        STD  R3, 0x10(R6)
        INT  1
        IADD R2, R6, 0x26
        LDD  R5, 0x4(R2)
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
0x2A887CEF
0x863614BA
0x8B4E7462
0x8CC4ECE4
0x9345D6AE
0x8E7621F3
0xBB9979A8
0x96AB2B67
0x0BD54253
0xE32D6C06
0x59A2F9E4
0x1F48CE1C
0xC58423ED
0x860C3385
0xCF252F21
0x15DD7DCB
0x26486AD1
0x0E75EB95
0xDC09BF2A
0xEC594488
0x6EBA551B
0xFA97F93E
0x445A08FD
0xC55FFDEF
0x52EECC29
0x1A95F2DE
0x9776EC48
0x67F6DA28
0xAF1F813F
0x9B01C350
0x62912BEE
0xEF4ECAAE
0x378ECF75
0x72F313AD
0xA60E25A8
0xDAE7B68C
0x39B7D723
0xCEDB01F3
0x9DF05057
0x93B792B8
0xF827CDED
0x21F8C8B8
0x311366CD
0xE2234B9E
0xD30C8762
0x0E15DC02
0x0CBDC86A
0xC1FD782C
0xB4477E2D
0x7509643A
0xA630B225
0xA080F011
0xD303DBE1
0x960B3C84
0x40D67A94
0xFDCD0341
0x7462D961
0x240731D6
0xAC8295BA
0x2FEDE9FB
0xDF3383BE
0x4445FD8B
0xF2FA2E61
0xF46CDCC3
