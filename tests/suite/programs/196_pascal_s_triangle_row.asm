; ==========================================================================
; Program 196: Pascal's Triangle Row
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=E  R2=D  R3=0  R4=E  R5=0  R6=0  R7=1
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 826
; ==========================================================================
; Pascal's Triangle Row
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x1
        STD  R4, 0x900(R0)
        LDM  R4, 0x1
        LDM  R1, 0xE
pa_i:   CMP  R4, R1
        JZ   pa_d
        MOV  R3, R4
pa_j:   IADD R3, R3, 0x0
        JZ   pa_ni
        LDD  R2, 0x900(R3)
        LDD  R7, 0x8FF(R3)
        ADD  R2, R2, R7
        STD  R2, 0x900(R3)
        IADD R3, R3, -0x1
        JMP  pa_j
pa_ni:  INC  R4
        JMP  pa_i
pa_d:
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

