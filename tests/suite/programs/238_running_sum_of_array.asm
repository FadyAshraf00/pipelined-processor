; ==========================================================================
; Program 238: Running Sum of Array
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFF85  R2=FFFFFFAF  R3=0  R4=0  R5=0  R6=0  R7=809
;   SP=FFF  Flags(C N Z)=000  OUT(1): FFFFFF85
;   instructions executed: 158
; ==========================================================================
; Running Sum of Array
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
        LDM  R4, 0x9
        LDD  R1, 0x0(R7)
        NOP
        NOP
        NOP
ps_l:   IADD R4, R4, 0x0
        NOP
        NOP
        JZ   ps_d
        NOP
        NOP
        INC  R7
        LDD  R2, 0x0(R7)
        NOP
        NOP
        ADD  R1, R1, R2
        NOP
        NOP
        STD  R1, 0x0(R7)
        IADD R4, R4, -0x1
        JMP  ps_l
        NOP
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
0xFFFFFFF3
0x00000026
0xFFFFFFFD
0x0000004B
0xFFFFFFD4
0xFFFFFFE4
0x00000007
0xFFFFFFCF
0xFFFFFFE7
0xFFFFFFAF
