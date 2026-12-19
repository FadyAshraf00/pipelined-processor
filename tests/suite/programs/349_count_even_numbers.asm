; ==========================================================================
; Program 349: Count Even Numbers
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=0  R3=0  R4=0  R5=81B  R6=FFFFFFF2  R7=11
;   SP=FFF  Flags(C N Z)=100  OUT(1): 11
;   instructions executed: 1221
; ==========================================================================
; Count Even Numbers
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R2, 0x1B
        LDM  R7, 0x0
        NOP
        NOP
        LDM  R1, 0x1
        NOP
        NOP
        NOP
ce_l:   LDD  R6, 0x0(R5)
        AND  R3, R6, R1
        JZ   ce_e
        NOP
        JMP  ce_n
        NOP
ce_e:   INC  R7
        NOP
        INT  0
ce_n:   INC  R5
        NOP
        NOP
        INT  0
        IADD R2, R2, -0x1
        INT  1
        JZ   ce_d
        NOP
        NOP
        JMP  ce_l
ce_d:   OUT  R7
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
0x00000106
0xFFFFFFB6
0xFFFFFEDA
0x00000017
0x000000D7
0x0000007D
0xFFFFFEE5
0x000000D5
0xFFFFFF5F
0xFFFFFEFE
0xFFFFFFC8
0x00000058
0xFFFFFFEA
0xFFFFFF6C
0x00000028
0x000000D8
0x00000028
0xFFFFFF64
0xFFFFFF81
0xFFFFFFEF
0x00000040
0xFFFFFF98
0x000000A1
0xFFFFFF7D
0xFFFFFF58
0x000000DE
0xFFFFFFF2
