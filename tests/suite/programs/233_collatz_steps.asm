; ==========================================================================
; Program 233: Collatz Steps
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=0  R3=1  R4=0  R5=76  R6=0  R7=A
;   SP=FFF  Flags(C N Z)=000  OUT(1): 76
;   instructions executed: 1669
; ==========================================================================
; Collatz Steps
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x245
        LDM  R5, 0x0
        LDM  R3, 0x1
        NOP
        NOP
cz_l:   CMP  R1, R3
        JZ   cz_d
        NOP
        NOP
        NOP
        AND  R6, R1, R3
        NOP
        JZ   cz_ev
        ADD  R7, R1, R1
        ADD  R1, R7, R1
        NOP
        INC  R1
        NOP
        JMP  cz_s
        NOP
        NOP
cz_ev:  SHR  R1, 0x1
        NOP
        NOP
cz_s:   INC  R5
        JMP  cz_l
        NOP
cz_d:   OUT  R5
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

