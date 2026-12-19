; ==========================================================================
; Program 212: Count Negative Numbers
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3  R2=0  R3=0  R4=0  R5=27  R6=0  R7=806
;   SP=FFF  Flags(C N Z)=100  OUT(1): 3
;   instructions executed: 82
; ==========================================================================
; Count Negative Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x800
        NOP
        NOP
        NOP
        LDM  R3, 0x6
        NOP
        NOP
        LDM  R1, 0x0
        NOP
cn_l:   LDD  R5, 0x0(R7)
        NOP
        NOP
        NOP
        CMP  R5, R0
        NOP
        JN   cn_y
        JMP  cn_n
        NOP
cn_y:   INC  R1
cn_n:   INC  R7
        IADD R3, R3, -0x1
        JZ   cn_d
        JMP  cn_l
cn_d:   OUT  R1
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
0xFFFFFFF8
0x00000026
0xFFFFFFD0
0x00000014
0xFFFFFFEB
0x00000027
