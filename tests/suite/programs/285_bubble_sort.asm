; ==========================================================================
; Program 285: Bubble Sort
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=FFFFFEDE  R3=0  R4=0  R5=1AE  R6=FFFFFF04  R7=FFFFFFDA
;   SP=FFF  Flags(C N Z)=100  OUT(2): FFFFFEDE 1AE
;   instructions executed: 240
; ==========================================================================
; Bubble Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x5
bb_o:   LDM  R5, 0x800
        MOV  R3, R4
bb_i:   LDD  R6, 0x0(R5)
        LDD  R2, 0x1(R5)
        SUB  R7, R2, R6
        JN   bb_s
        INT  1
        JMP  bb_c
bb_s:   STD  R2, 0x0(R5)
        STD  R6, 0x1(R5)
bb_c:   INC  R5
        IADD R3, R3, -0x1
        JZ   bb_oe
        JMP  bb_i
bb_oe:  IADD R4, R4, -0x1
        JZ   bb_d
        JMP  bb_o
bb_d:   LDD  R5, 0x800(R0)
        OUT  R5
        LDD  R5, 0x805(R0)
        OUT  R5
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
0xFFFFFF04
0x000001AE
0x0000011E
0xFFFFFF23
0xFFFFFFF8
0xFFFFFEDE
