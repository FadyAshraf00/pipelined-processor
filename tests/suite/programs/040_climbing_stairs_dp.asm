; ==========================================================================
; Program 040: Climbing Stairs (DP)
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=90A  R3=0  R4=22  R5=15  R6=37  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 37
;   instructions executed: 82
; ==========================================================================
; Climbing Stairs (DP)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x1
        STD  R1, 0x900(R0)
        STD  R1, 0x901(R0)
        LDM  R2, 0x902
        LDM  R3, 0x8
cs_l:   IADD R3, R3, 0x0
        JZ   cs_d
        LDD  R4, -0x1(R2)
        LDD  R5, -0x2(R2)
        ADD  R6, R4, R5
        STD  R6, 0x0(R2)
        INC  R2
        IADD R3, R3, -0x1
        JMP  cs_l
cs_d:   LDD  R6, -0x1(R2)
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

