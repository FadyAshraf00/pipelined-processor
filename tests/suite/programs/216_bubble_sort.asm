; ==========================================================================
; Program 216: Bubble Sort
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=31  R3=0  R4=FFFFFE28  R5=0  R6=FFFFFE59  R7=1E1
;   SP=FFF  Flags(C N Z)=100  OUT(2): FFFFFE28 1E1
;   instructions executed: 1029
; ==========================================================================
; Bubble Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0xA
        NOP
        NOP
bb_o:   LDM  R7, 0x800
        NOP
        NOP
        MOV  R3, R5
        NOP
        NOP
        NOP
bb_i:   LDD  R4, 0x0(R7)
        LDD  R6, 0x1(R7)
        SUB  R2, R6, R4
        NOP
        NOP
        JN   bb_s
        JMP  bb_c
        NOP
        NOP
bb_s:   STD  R6, 0x0(R7)
        NOP
        STD  R4, 0x1(R7)
bb_c:   INC  R7
        IADD R3, R3, -0x1
        NOP
        NOP
        NOP
        JZ   bb_oe
        NOP
        NOP
        JMP  bb_i
bb_oe:  IADD R5, R5, -0x1
        JZ   bb_d
        NOP
        NOP
        JMP  bb_o
        NOP
        NOP
        NOP
bb_d:   LDD  R7, 0x800(R0)
        NOP
        OUT  R7
        LDD  R7, 0x80A(R0)
        NOP
        NOP
        OUT  R7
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
0x000000C0
0xFFFFFEED
0xFFFFFE59
0x000000A6
0xFFFFFF4E
0x00000006
0x000001E1
0xFFFFFE28
0x00000117
0xFFFFFF23
0x000000A7
