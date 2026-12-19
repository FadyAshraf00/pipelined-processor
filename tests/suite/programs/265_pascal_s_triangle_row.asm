; ==========================================================================
; Program 265: Pascal's Triangle Row
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=1  R4=0  R5=1  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 12
; ==========================================================================
; Pascal's Triangle Row
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x1
        NOP
        NOP
        NOP
        STD  R5, 0x900(R0)
        LDM  R5, 0x1
        NOP
        LDM  R3, 0x1
        NOP
pa_i:   CMP  R5, R3
        JZ   pa_d
        MOV  R2, R5
pa_j:   IADD R2, R2, 0x0
        NOP
        JZ   pa_ni
        LDD  R4, 0x900(R2)
        NOP
        NOP
        LDD  R6, 0x8FF(R2)
        NOP
        NOP
        NOP
        ADD  R4, R4, R6
        NOP
        NOP
        STD  R4, 0x900(R2)
        IADD R2, R2, -0x1
        JMP  pa_j
pa_ni:  INC  R5
        NOP
        NOP
        NOP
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

