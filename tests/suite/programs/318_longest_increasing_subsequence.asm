; ==========================================================================
; Program 318: Longest Increasing Subsequence
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5  R2=8  R3=FFFFFFFE  R4=9  R5=5  R6=9  R7=5
;   SP=FFF  Flags(C N Z)=000  OUT(1): 5
;   instructions executed: 1137
; ==========================================================================
; Longest Increasing Subsequence
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x0
        LDM  R4, 0x0
        INT  0
li_i:   LDM  R6, 0x9
        CMP  R4, R6
        JZ   li_d
        LDM  R7, 0x1
        LDD  R3, 0x800(R4)
        LDM  R2, 0x0
li_j:   CMP  R2, R4
        INT  0
        JZ   li_je
        LDD  R1, 0x800(R2)
        SUB  R1, R1, R3
        JN   li_c
        JMP  li_nj
li_c:   LDD  R1, 0x900(R2)
        INC  R1
        SUB  R6, R7, R1
        JN   li_up
        JMP  li_nj
li_up:  MOV  R7, R1
li_nj:  INC  R2
        JMP  li_j
li_je:  STD  R7, 0x900(R4)
        SUB  R6, R5, R7
        INT  1
        JN   li_ub
        JMP  li_ni
li_ub:  MOV  R5, R7
li_ni:  INC  R4
        JMP  li_i
li_d:   OUT  R5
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
0xFFFFFFFB
0xFFFFFFE3
0xFFFFFFEE
0xFFFFFFF9
0xFFFFFFE3
0xFFFFFFF1
0xFFFFFFE8
0xFFFFFFF8
0xFFFFFFFE
