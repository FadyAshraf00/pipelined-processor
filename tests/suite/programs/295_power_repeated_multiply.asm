; ==========================================================================
; Program 295: Power (repeated multiply)
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=1  R3=0  R4=0  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1
;   instructions executed: 6
; ==========================================================================
; Power (repeated multiply)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x0
        LDM  R2, 0x1
pw_l:   IADD R7, R7, 0x0
        JZ   pw_d
        MOV  R4, R2
        INT  0
        LDM  R5, 0x6
        CALL mul
        MOV  R2, R6
        IADD R7, R7, -0x1
        JMP  pw_l
pw_d:   OUT  R2
        HLT

mul:    LDM  R6, 0x0
mul_l:  LDM  R1, 0x1
        AND  R1, R5, R1
        JZ   mul_s
        ADD  R6, R6, R4
mul_s:  SHL  R4, 0x1
        SHR  R5, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET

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

