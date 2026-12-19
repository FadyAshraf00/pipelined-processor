; ==========================================================================
; Program 330: Count Inversions
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=A  R2=1  R3=7  R4=7  R5=FFFFFFF6  R6=7  R7=B
;   SP=FFF  Flags(C N Z)=000  OUT(1): A
;   instructions executed: 795
; ==========================================================================
; Count Inversions
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x0
        LDM  R4, 0x0
iv_i:   LDM  R3, 0x7
        CMP  R4, R3
        JZ   iv_d
        IADD R6, R4, 0x1
iv_j:   CMP  R6, R3
        INT  1
        JZ   iv_ni
        LDD  R5, 0x800(R4)
        LDD  R2, 0x800(R6)
        SUB  R7, R2, R5
        JN   iv_c
        JMP  iv_nj
iv_c:   INC  R1
        INT  1
iv_nj:  INC  R6
        JMP  iv_j
iv_ni:  INC  R4
        JMP  iv_i
iv_d:   OUT  R1
        INT  0
        HLT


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
0xFFFFFFF2
0x00000011
0xFFFFFFFC
0x00000001
0xFFFFFFF1
0xFFFFFFF6
0x00000001
