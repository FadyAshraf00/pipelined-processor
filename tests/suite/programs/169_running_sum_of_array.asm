; ==========================================================================
; Program 169: Running Sum of Array
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=7B  R2=0  R3=815  R4=FFFFFFEA  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 7B
;   instructions executed: 175
; ==========================================================================
; Running Sum of Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x800
        LDM  R6, 0x15
        LDD  R1, 0x0(R3)
ps_l:   IADD R6, R6, 0x0
        JZ   ps_d
        INC  R3
        LDD  R4, 0x0(R3)
        ADD  R1, R1, R4
        STD  R1, 0x0(R3)
        IADD R6, R6, -0x1
        JMP  ps_l
ps_d:   OUT  R1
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
0xFFFFFFC8
0xFFFFFFE8
0xFFFFFFE9
0xFFFFFFB0
0xFFFFFFBA
0x00000014
0x00000014
0xFFFFFFAF
0x00000004
0x0000003E
0xFFFFFFA8
0x0000001B
0xFFFFFFE7
0x0000005D
0x0000003C
0xFFFFFFF6
0x00000045
0x00000046
0x0000005B
0x00000061
0xFFFFFFF5
0xFFFFFFEA
