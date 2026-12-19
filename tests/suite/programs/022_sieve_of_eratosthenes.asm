; ==========================================================================
; Program 022: Sieve of Eratosthenes
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=50  R2=9E  R3=0  R4=1  R5=0  R6=16  R7=4F
;   SP=FFF  Flags(C N Z)=010  OUT(1): 16
;   instructions executed: 1373
; ==========================================================================
; Sieve of Eratosthenes
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x4F
        LDM  R1, 0x2
        LDM  R6, 0x0
sv_o:   CMP  R7, R1
        JC   sv_d
        LDD  R3, 0x900(R1)
        IADD R3, R3, 0x0
        JZ   sv_pr
        JMP  sv_nx
sv_pr:  INC  R6
        STD  R1, 0x9FF(R6)
        ADD  R2, R1, R1
sv_j:   CMP  R7, R2
        JC   sv_nx
        LDM  R4, 0x1
        STD  R4, 0x900(R2)
        ADD  R2, R2, R1
        JMP  sv_j
sv_nx:  INC  R1
        JMP  sv_o
sv_d:   OUT  R6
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

