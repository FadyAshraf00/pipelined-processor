; ==========================================================================
; Program 291: Factorial (recursive)
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=1  R3=1C8CFC00  R4=0  R5=0  R6=1C8CFC00  R7=C
;   SP=FFF  Flags(C N Z)=100  OUT(1): 1C8CFC00
;   instructions executed: 482
; ==========================================================================
; Factorial (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0xC
        INT  1
        CALL fact
        INT  0
        OUT  R3
        HLT

mul:    LDM  R6, 0x0
mul_l:  LDM  R2, 0x1
        AND  R2, R4, R2
        JZ   mul_s
        ADD  R6, R6, R7
mul_s:  SHL  R7, 0x1
        SHR  R4, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET

fact:   IADD R7, R7, 0x0
        JZ   fact_b
        PUSH R7
        IADD R7, R7, -0x1
        CALL fact
        POP  R7
        PUSH R7
        MOV  R4, R7
        MOV  R7, R3
        CALL mul
        MOV  R3, R6
        POP  R7
        RET
fact_b: LDM  R3, 0x1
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

