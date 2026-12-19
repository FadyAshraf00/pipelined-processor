; ==========================================================================
; Program 358: Fibonacci (recursive)
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=2  R4=0  R5=0  R6=1  R7=3
;   SP=FFF  Flags(C N Z)=000  OUT(1): 2
;   instructions executed: 122
; ==========================================================================
; Fibonacci (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x3
        INT  1
        NOP
        NOP
        CALL fib
        INT  1
        OUT  R3
        NOP
        INT  0
        NOP
        HLT

fib:    LDM  R3, 0x2
        CMP  R7, R3
        JC   fib_b
        PUSH R7
        NOP
        NOP
        IADD R7, R7, -0x1
        NOP
        NOP
        NOP
        CALL fib
        POP  R7
        NOP
        NOP
        PUSH R3
        PUSH R7
        IADD R7, R7, -0x2
        CALL fib
        POP  R7
        POP  R6
        NOP
        NOP
        NOP
        ADD  R3, R3, R6
        NOP
        NOP
        RET
fib_b:  MOV  R3, R7
        NOP
        NOP
        RET
        NOP
        NOP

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

