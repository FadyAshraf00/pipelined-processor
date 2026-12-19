; ==========================================================================
; Program 331: Second Largest Element
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=809  R2=111  R3=FFFFFF5B  R4=0  R5=0  R6=C7  R7=6C
;   SP=FFF  Flags(C N Z)=100  OUT(2): C7 6C
;   instructions executed: 276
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
        LDM  R4, 0x9
        LDM  R6, 0x8000
        LDM  R7, 0x8000
sl_l:   LDD  R3, 0x0(R1)
        SUB  R2, R6, R3
        JN   sl_nb
        SUB  R2, R7, R3
        JN   sl_n2
        INT  1
        JMP  sl_nx
sl_nb:  MOV  R7, R6
        MOV  R6, R3
        JMP  sl_nx
sl_n2:  MOV  R7, R3
sl_nx:  INC  R1
        IADD R4, R4, -0x1
        INT  0
        JZ   sl_d
        JMP  sl_l
sl_d:   OUT  R6
        OUT  R7
        INT  0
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
0xFFFFFFE2
0x0000005C
0xFFFFFFC1
0xFFFFFF6D
0x000000C7
0xFFFFFF94
0x0000006C
0x0000003A
0xFFFFFF5B
