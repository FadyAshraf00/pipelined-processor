; ==========================================================================
; Program 033: Two Sum
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=5  R3=FFFFFFF2  R4=FFFFFFE2  R5=FFFFFFD4  R6=FFFFFFD4  R7=6
;   SP=FFF  Flags(C N Z)=000  OUT(2): 0 5
;   instructions executed: 54
; ==========================================================================
; Two Sum
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x0
        LDM  R7, 0x6
t2_i:   IADD R2, R1, 0x1
t2_j:   CMP  R2, R7
        JZ   t2_ni
        LDD  R3, 0x800(R1)
        LDD  R4, 0x800(R2)
        ADD  R5, R3, R4
        LDD  R6, 0x8F0(R0)
        CMP  R5, R6
        JZ   t2_f
        INC  R2
        JMP  t2_j
t2_ni:  INC  R1
        IADD R6, R1, 0x1
        CMP  R6, R7
        JZ   t2_nf
        JMP  t2_i
t2_nf:  LDM  R1, 0xFFFF
        MOV  R2, R1
t2_f:   OUT  R1
        OUT  R2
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
0xFFFFFFF2
0x00000030
0xFFFFFFF2
0x00000029
0xFFFFFFE0
0xFFFFFFE2
.ORG 8F0
0xFFFFFFD4
