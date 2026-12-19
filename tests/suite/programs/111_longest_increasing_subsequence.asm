; ==========================================================================
; Program 111: Longest Increasing Subsequence
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=A  R2=9  R3=3  R4=FFFFFFF6  R5=3  R6=A  R7=3
;   SP=FFF  Flags(C N Z)=000  OUT(1): 3
;   instructions executed: 650
; ==========================================================================
; Longest Increasing Subsequence
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x0
        NOP
        LDM  R1, 0x0
        NOP
li_i:   LDM  R6, 0xA
        NOP
        CMP  R1, R6
        JZ   li_d
        LDM  R3, 0x1
        LDD  R4, 0x800(R1)
        NOP
        LDM  R2, 0x0
        NOP
li_j:   CMP  R2, R1
        JZ   li_je
        LDD  R5, 0x800(R2)
        SUB  R5, R5, R4
        JN   li_c
        JMP  li_nj
li_c:   LDD  R5, 0x900(R2)
        INC  R5
        SUB  R6, R3, R5
        NOP
        JN   li_up
        JMP  li_nj
li_up:  MOV  R3, R5
li_nj:  INC  R2
        NOP
        JMP  li_j
        NOP
li_je:  STD  R3, 0x900(R1)
        NOP
        SUB  R6, R7, R3
        JN   li_ub
        JMP  li_ni
li_ub:  MOV  R7, R3
li_ni:  INC  R1
        JMP  li_i
li_d:   OUT  R7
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
0x00000019
0x00000011
0x0000000E
0xFFFFFFF9
0xFFFFFFED
0xFFFFFFEC
0xFFFFFFE2
0x0000000D
0xFFFFFFEE
0xFFFFFFF6
