; ==========================================================================
; Program 004: Count Even Numbers
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=81D  R2=0  R3=7  R4=62  R5=0  R6=1  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 7
;   instructions executed: 237
; ==========================================================================
; Count Even Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x1D
        LDM  R3, 0x0
        LDM  R6, 0x1
ce_l:   LDD  R4, 0x0(R1)
        AND  R5, R4, R6
        JZ   ce_e
        JMP  ce_n
ce_e:   INC  R3
ce_n:   INC  R1
        IADD R2, R2, -0x1
        JZ   ce_d
        JMP  ce_l
ce_d:   OUT  R3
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
0x0000007B
0xFFFFFF3B
0xFFFFFFC1
0x00000044
0x00000087
0x0000010E
0x00000007
0xFFFFFF25
0xFFFFFF7D
0x000000FF
0x000000FD
0xFFFFFF7D
0xFFFFFF5F
0xFFFFFF4A
0xFFFFFF05
0xFFFFFF23
0x000000F1
0x000000E5
0xFFFFFF1A
0x000000EC
0x00000085
0xFFFFFEE1
0x0000010C
0x00000115
0x0000004F
0x000000CF
0x000000F5
0x00000091
0x00000062
