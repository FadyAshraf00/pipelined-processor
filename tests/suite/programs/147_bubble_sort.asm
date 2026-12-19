; ==========================================================================
; Program 147: Bubble Sort
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=4E  R4=FFFFFF80  R5=CE  R6=1E8  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(2): FFFFFF80 1E8
;   instructions executed: 113
; ==========================================================================
; Bubble Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x4
bb_o:   LDM  R6, 0x800
        MOV  R1, R7
bb_i:   LDD  R4, 0x0(R6)
        LDD  R3, 0x1(R6)
        SUB  R5, R3, R4
        JN   bb_s
        JMP  bb_c
bb_s:   STD  R3, 0x0(R6)
        STD  R4, 0x1(R6)
bb_c:   INC  R6
        IADD R1, R1, -0x1
        JZ   bb_oe
        JMP  bb_i
bb_oe:  IADD R7, R7, -0x1
        JZ   bb_d
        JMP  bb_o
bb_d:   LDD  R6, 0x800(R0)
        OUT  R6
        LDD  R6, 0x804(R0)
        OUT  R6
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
0xFFFFFF80
0x0000004E
0x000001E8
0x000000F7
0x000001CF
