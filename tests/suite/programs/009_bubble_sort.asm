; ==========================================================================
; Program 009: Bubble Sort
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=B7  R2=0  R3=FFFFFE58  R4=FFFFFFCF  R5=177  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(2): FFFFFE58 B7
;   instructions executed: 42
; ==========================================================================
; Bubble Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x2
bb_o:   LDM  R1, 0x800
        MOV  R2, R6
bb_i:   LDD  R3, 0x0(R1)
        LDD  R4, 0x1(R1)
        SUB  R5, R4, R3
        JN   bb_s
        JMP  bb_c
bb_s:   STD  R4, 0x0(R1)
        STD  R3, 0x1(R1)
bb_c:   INC  R1
        IADD R2, R2, -0x1
        JZ   bb_oe
        JMP  bb_i
bb_oe:  IADD R6, R6, -0x1
        JZ   bb_d
        JMP  bb_o
bb_d:   LDD  R1, 0x800(R0)
        OUT  R1
        LDD  R1, 0x802(R0)
        OUT  R1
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
0x000000B7
0xFFFFFE58
0xFFFFFFCF
