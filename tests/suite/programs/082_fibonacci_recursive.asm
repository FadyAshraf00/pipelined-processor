; ==========================================================================
; Program 082: Fibonacci (recursive)
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=B  R2=59  R3=37  R4=0  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 59
;   instructions executed: 3012
; ==========================================================================
; Fibonacci (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0xB
        CALL fib
        OUT  R2
        HLT

fib:    LDM  R2, 0x2
        CMP  R1, R2
        JC   fib_b
        PUSH R1
        IADD R1, R1, -0x1
        CALL fib
        POP  R1
        PUSH R2
        PUSH R1
        IADD R1, R1, -0x2
        CALL fib
        POP  R1
        NOP
        POP  R3
        ADD  R2, R2, R3
        RET
        NOP
fib_b:  MOV  R2, R1
        RET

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

