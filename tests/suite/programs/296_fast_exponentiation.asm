; ==========================================================================
; Program 296: Fast Exponentiation
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=40000000  R3=992A3D01  R4=1  R5=2A93FE81  R6=992A3D01  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 2A93FE81
;   instructions executed: 1566
; ==========================================================================
; Fast Exponentiation
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDD  R6, 0x800(R0)
        LDM  R7, 0x20
        LDM  R5, 0x1
fp_l:   IADD R7, R7, 0x0
        INT  0
        JZ   fp_d
        LDM  R2, 0x1
        AND  R2, R7, R2
        JZ   fp_sq
        MOV  R2, R5
        MOV  R1, R6
        CALL mul
        MOV  R5, R3
fp_sq:  MOV  R2, R6
        MOV  R1, R6
        CALL mul
        MOV  R6, R3
        SHR  R7, 0x1
        JMP  fp_l
fp_d:   OUT  R5
        HLT

mul:    LDM  R3, 0x0
mul_l:  LDM  R4, 0x1
        AND  R4, R1, R4
        JZ   mul_s
        ADD  R3, R3, R2
mul_s:  SHL  R2, 0x1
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

; ---- data
.ORG 800
0x00000A03
