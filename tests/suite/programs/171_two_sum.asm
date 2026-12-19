; ==========================================================================
; Program 171: Two Sum
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=6  R2=FFFFFFF8  R3=4  R4=FFFFFFF8  R5=9  R6=8  R7=FFFFFFEF
;   SP=FFF  Flags(C N Z)=000  OUT(2): 4 6
;   instructions executed: 276
; ==========================================================================
; Two Sum
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x0
        LDM  R6, 0x8
t2_i:   IADD R1, R3, 0x1
t2_j:   CMP  R1, R6
        JZ   t2_ni
        LDD  R5, 0x800(R3)
        LDD  R7, 0x800(R1)
        ADD  R4, R5, R7
        LDD  R2, 0x8F0(R0)
        CMP  R4, R2
        JZ   t2_f
        INC  R1
        JMP  t2_j
t2_ni:  INC  R3
        IADD R2, R3, 0x1
        CMP  R2, R6
        JZ   t2_nf
        JMP  t2_i
t2_nf:  LDM  R3, 0xFFFF
        MOV  R1, R3
t2_f:   OUT  R3
        OUT  R1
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
0x0000002D
0xFFFFFFE6
0x00000001
0xFFFFFFFE
0x00000009
0x0000001D
0xFFFFFFEF
0xFFFFFFEF
.ORG 8F0
0xFFFFFFF8
