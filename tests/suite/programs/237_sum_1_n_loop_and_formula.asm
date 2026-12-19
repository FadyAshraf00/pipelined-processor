; ==========================================================================
; Program 237: Sum 1..N (loop and formula)
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4FB  R2=0  R3=C80  R4=1  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(2): 4FB 4FB
;   instructions executed: 395
; ==========================================================================
; Sum 1..N (loop and formula)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x32
        LDM  R6, 0x0
        MOV  R1, R3
        NOP
        NOP
tr_l:   IADD R1, R1, 0x0
        JZ   tr_f
        ADD  R6, R6, R1
        IADD R1, R1, -0x1
        JMP  tr_l
tr_f:   OUT  R6
        MOV  R3, R3
        IADD R6, R3, 0x1
        CALL mul
        NOP
        SHR  R1, 0x1
        OUT  R1
        HLT

mul:    LDM  R1, 0x0
mul_l:  LDM  R4, 0x1
        NOP
        NOP
        NOP
        AND  R4, R6, R4
        NOP
        NOP
        NOP
        JZ   mul_s
        NOP
        ADD  R1, R1, R3
        NOP
        NOP
mul_s:  SHL  R3, 0x1
        NOP
        NOP
        SHR  R6, 0x1
        NOP
        NOP
        NOP
        JZ   mul_d
        NOP
        JMP  mul_l
        NOP
mul_d:  RET
        NOP
        NOP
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

