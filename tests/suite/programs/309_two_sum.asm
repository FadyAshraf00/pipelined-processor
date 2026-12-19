; ==========================================================================
; Program 309: Two Sum
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2B  R2=E  R3=2B  R4=16  R5=0  R6=15  R7=8
;   SP=FFF  Flags(C N Z)=000  OUT(2): 0 8
;   instructions executed: 197
; ==========================================================================
; Two Sum
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x0
        LDM  R2, 0xE
t2_i:   IADD R7, R5, 0x1
        INT  1
t2_j:   CMP  R7, R2
        JZ   t2_ni
        LDD  R4, 0x800(R5)
        LDD  R6, 0x800(R7)
        ADD  R1, R4, R6
        INT  0
        LDD  R3, 0x8F0(R0)
        CMP  R1, R3
        JZ   t2_f
        INC  R7
        JMP  t2_j
t2_ni:  INC  R5
        IADD R3, R5, 0x1
        CMP  R3, R2
        JZ   t2_nf
        JMP  t2_i
t2_nf:  LDM  R5, 0xFFFF
        MOV  R7, R5
        INT  1
t2_f:   OUT  R5
        INT  0
        OUT  R7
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
0x00000016
0xFFFFFFF2
0x00000017
0x00000006
0x00000013
0xFFFFFFE8
0x0000001F
0xFFFFFFFA
0x00000015
0x00000025
0xFFFFFFD4
0xFFFFFFDB
0xFFFFFFF2
0xFFFFFFD4
.ORG 8F0
0x0000002B
