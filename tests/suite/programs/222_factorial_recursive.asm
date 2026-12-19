; ==========================================================================
; Program 222: Factorial (recursive)
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=2611500  R3=B  R4=0  R5=1  R6=2611500  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 2611500
;   instructions executed: 643
; ==========================================================================
; Factorial (recursive)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0xB
        CALL fact
        NOP
        OUT  R6
        NOP
        HLT

mul:    LDM  R2, 0x0
mul_l:  LDM  R5, 0x1
        AND  R5, R7, R5
        JZ   mul_s
        ADD  R2, R2, R3
        NOP
        NOP
mul_s:  SHL  R3, 0x1
        SHR  R7, 0x1
        NOP
        JZ   mul_d
        JMP  mul_l
        NOP
        NOP
mul_d:  RET

fact:   IADD R3, R3, 0x0
        NOP
        JZ   fact_b
        NOP
        NOP
        PUSH R3
        IADD R3, R3, -0x1
        CALL fact
        NOP
        NOP
        NOP
        POP  R3
        NOP
        NOP
        NOP
        PUSH R3
        NOP
        NOP
        NOP
        MOV  R7, R3
        MOV  R3, R6
        NOP
        NOP
        CALL mul
        MOV  R6, R2
        POP  R3
        RET
fact_b: LDM  R6, 0x1
        RET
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

