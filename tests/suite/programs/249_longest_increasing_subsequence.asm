; ==========================================================================
; Program 249: Longest Increasing Subsequence
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4  R2=8  R3=3  R4=9  R5=1A  R6=4  R7=9
;   SP=FFF  Flags(C N Z)=000  OUT(1): 4
;   instructions executed: 764
; ==========================================================================
; Longest Increasing Subsequence
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x0
        NOP
        NOP
        NOP
        LDM  R7, 0x0
li_i:   LDM  R4, 0x9
        CMP  R7, R4
        JZ   li_d
        LDM  R1, 0x1
        LDD  R5, 0x800(R7)
        LDM  R2, 0x0
li_j:   CMP  R2, R7
        JZ   li_je
        NOP
        LDD  R3, 0x800(R2)
        SUB  R3, R3, R5
        NOP
        NOP
        NOP
        JN   li_c
        NOP
        NOP
        NOP
        JMP  li_nj
li_c:   LDD  R3, 0x900(R2)
        NOP
        NOP
        INC  R3
        SUB  R4, R1, R3
        JN   li_up
        JMP  li_nj
li_up:  MOV  R1, R3
        NOP
li_nj:  INC  R2
        JMP  li_j
        NOP
        NOP
li_je:  STD  R1, 0x900(R7)
        NOP
        NOP
        NOP
        SUB  R4, R6, R1
        JN   li_ub
        JMP  li_ni
        NOP
        NOP
li_ub:  MOV  R6, R1
li_ni:  INC  R7
        JMP  li_i
li_d:   OUT  R6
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
0x00000013
0xFFFFFFEE
0x00000010
0x0000000B
0x00000003
0xFFFFFFFF
0x0000000C
0xFFFFFFF6
0x0000001A
