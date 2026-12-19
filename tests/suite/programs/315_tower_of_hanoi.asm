; ==========================================================================
; Program 315: Tower of Hanoi
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1F  R2=3  R3=2  R4=13  R5=1  R6=91F  R7=5
;   SP=FFF  Flags(C N Z)=100  OUT(1): 1F
;   instructions executed: 1049
; ==========================================================================
; Tower of Hanoi
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x5
        LDM  R5, 0x1
        INT  1
        LDM  R2, 0x3
        LDM  R3, 0x2
        LDM  R6, 0x900
        CALL hanoi
        IADD R1, R6, -0x900
        OUT  R1
        HLT

hanoi:  IADD R7, R7, 0x0
        JZ   han_r
        PUSH R7
        PUSH R5
        PUSH R2
        PUSH R3
        IADD R7, R7, -0x1
        SWAP R2, R3
        CALL hanoi
        POP  R3
        POP  R2
        POP  R5
        POP  R7
        MOV  R4, R5
        SHL  R4, 0x4
        ADD  R4, R4, R2
        STD  R4, 0x0(R6)
        INC  R6
        PUSH R7
        PUSH R5
        PUSH R2
        PUSH R3
        IADD R7, R7, -0x1
        SWAP R5, R3
        CALL hanoi
        POP  R3
        POP  R2
        POP  R5
        POP  R7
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

