; ==========================================================================
; Program 167: Integer Square Root
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=271  R3=33  R4=285  R5=0  R6=19  R7=2A4
;   SP=FFF  Flags(C N Z)=010  OUT(1): 19
;   instructions executed: 184
; ==========================================================================
; Integer Square Root
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R4, 0x800(R0)
        LDM  R2, 0x0
        LDM  R3, 0x1
        LDM  R6, 0x0
sq_l:   ADD  R7, R2, R3
        CMP  R4, R7
        JC   sq_d
        MOV  R2, R7
        IADD R3, R3, 0x2
        INC  R6
        JMP  sq_l
sq_d:   OUT  R6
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
0x00000285
