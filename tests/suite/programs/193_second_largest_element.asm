; ==========================================================================
; Program 193: Second Largest Element
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFFA  R2=8C  R3=0  R4=8A  R5=0  R6=8A  R7=808
;   SP=FFF  Flags(C N Z)=100  OUT(2): 8C 8A
;   instructions executed: 86
; ==========================================================================
; Second Largest Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x800
        LDM  R5, 0x8
        LDM  R2, 0x8000
        LDM  R6, 0x8000
sl_l:   LDD  R4, 0x0(R7)
        SUB  R1, R2, R4
        JN   sl_nb
        SUB  R1, R6, R4
        JN   sl_n2
        JMP  sl_nx
sl_nb:  MOV  R6, R2
        MOV  R2, R4
        JMP  sl_nx
sl_n2:  MOV  R6, R4
sl_nx:  INC  R7
        IADD R5, R5, -0x1
        JZ   sl_d
        JMP  sl_l
sl_d:   OUT  R2
        OUT  R6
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
0xFFFFFF8A
0xFFFFFF90
0xFFFFFF44
0xFFFFFFDD
0x00000037
0x0000008C
0x00000084
0x0000008A
