; ==========================================================================
; Program 220: Fibonacci (recursive)
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=1  R4=0  R5=1  R6=2  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1
;   instructions executed: 64
; ==========================================================================
; Fibonacci (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x2
        NOP
        CALL fib
        NOP
        OUT  R5
        NOP
        HLT

fib:    LDM  R5, 0x2
        NOP
        NOP
        NOP
        CMP  R6, R5
        NOP
        JC   fib_b
        NOP
        PUSH R6
        IADD R6, R6, -0x1
        NOP
        NOP
        CALL fib
        POP  R6
        NOP
        PUSH R5
        NOP
        NOP
        NOP
        PUSH R6
        IADD R6, R6, -0x2
        CALL fib
        NOP
        POP  R6
        NOP
        NOP
        NOP
        POP  R3
        NOP
        NOP
        NOP
        ADD  R5, R5, R3
        NOP
        NOP
        RET
fib_b:  MOV  R5, R6
        NOP
        NOP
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

