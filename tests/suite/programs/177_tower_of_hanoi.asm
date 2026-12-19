; ==========================================================================
; Program 177: Tower of Hanoi
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3  R2=6  R3=2  R4=3F  R5=1  R6=23  R7=93F
;   SP=FFF  Flags(C N Z)=100  OUT(1): 3F
;   instructions executed: 2091
; ==========================================================================
; Tower of Hanoi
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x6
        LDM  R5, 0x1
        LDM  R1, 0x3
        LDM  R3, 0x2
        LDM  R7, 0x900
        CALL hanoi
        IADD R4, R7, -0x900
        OUT  R4
        HLT

hanoi:  IADD R2, R2, 0x0
        JZ   han_r
        PUSH R2
        PUSH R5
        PUSH R1
        PUSH R3
        IADD R2, R2, -0x1
        SWAP R1, R3
        CALL hanoi
        POP  R3
        POP  R1
        POP  R5
        POP  R2
        MOV  R6, R5
        SHL  R6, 0x4
        ADD  R6, R6, R1
        STD  R6, 0x0(R7)
        INC  R7
        PUSH R2
        PUSH R5
        PUSH R1
        PUSH R3
        IADD R2, R2, -0x1
        SWAP R5, R3
        CALL hanoi
        POP  R3
        POP  R1
        POP  R5
        POP  R2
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

