; ==========================================================================
; Program 352: Binary Search
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=800  R2=5  R3=5  R4=805  R5=79  R6=5  R7=79
;   SP=FFF  Flags(C N Z)=000  OUT(1): 5
;   instructions executed: 238
; ==========================================================================
; Binary Search
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x0
        LDM  R3, 0x1A
        NOP
        LDM  R7, 0x79
        NOP
        NOP
        LDM  R1, 0x800
bs_l:   SUB  R2, R3, R6
        NOP
        INT  1
        NOP
        NOP
        JN   bs_nf
        NOP
        NOP
        NOP
        ADD  R2, R6, R3
        NOP
        NOP
        NOP
        SHR  R2, 0x1
        ADD  R4, R2, R1
        LDD  R5, 0x0(R4)
        CMP  R5, R7
        JZ   bs_f
        INT  0
        JN   bs_lt
        IADD R3, R2, -0x1
        NOP
        JMP  bs_l
        NOP
        NOP
bs_lt:  IADD R6, R2, 0x1
        JMP  bs_l
bs_nf:  LDM  R2, 0xFFFF
bs_f:   OUT  R2
        NOP
        NOP
        INT  1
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
0x00000015
0x00000029
0x00000033
0x00000041
0x00000076
0x00000079
0x0000007A
0x00000093
0x000000A6
0x000000BA
0x000000C6
0x000000D0
0x000000D2
0x000000D4
0x000000E0
0x00000127
0x00000151
0x00000158
0x00000170
0x00000176
0x00000183
0x00000190
0x00000199
0x0000019E
0x000001A4
0x000001A8
0x000001B6
