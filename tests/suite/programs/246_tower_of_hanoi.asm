; ==========================================================================
; Program 246: Tower of Hanoi
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=13  R3=2  R4=3  R5=907  R6=3  R7=7
;   SP=FFF  Flags(C N Z)=100  OUT(1): 7
;   instructions executed: 395
; ==========================================================================
; Tower of Hanoi
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x3
        LDM  R1, 0x1
        NOP
        LDM  R4, 0x3
        LDM  R3, 0x2
        NOP
        LDM  R5, 0x900
        NOP
        NOP
        NOP
        CALL hanoi
        NOP
        IADD R7, R5, -0x900
        NOP
        NOP
        NOP
        OUT  R7
        NOP
        NOP
        NOP
        HLT

hanoi:  IADD R6, R6, 0x0
        JZ   han_r
        PUSH R6
        NOP
        NOP
        NOP
        PUSH R1
        PUSH R4
        PUSH R3
        NOP
        IADD R6, R6, -0x1
        NOP
        SWAP R4, R3
        NOP
        NOP
        NOP
        CALL hanoi
        POP  R3
        POP  R4
        POP  R1
        POP  R6
        NOP
        NOP
        MOV  R2, R1
        NOP
        SHL  R2, 0x4
        ADD  R2, R2, R4
        STD  R2, 0x0(R5)
        INC  R5
        NOP
        NOP
        NOP
        PUSH R6
        PUSH R1
        PUSH R4
        NOP
        NOP
        NOP
        PUSH R3
        IADD R6, R6, -0x1
        SWAP R1, R3
        NOP
        NOP
        CALL hanoi
        POP  R3
        POP  R4
        NOP
        POP  R1
        POP  R6
han_r:  RET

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

