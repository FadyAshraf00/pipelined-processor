; ==========================================================================
; Program 123: Count Inversions
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4  R2=4  R3=FFFFFFFC  R4=11  R5=15  R6=4  R7=2
;   SP=FFF  Flags(C N Z)=000  OUT(1): 2
;   instructions executed: 127
; ==========================================================================
; Count Inversions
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
iv_i:   LDM  R6, 0x4
        NOP
        CMP  R1, R6
        JZ   iv_d
        IADD R2, R1, 0x1
        NOP
iv_j:   CMP  R2, R6
        NOP
        JZ   iv_ni
        LDD  R3, 0x800(R1)
        NOP
        LDD  R4, 0x800(R2)
        SUB  R5, R4, R3
        JN   iv_c
        NOP
        JMP  iv_nj
iv_c:   INC  R7
iv_nj:  INC  R2
        JMP  iv_j
iv_ni:  INC  R1
        NOP
        JMP  iv_i
iv_d:   OUT  R7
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
0x00000007
0xFFFFFFFA
0xFFFFFFFC
0x00000011
