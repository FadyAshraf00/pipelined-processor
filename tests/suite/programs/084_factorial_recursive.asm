; ==========================================================================
; Program 084: Factorial (recursive)
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2  R2=0  R3=2  R4=1  R5=0  R6=2  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 2
;   instructions executed: 82
; ==========================================================================
; Factorial (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x2
        CALL fact
        NOP
        OUT  R6
        HLT

mul:    LDM  R3, 0x0
        NOP
mul_l:  LDM  R4, 0x1
        NOP
        AND  R4, R2, R4
        JZ   mul_s
        NOP
        ADD  R3, R3, R1
mul_s:  SHL  R1, 0x1
        SHR  R2, 0x1
        NOP
        JZ   mul_d
        JMP  mul_l
mul_d:  RET
        NOP

fact:   IADD R1, R1, 0x0
        JZ   fact_b
        PUSH R1
        IADD R1, R1, -0x1
        CALL fact
        NOP
        POP  R1
        NOP
        PUSH R1
        MOV  R2, R1
        NOP
        MOV  R1, R6
        CALL mul
        NOP
        MOV  R6, R3
        NOP
        POP  R1
        NOP
        RET
fact_b: LDM  R6, 0x1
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

