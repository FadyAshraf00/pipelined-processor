; ==========================================================================
; Program 306: Sum 1..N (loop and formula)
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=5D3F  R4=0  R5=1  R6=0  R7=DA00
;   SP=FFF  Flags(C N Z)=000  OUT(2): 5D3F 5D3F
;   instructions executed: 1179
; ==========================================================================
; Sum 1..N (loop and formula)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0xDA
        LDM  R1, 0x0
        MOV  R3, R7
tr_l:   IADD R3, R3, 0x0
        JZ   tr_f
        ADD  R1, R1, R3
        IADD R3, R3, -0x1
        JMP  tr_l
tr_f:   OUT  R1
        MOV  R7, R7
        IADD R1, R7, 0x1
        CALL mul
        INT  1
        SHR  R3, 0x1
        OUT  R3
        HLT

mul:    LDM  R3, 0x0
mul_l:  LDM  R5, 0x1
        AND  R5, R1, R5
        JZ   mul_s
        ADD  R3, R3, R7
mul_s:  SHL  R7, 0x1
        SHR  R1, 0x1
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

