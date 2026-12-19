; ==========================================================================
; Program 323: Single Number (XOR)
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4CC99291  R2=803  R3=0  R4=4CC99291  R5=0  R6=4CC99291  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 4CC99291
;   instructions executed: 84
; ==========================================================================
; Single Number (XOR)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        LDM  R3, 0x3
        LDM  R4, 0x0
        INT  0
sn_l:   LDD  R1, 0x0(R2)
        AND  R5, R4, R1
        SHL  R5, 0x1
        ADD  R6, R4, R1
        SUB  R4, R6, R5
        INT  1
        INC  R2
        IADD R3, R3, -0x1
        JZ   sn_d
        JMP  sn_l
sn_d:   OUT  R4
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
0x6C6C5A8E
0x6C6C5A8E
0x4CC99291
