; ==========================================================================
; Program 180: Longest Increasing Subsequence
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2  R2=4  R3=FFFFFFFA  R4=C  R5=4  R6=D  R7=D
;   SP=FFF  Flags(C N Z)=000  OUT(1): 4
;   instructions executed: 957
; ==========================================================================
; Longest Increasing Subsequence
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x0
        LDM  R6, 0x0
li_i:   LDM  R7, 0xD
        CMP  R6, R7
        JZ   li_d
        LDM  R5, 0x1
        LDD  R3, 0x800(R6)
        LDM  R4, 0x0
li_j:   CMP  R4, R6
        JZ   li_je
        LDD  R1, 0x800(R4)
        SUB  R1, R1, R3
        JN   li_c
        JMP  li_nj
li_c:   LDD  R1, 0x900(R4)
        INC  R1
        SUB  R7, R5, R1
        JN   li_up
        JMP  li_nj
li_up:  MOV  R5, R1
li_nj:  INC  R4
        JMP  li_j
li_je:  STD  R5, 0x900(R6)
        SUB  R7, R2, R5
        JN   li_ub
        JMP  li_ni
li_ub:  MOV  R2, R5
li_ni:  INC  R6
        JMP  li_i
li_d:   OUT  R2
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
0xFFFFFFFD
0xFFFFFFE8
0xFFFFFFE7
0xFFFFFFFA
0x00000019
0xFFFFFFF8
0xFFFFFFFB
0x0000000C
0xFFFFFFEA
0x00000000
0xFFFFFFF5
0xFFFFFFE5
0xFFFFFFFA
