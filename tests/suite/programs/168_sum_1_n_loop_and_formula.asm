; ==========================================================================
; Program 168: Sum 1..N (loop and formula)
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=3D80  R4=0  R5=0  R6=1DCA  R7=1
;   SP=FFF  Flags(C N Z)=000  OUT(2): 1DCA 1DCA
;   instructions executed: 682
; ==========================================================================
; Sum 1..N (loop and formula)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x7B
        LDM  R2, 0x0
        MOV  R6, R3
tr_l:   IADD R6, R6, 0x0
        JZ   tr_f
        ADD  R2, R2, R6
        IADD R6, R6, -0x1
        JMP  tr_l
tr_f:   OUT  R2
        MOV  R3, R3
        IADD R2, R3, 0x1
        CALL mul
        SHR  R6, 0x1
        OUT  R6
        HLT

mul:    LDM  R6, 0x0
mul_l:  LDM  R7, 0x1
        AND  R7, R2, R7
        JZ   mul_s
        ADD  R6, R6, R3
mul_s:  SHL  R3, 0x1
        SHR  R2, 0x1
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

