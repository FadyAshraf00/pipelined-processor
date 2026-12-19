; ==========================================================================
; Program 108: Tower of Hanoi
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2  R2=1  R3=3  R4=2  R5=23  R6=3  R7=903
;   SP=FFF  Flags(C N Z)=100  OUT(1): 3
;   instructions executed: 132
; ==========================================================================
; Tower of Hanoi
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x2
        NOP
        LDM  R2, 0x1
        LDM  R3, 0x3
        LDM  R4, 0x2
        NOP
        LDM  R7, 0x900
        CALL hanoi
        IADD R6, R7, -0x900
        NOP
        OUT  R6
        HLT

hanoi:  IADD R1, R1, 0x0
        JZ   han_r
        PUSH R1
        PUSH R2
        NOP
        PUSH R3
        PUSH R4
        IADD R1, R1, -0x1
        SWAP R3, R4
        CALL hanoi
        POP  R4
        POP  R3
        POP  R2
        NOP
        POP  R1
        MOV  R5, R2
        SHL  R5, 0x4
        ADD  R5, R5, R3
        STD  R5, 0x0(R7)
        NOP
        INC  R7
        PUSH R1
        NOP
        PUSH R2
        PUSH R3
        PUSH R4
        IADD R1, R1, -0x1
        SWAP R2, R4
        NOP
        CALL hanoi
        POP  R4
        NOP
        POP  R3
        POP  R2
        POP  R1
han_r:  RET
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

