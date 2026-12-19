; ==========================================================================
; Program 283: Binary Search
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=10  R2=14A  R3=171  R4=800  R5=810  R6=FFFFFFFF  R7=11
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFFFF
;   instructions executed: 170
; ==========================================================================
; Binary Search
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x0
        LDM  R1, 0x16
        INT  1
        LDM  R3, 0x171
        INT  0
        LDM  R4, 0x800
bs_l:   SUB  R6, R1, R7
        JN   bs_nf
        ADD  R6, R7, R1
        SHR  R6, 0x1
        ADD  R5, R6, R4
        INT  1
        LDD  R2, 0x0(R5)
        CMP  R2, R3
        JZ   bs_f
        JN   bs_lt
        IADD R1, R6, -0x1
        JMP  bs_l
bs_lt:  IADD R7, R6, 0x1
        JMP  bs_l
bs_nf:  LDM  R6, 0xFFFF
bs_f:   OUT  R6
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
0x00000013
0x0000003C
0x0000003D
0x00000052
0x00000055
0x000000B7
0x000000BB
0x000000DB
0x000000ED
0x000000F7
0x000000FC
0x000000FD
0x00000111
0x00000113
0x0000012E
0x0000013D
0x0000014A
0x00000191
0x0000019C
0x000001A0
0x000001AD
0x000001D2
0x000001DB
