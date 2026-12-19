; ==========================================================================
; Program 116: Single Number (XOR)
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=805  R2=0  R3=D9BFD429  R4=D08ADDAB  R5=1304  R6=D9BFE72D  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): D9BFD429
;   instructions executed: 66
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
        LDM  R2, 0x5
        NOP
        LDM  R3, 0x0
        NOP
sn_l:   LDD  R4, 0x0(R1)
        AND  R5, R3, R4
        SHL  R5, 0x1
        NOP
        ADD  R6, R3, R4
        SUB  R3, R6, R5
        NOP
        INC  R1
        NOP
        IADD R2, R2, -0x1
        JZ   sn_d
        JMP  sn_l
sn_d:   OUT  R3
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
0xD9BFD429
0x512226C2
0xD08ADDAB
0x512226C2
0xD08ADDAB
