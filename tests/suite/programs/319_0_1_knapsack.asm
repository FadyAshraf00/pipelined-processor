; ==========================================================================
; Program 319: 0/1 Knapsack
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80A  R2=0  R3=15  R4=1  R5=0  R6=3  R7=51
;   SP=FFF  Flags(C N Z)=100  OUT(1): 51
;   instructions executed: 1024
; ==========================================================================
; 0/1 Knapsack
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x5
        INT  1
        LDM  R1, 0x800
ks_it:  LDD  R3, 0x0(R1)
        LDD  R7, 0x1(R1)
        LDM  R4, 0x15
ks_w:   CMP  R4, R3
        JC   ks_ni
        SUB  R6, R4, R3
        LDD  R6, 0x900(R6)
        ADD  R6, R6, R7
        LDD  R5, 0x900(R4)
        CMP  R5, R6
        JC   ks_up
        JMP  ks_nw
ks_up:  STD  R6, 0x900(R4)
ks_nw:  IADD R4, R4, -0x1
        JMP  ks_w
ks_ni:  IADD R1, R1, 0x2
        IADD R2, R2, -0x1
        JZ   ks_d
        JMP  ks_it
ks_d:   LDM  R3, 0x15
        INT  1
        LDD  R7, 0x900(R3)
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

; ---- data
.ORG 800
0x00000006
0x0000000F
0x00000003
0x0000001B
0x0000000A
0x00000024
0x00000003
0x0000000F
0x00000002
0x00000003
