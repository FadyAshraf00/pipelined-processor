; ==========================================================================
; Program 185: Single Number (XOR)
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=807  R2=100A520  R3=90D8D6D8  R4=0  R5=0  R6=DB7B528D  R7=DA7AAD6D
;   SP=FFF  Flags(C N Z)=100  OUT(1): DA7AAD6D
;   instructions executed: 67
; ==========================================================================
; Single Number (XOR)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R5, 0x7
        LDM  R7, 0x0
sn_l:   LDD  R3, 0x0(R1)
        AND  R2, R7, R3
        SHL  R2, 0x1
        ADD  R6, R7, R3
        SUB  R7, R6, R2
        INC  R1
        IADD R5, R5, -0x1
        JZ   sn_d
        JMP  sn_l
sn_d:   OUT  R7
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
0x784BC06A
0xDA7AAD6D
0x2F3C9625
0x784BC06A
0x90D8D6D8
0x2F3C9625
0x90D8D6D8
