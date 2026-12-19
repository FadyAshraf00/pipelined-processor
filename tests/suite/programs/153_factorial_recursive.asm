; ==========================================================================
; Program 153: Factorial (recursive)
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=0  R5=0  R6=0  R7=1
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1
;   instructions executed: 8
; ==========================================================================
; Factorial (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x0
        CALL fact
        OUT  R7
        HLT

mul:    LDM  R6, 0x0
mul_l:  LDM  R1, 0x1
        AND  R1, R4, R1
        JZ   mul_s
        ADD  R6, R6, R5
mul_s:  SHL  R5, 0x1
        SHR  R4, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET

fact:   IADD R5, R5, 0x0
        JZ   fact_b
        PUSH R5
        IADD R5, R5, -0x1
        CALL fact
        POP  R5
        PUSH R5
        MOV  R4, R5
        MOV  R5, R7
        CALL mul
        MOV  R7, R6
        POP  R5
        RET
fact_b: LDM  R7, 0x1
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

