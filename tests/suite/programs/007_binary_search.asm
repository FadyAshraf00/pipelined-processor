; ==========================================================================
; Program 007: Binary Search
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4  R2=4  R3=97  R4=4  R5=804  R6=97  R7=800
;   SP=FFF  Flags(C N Z)=000  OUT(1): 4
;   instructions executed: 47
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
        LDM  R3, 0x97
        LDM  R7, 0x800
bs_l:   SUB  R4, R2, R1
        JN   bs_nf
        ADD  R4, R1, R2
        SHR  R4, 0x1
        ADD  R5, R4, R7
        LDD  R6, 0x0(R5)
        CMP  R6, R3
        JZ   bs_f
        JN   bs_lt
        IADD R2, R4, -0x1
        JMP  bs_l
bs_lt:  IADD R1, R4, 0x1
        JMP  bs_l
bs_nf:  LDM  R4, 0xFFFF
bs_f:   OUT  R4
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
0x0000002F
0x0000004C
0x0000005B
0x00000082
0x00000097
0x00000099
0x000000B2
0x000000C9
0x000000D9
0x00000114
0x0000011E
0x00000149
0x00000159
0x00000196
0x000001C3
0x000001DF
