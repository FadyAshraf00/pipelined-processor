; ==========================================================================
; Program 284: Reverse Array
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1FC  R2=0  R3=801  R4=801  R5=0  R6=84  R7=84
;   SP=FFF  Flags(C N Z)=000  OUT(1): 84
;   instructions executed: 30
; ==========================================================================
; Reverse Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x800
        LDM  R4, 0x802
rv_l:   SUB  R5, R4, R3
        JN   rv_d
        JZ   rv_d
        LDD  R7, 0x0(R3)
        LDD  R1, 0x0(R4)
        SWAP R7, R1
        STD  R7, 0x0(R3)
        STD  R1, 0x0(R4)
        INT  0
        INC  R3
        IADD R4, R4, -0x1
        JMP  rv_l
rv_d:   LDD  R6, 0x800(R0)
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
0x000001FC
0xFFFFFFD6
0x00000084
