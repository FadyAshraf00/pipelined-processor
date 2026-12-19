; ==========================================================================
; Program 360: Factorial (recursive)
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=78  R3=1  R4=5  R5=78  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 78
;   instructions executed: 301
; ==========================================================================
; Factorial (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x5
        NOP
        CALL fact
        NOP
        NOP
        NOP
        OUT  R5
        NOP
        NOP
        INT  0
        HLT

mul:    LDM  R2, 0x0
mul_l:  LDM  R3, 0x1
        NOP
        NOP
        AND  R3, R1, R3
        NOP
        NOP
        NOP
        JZ   mul_s
        ADD  R2, R2, R4
        NOP
mul_s:  SHL  R4, 0x1
        NOP
        NOP
        SHR  R1, 0x1
        JZ   mul_d
        NOP
        NOP
        JMP  mul_l
mul_d:  RET

fact:   IADD R4, R4, 0x0
        JZ   fact_b
        PUSH R4
        IADD R4, R4, -0x1
        CALL fact
        NOP
        NOP
        POP  R4
        PUSH R4
        MOV  R1, R4
        NOP
        MOV  R4, R5
        NOP
        CALL mul
        NOP
        MOV  R5, R2
        POP  R4
        RET
fact_b: LDM  R5, 0x1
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

