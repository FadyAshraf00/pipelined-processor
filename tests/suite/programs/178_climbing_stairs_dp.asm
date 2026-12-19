; ==========================================================================
; Program 178: Climbing Stairs (DP)
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=918  R4=452F  R5=1  R6=6FF1  R7=B520
;   SP=FFF  Flags(C N Z)=000  OUT(1): B520
;   instructions executed: 208
; ==========================================================================
; Climbing Stairs (DP)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x1
        STD  R5, 0x900(R0)
        STD  R5, 0x901(R0)
        LDM  R3, 0x902
        LDM  R2, 0x16
cs_l:   IADD R2, R2, 0x0
        JZ   cs_d
        LDD  R6, -0x1(R3)
        LDD  R4, -0x2(R3)
        ADD  R7, R6, R4
        STD  R7, 0x0(R3)
        INC  R3
        IADD R2, R2, -0x1
        JMP  cs_l
cs_d:   LDD  R7, -0x1(R3)
        OUT  R7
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

