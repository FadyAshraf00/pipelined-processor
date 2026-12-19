; ==========================================================================
; Program 143: Count Negative Numbers
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=B  R5=0  R6=814  R7=FFFFFFEE
;   SP=FFF  Flags(C N Z)=100  OUT(1): B
;   instructions executed: 164
; ==========================================================================
; Count Negative Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R5, 0x14
        LDM  R4, 0x0
cn_l:   LDD  R7, 0x0(R6)
        CMP  R7, R0
        JN   cn_y
        JMP  cn_n
cn_y:   INC  R4
cn_n:   INC  R6
        IADD R5, R5, -0x1
        JZ   cn_d
        JMP  cn_l
cn_d:   OUT  R4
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
0x0000002B
0x00000012
0xFFFFFFD4
0xFFFFFFD4
0xFFFFFFF1
0x00000008
0xFFFFFFEC
0x00000006
0x00000011
0xFFFFFFDD
0xFFFFFFEE
0xFFFFFFDA
0xFFFFFFEE
0x00000031
0x00000013
0xFFFFFFD7
0xFFFFFFED
0x0000001F
0x00000001
0xFFFFFFEE
