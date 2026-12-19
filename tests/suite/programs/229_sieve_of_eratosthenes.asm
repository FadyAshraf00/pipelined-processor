; ==========================================================================
; Program 229: Sieve of Eratosthenes
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=92  R2=1  R3=1  R4=0  R5=15  R6=4E  R7=4D
;   SP=FFF  Flags(C N Z)=010  OUT(1): 15
;   instructions executed: 1968
; ==========================================================================
; Sieve of Eratosthenes
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x4D
        NOP
        LDM  R6, 0x2
        NOP
        NOP
        LDM  R5, 0x0
        NOP
sv_o:   CMP  R7, R6
        JC   sv_d
        LDD  R3, 0x900(R6)
        IADD R3, R3, 0x0
        NOP
        NOP
        JZ   sv_pr
        NOP
        NOP
        JMP  sv_nx
sv_pr:  INC  R5
        STD  R6, 0x9FF(R5)
        ADD  R1, R6, R6
sv_j:   CMP  R7, R1
        JC   sv_nx
        LDM  R2, 0x1
        STD  R2, 0x900(R1)
        NOP
        NOP
        ADD  R1, R1, R6
        JMP  sv_j
        NOP
        NOP
sv_nx:  INC  R6
        NOP
        NOP
        JMP  sv_o
        NOP
sv_d:   OUT  R5
        NOP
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

