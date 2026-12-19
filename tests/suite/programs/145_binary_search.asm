; ==========================================================================
; Program 145: Binary Search
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=B  R2=800  R3=154  R4=F  R5=D  R6=80D  R7=154
;   SP=FFF  Flags(C N Z)=000  OUT(1): D
;   instructions executed: 36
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
        LDM  R4, 0x15
        LDM  R7, 0x154
        LDM  R2, 0x800
bs_l:   SUB  R5, R4, R1
        JN   bs_nf
        ADD  R5, R1, R4
        SHR  R5, 0x1
        ADD  R6, R5, R2
        LDD  R3, 0x0(R6)
        CMP  R3, R7
        JZ   bs_f
        JN   bs_lt
        IADD R4, R5, -0x1
        JMP  bs_l
bs_lt:  IADD R1, R5, 0x1
        JMP  bs_l
bs_nf:  LDM  R5, 0xFFFF
bs_f:   OUT  R5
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
0x0000004F
0x00000053
0x00000066
0x00000076
0x00000082
0x00000086
0x00000095
0x0000009A
0x000000B3
0x000000EC
0x0000012C
0x00000145
0x0000014B
0x00000154
0x00000159
0x00000162
0x00000188
0x0000019C
0x000001A3
0x000001CE
0x000001E9
0x000001EA
