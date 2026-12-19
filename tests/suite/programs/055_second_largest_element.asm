; ==========================================================================
; Program 055: Second Largest Element
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80C  R2=0  R3=C6  R4=7D  R5=FFFFFF5A  R6=123  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(2): C6 7D
;   instructions executed: 126
; ==========================================================================
; Second Largest Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0xC
        LDM  R3, 0x8000
        LDM  R4, 0x8000
sl_l:   LDD  R5, 0x0(R1)
        SUB  R6, R3, R5
        JN   sl_nb
        SUB  R6, R4, R5
        JN   sl_n2
        JMP  sl_nx
sl_nb:  MOV  R4, R3
        MOV  R3, R5
        JMP  sl_nx
sl_n2:  MOV  R4, R5
sl_nx:  INC  R1
        IADD R2, R2, -0x1
        JZ   sl_d
        JMP  sl_l
sl_d:   OUT  R3
        OUT  R4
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
0x0000006B
0xFFFFFFEA
0xFFFFFF72
0x0000003B
0x000000C6
0x00000027
0xFFFFFF7E
0x00000077
0xFFFFFF54
0x0000007D
0xFFFFFFE3
0xFFFFFF5A
