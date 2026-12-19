; ==========================================================================
; Program 076: Binary Search
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8  R2=A  R3=15F  R4=9  R5=809  R6=15F  R7=800
;   SP=FFF  Flags(C N Z)=000  OUT(1): 9
;   instructions executed: 41
; ==========================================================================
; Binary Search
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x0
        LDM  R2, 0xF
        LDM  R3, 0x15F
        LDM  R7, 0x800
        NOP
bs_l:   SUB  R4, R2, R1
        JN   bs_nf
        ADD  R4, R1, R2
        SHR  R4, 0x1
        NOP
        ADD  R5, R4, R7
        LDD  R6, 0x0(R5)
        CMP  R6, R3
        JZ   bs_f
        JN   bs_lt
        IADD R2, R4, -0x1
        JMP  bs_l
bs_lt:  IADD R1, R4, 0x1
        JMP  bs_l
        NOP
bs_nf:  LDM  R4, 0xFFFF
        NOP
bs_f:   OUT  R4
        NOP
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
0x00000002
0x00000008
0x000000A5
0x000000B7
0x000000C6
0x000000EA
0x000000FD
0x0000010A
0x00000144
0x0000015F
0x00000171
0x00000190
0x000001B0
0x000001B2
0x000001B3
0x000001D1
