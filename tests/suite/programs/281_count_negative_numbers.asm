; ==========================================================================
; Program 281: Count Negative Numbers
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=F  R2=81E  R3=0  R4=0  R5=FFFFFFDE  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): F
;   instructions executed: 613
; ==========================================================================
; Count Negative Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        INT  0
        LDM  R3, 0x1E
        INT  1
        LDM  R1, 0x0
cn_l:   LDD  R5, 0x0(R2)
        INT  0
        CMP  R5, R0
        JN   cn_y
        JMP  cn_n
cn_y:   INC  R1
cn_n:   INC  R2
        IADD R3, R3, -0x1
        JZ   cn_d
        JMP  cn_l
cn_d:   OUT  R1
        INT  1
        HLT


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
.ORG 800
0x00000022
0xFFFFFFFA
0x00000023
0x00000028
0xFFFFFFFC
0x00000020
0x00000027
0xFFFFFFFE
0x00000021
0x00000027
0xFFFFFFD0
0xFFFFFFE3
0xFFFFFFE0
0x0000002D
0x00000007
0xFFFFFFE1
0x00000028
0xFFFFFFE2
0xFFFFFFDA
0x0000000A
0xFFFFFFF3
0xFFFFFFE7
0xFFFFFFD4
0x00000011
0xFFFFFFFE
0x00000032
0x00000006
0xFFFFFFF2
0x00000028
0xFFFFFFDE
