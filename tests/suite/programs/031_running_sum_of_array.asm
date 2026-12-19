; ==========================================================================
; Program 031: Running Sum of Array
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80C  R2=0  R3=9A  R4=FFFFFFFE  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 9A
;   instructions executed: 103
; ==========================================================================
; Running Sum of Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0xC
        LDD  R3, 0x0(R1)
ps_l:   IADD R2, R2, 0x0
        JZ   ps_d
        INC  R1
        LDD  R4, 0x0(R1)
        ADD  R3, R3, R4
        STD  R3, 0x0(R1)
        IADD R2, R2, -0x1
        JMP  ps_l
ps_d:   OUT  R3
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
0x00000006
0x0000003C
0xFFFFFFF2
0xFFFFFFC3
0x00000005
0x00000054
0x00000013
0x00000035
0x0000001D
0xFFFFFFA9
0x00000008
0x00000036
0xFFFFFFFE
