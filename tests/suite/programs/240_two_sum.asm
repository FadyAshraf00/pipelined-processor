; ==========================================================================
; Program 240: Two Sum
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=B  R2=FFFFFFF1  R3=D  R4=6  R5=FFFFFFD1  R6=FFFFFFE0  R7=FFFFFFD1
;   SP=FFF  Flags(C N Z)=000  OUT(2): 6 B
;   instructions executed: 849
; ==========================================================================
; Two Sum
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x0
        NOP
        NOP
        LDM  R3, 0xD
        NOP
        NOP
t2_i:   IADD R1, R4, 0x1
        NOP
        NOP
        NOP
t2_j:   CMP  R1, R3
        JZ   t2_ni
        NOP
        NOP
        LDD  R2, 0x800(R4)
        LDD  R6, 0x800(R1)
        ADD  R5, R2, R6
        LDD  R7, 0x8F0(R0)
        CMP  R5, R7
        JZ   t2_f
        INC  R1
        JMP  t2_j
        NOP
        NOP
t2_ni:  INC  R4
        NOP
        IADD R7, R4, 0x1
        NOP
        NOP
        CMP  R7, R3
        NOP
        JZ   t2_nf
        JMP  t2_i
        NOP
        NOP
t2_nf:  LDM  R4, 0xFFFF
        NOP
        MOV  R1, R4
        NOP
        NOP
        NOP
t2_f:   OUT  R4
        NOP
        NOP
        NOP
        OUT  R1
        NOP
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
0xFFFFFFDB
0xFFFFFFE2
0xFFFFFFD7
0x00000016
0x00000027
0x00000013
0xFFFFFFF1
0xFFFFFFD5
0xFFFFFFD7
0x0000002F
0x00000017
0xFFFFFFE0
0xFFFFFFFF
.ORG 8F0
0xFFFFFFD1
