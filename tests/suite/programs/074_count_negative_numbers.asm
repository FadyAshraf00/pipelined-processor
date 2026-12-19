; ==========================================================================
; Program 074: Count Negative Numbers
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=811  R2=0  R3=D  R4=FFFFFFF6  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): D
;   instructions executed: 179
; ==========================================================================
; Count Negative Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x11
        LDM  R3, 0x0
        NOP
cn_l:   LDD  R4, 0x0(R1)
        CMP  R4, R0
        NOP
        JN   cn_y
        NOP
        JMP  cn_n
cn_y:   INC  R3
cn_n:   INC  R1
        IADD R2, R2, -0x1
        NOP
        JZ   cn_d
        JMP  cn_l
cn_d:   OUT  R3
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
0xFFFFFFEF
0x0000000A
0xFFFFFFD5
0xFFFFFFF8
0xFFFFFFFE
0xFFFFFFE9
0xFFFFFFE2
0xFFFFFFFE
0xFFFFFFD1
0xFFFFFFEC
0x00000010
0xFFFFFFD9
0xFFFFFFEA
0x0000000D
0xFFFFFFD6
0x0000001E
0xFFFFFFF6
