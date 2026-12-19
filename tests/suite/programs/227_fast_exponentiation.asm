; ==========================================================================
; Program 227: Fast Exponentiation
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=85BB113D  R2=C30BBB81  R3=0  R4=0  R5=1  R6=C30BBB81  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 85BB113D
;   instructions executed: 4404
; ==========================================================================
; Fast Exponentiation
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R2, 0x800(R0)
        LDM  R4, 0x1B
        LDM  R1, 0x1
        NOP
fp_l:   IADD R4, R4, 0x0
        NOP
        NOP
        JZ   fp_d
        LDM  R7, 0x1
        AND  R7, R4, R7
        NOP
        NOP
        JZ   fp_sq
        MOV  R7, R1
        MOV  R3, R2
        NOP
        NOP
        CALL mul
        MOV  R1, R6
fp_sq:  MOV  R7, R2
        MOV  R3, R2
        CALL mul
        MOV  R2, R6
        SHR  R4, 0x1
        NOP
        NOP
        NOP
        JMP  fp_l
        NOP
        NOP
fp_d:   OUT  R1
        HLT

mul:    LDM  R6, 0x0
mul_l:  LDM  R5, 0x1
        AND  R5, R3, R5
        NOP
        NOP
        JZ   mul_s
        NOP
        NOP
        ADD  R6, R6, R7
mul_s:  SHL  R7, 0x1
        NOP
        SHR  R3, 0x1
        NOP
        NOP
        NOP
        JZ   mul_d
        NOP
        NOP
        NOP
        JMP  mul_l
        NOP
        NOP
        NOP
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

; ---- data
.ORG 800
0x000059E5
