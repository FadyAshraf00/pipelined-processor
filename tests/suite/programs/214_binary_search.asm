; ==========================================================================
; Program 214: Binary Search
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=9  R2=80A  R3=800  R4=A  R5=FFFFFFFF  R6=BB  R7=B7
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFFFF
;   instructions executed: 123
; ==========================================================================
; Binary Search
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x0
        NOP
        NOP
        LDM  R1, 0x1A
        NOP
        NOP
        NOP
        LDM  R7, 0xB7
        LDM  R3, 0x800
        NOP
bs_l:   SUB  R5, R1, R4
        JN   bs_nf
        ADD  R5, R4, R1
        NOP
        SHR  R5, 0x1
        ADD  R2, R5, R3
        NOP
        NOP
        NOP
        LDD  R6, 0x0(R2)
        NOP
        NOP
        NOP
        CMP  R6, R7
        JZ   bs_f
        NOP
        NOP
        JN   bs_lt
        IADD R1, R5, -0x1
        NOP
        JMP  bs_l
        NOP
bs_lt:  IADD R4, R5, 0x1
        NOP
        JMP  bs_l
        NOP
        NOP
bs_nf:  LDM  R5, 0xFFFF
bs_f:   OUT  R5
        NOP
        NOP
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
0x0000000C
0x0000001B
0x00000023
0x00000030
0x00000035
0x0000004A
0x0000004D
0x00000067
0x0000008D
0x00000094
0x000000BB
0x000000C7
0x000000D4
0x000000D7
0x000000E4
0x000000F2
0x00000100
0x0000010A
0x0000010C
0x00000121
0x00000149
0x00000157
0x0000017F
0x000001BB
0x000001CA
0x000001D0
0x000001E7
