; ==========================================================================
; Program 112: 0/1 Knapsack
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=18  R2=79  R3=7  R4=9  R5=48  R6=80A  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 79
;   instructions executed: 1732
; ==========================================================================
; 0/1 Knapsack
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x5
        NOP
        LDM  R6, 0x800
ks_it:  LDD  R1, 0x0(R6)
        LDD  R2, 0x1(R6)
        LDM  R3, 0x18
ks_w:   CMP  R3, R1
        JC   ks_ni
        NOP
        SUB  R4, R3, R1
        LDD  R4, 0x900(R4)
        ADD  R4, R4, R2
        NOP
        LDD  R5, 0x900(R3)
        NOP
        CMP  R5, R4
        NOP
        JC   ks_up
        JMP  ks_nw
ks_up:  STD  R4, 0x900(R3)
        NOP
ks_nw:  IADD R3, R3, -0x1
        JMP  ks_w
        NOP
ks_ni:  IADD R6, R6, 0x2
        IADD R7, R7, -0x1
        JZ   ks_d
        JMP  ks_it
ks_d:   LDM  R1, 0x18
        LDD  R2, 0x900(R1)
        OUT  R2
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
0x00000001
0x00000017
0x00000001
0x00000012
0x00000007
0x00000028
0x00000002
0x0000001F
0x00000008
0x00000009
