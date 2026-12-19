; ==========================================================================
; Program 279: Minimum Element
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFD29  R2=26  R3=0  R4=808  R5=2FD  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFD29
;   instructions executed: 266
; ==========================================================================
; Minimum Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R6, 0x9
        LDD  R1, 0x0(R4)
mn_l:   IADD R6, R6, -0x1
        JZ   mn_d
        INT  0
        INC  R4
        LDD  R2, 0x0(R4)
        INT  1
        SUB  R5, R2, R1
        JN   mn_u
        JMP  mn_l
mn_u:   MOV  R1, R2
        JMP  mn_l
mn_d:   OUT  R1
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
0x00000369
0x000000E5
0xFFFFFE24
0xFFFFFEC2
0xFFFFFD29
0xFFFFFF56
0xFFFFFF59
0xFFFFFFA6
0x00000026
