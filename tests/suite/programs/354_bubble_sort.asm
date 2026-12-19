; ==========================================================================
; Program 354: Bubble Sort
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFE75  R2=0  R3=0  R4=A0  R5=14  R6=0  R7=FFFFFE61
;   SP=FFF  Flags(C N Z)=100  OUT(2): FFFFFE61 A0
;   instructions executed: 1102
; ==========================================================================
; Bubble Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x7
        NOP
        INT  1
        NOP
bb_o:   LDM  R4, 0x800
        MOV  R6, R3
        NOP
bb_i:   LDD  R7, 0x0(R4)
        LDD  R1, 0x1(R4)
        NOP
        NOP
        NOP
        SUB  R5, R1, R7
        NOP
        INT  1
        JN   bb_s
        NOP
        JMP  bb_c
        NOP
        NOP
        NOP
bb_s:   STD  R1, 0x0(R4)
        NOP
        NOP
        STD  R7, 0x1(R4)
        NOP
bb_c:   INC  R4
        IADD R6, R6, -0x1
        NOP
        NOP
        NOP
        JZ   bb_oe
        NOP
        NOP
        JMP  bb_i
bb_oe:  IADD R3, R3, -0x1
        NOP
        JZ   bb_d
        INT  0
        NOP
        NOP
        NOP
        JMP  bb_o
bb_d:   LDD  R4, 0x800(R0)
        OUT  R4
        LDD  R4, 0x807(R0)
        NOP
        OUT  R4
        NOP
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
0xFFFFFF73
0x0000006D
0x0000000E
0xFFFFFE61
0xFFFFFE75
0xFFFFFFD6
0x000000A0
0xFFFFFEA1
