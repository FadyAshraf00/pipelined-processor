; ==========================================================================
; Program 261: Count Inversions
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFF0  R2=C  R3=C  R4=C  R5=10  R6=2A  R7=FFFFFFE0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 2A
;   instructions executed: 975
; ==========================================================================
; Count Inversions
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
        LDM  R3, 0x0
        NOP
        NOP
iv_i:   LDM  R2, 0xC
        NOP
        NOP
        CMP  R3, R2
        NOP
        JZ   iv_d
        IADD R4, R3, 0x1
        NOP
        NOP
        NOP
iv_j:   CMP  R4, R2
        JZ   iv_ni
        LDD  R5, 0x800(R3)
        LDD  R1, 0x800(R4)
        NOP
        SUB  R7, R1, R5
        JN   iv_c
        JMP  iv_nj
        NOP
        NOP
iv_c:   INC  R6
iv_nj:  INC  R4
        NOP
        NOP
        JMP  iv_j
iv_ni:  INC  R3
        JMP  iv_i
        NOP
iv_d:   OUT  R6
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
0x00000011
0x00000003
0xFFFFFFED
0x00000008
0x00000011
0x00000006
0xFFFFFFF3
0xFFFFFFF5
0xFFFFFFF5
0xFFFFFFF2
0x00000010
0xFFFFFFF0
