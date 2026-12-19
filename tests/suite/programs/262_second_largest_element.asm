; ==========================================================================
; Program 262: Second Largest Element
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=812  R2=E6  R3=FFFFFF85  R4=87  R5=0  R6=0  R7=6B
;   SP=FFF  Flags(C N Z)=100  OUT(2): 87 6B
;   instructions executed: 201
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
        NOP
        LDM  R6, 0x12
        NOP
        NOP
        LDM  R4, 0x8000
        NOP
        NOP
        LDM  R7, 0x8000
sl_l:   LDD  R3, 0x0(R1)
        SUB  R2, R4, R3
        JN   sl_nb
        SUB  R2, R7, R3
        JN   sl_n2
        JMP  sl_nx
sl_nb:  MOV  R7, R4
        NOP
        NOP
        NOP
        MOV  R4, R3
        NOP
        JMP  sl_nx
sl_n2:  MOV  R7, R3
sl_nx:  INC  R1
        IADD R6, R6, -0x1
        JZ   sl_d
        JMP  sl_l
        NOP
        NOP
        NOP
sl_d:   OUT  R4
        OUT  R7
        NOP
        NOP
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
0xFFFFFF59
0x00000087
0xFFFFFFE8
0xFFFFFF69
0xFFFFFF6C
0xFFFFFFEA
0xFFFFFFE6
0xFFFFFF88
0xFFFFFFD6
0xFFFFFF93
0x0000005D
0x00000064
0x0000006B
0xFFFFFFEC
0x00000063
0x0000000C
0xFFFFFFCE
0xFFFFFF85
