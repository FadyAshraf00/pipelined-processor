; ==========================================================================
; Program 298: Sieve of Eratosthenes
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3E  R2=B  R3=1  R4=0  R5=21  R6=22  R7=1
;   SP=FFF  Flags(C N Z)=010  OUT(1): B
;   instructions executed: 842
; ==========================================================================
; Sieve of Eratosthenes
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x21
        LDM  R6, 0x2
        INT  1
        LDM  R2, 0x0
        INT  0
sv_o:   CMP  R5, R6
        JC   sv_d
        LDD  R3, 0x900(R6)
        IADD R3, R3, 0x0
        JZ   sv_pr
        INT  1
        JMP  sv_nx
sv_pr:  INC  R2
        STD  R6, 0x9FF(R2)
        ADD  R1, R6, R6
sv_j:   CMP  R5, R1
        JC   sv_nx
        LDM  R7, 0x1
        STD  R7, 0x900(R1)
        ADD  R1, R1, R6
        JMP  sv_j
sv_nx:  INC  R6
        JMP  sv_o
sv_d:   OUT  R2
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

