; ==========================================================================
; Program 280: Count Even Numbers
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80E  R2=0  R3=1E  R4=7  R5=0  R6=0  R7=1
;   SP=FFF  Flags(C N Z)=100  OUT(1): 7
;   instructions executed: 260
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
        LDM  R5, 0xE
        LDM  R4, 0x0
        LDM  R7, 0x1
ce_l:   LDD  R3, 0x0(R1)
        AND  R6, R3, R7
        JZ   ce_e
        JMP  ce_n
ce_e:   INC  R4
ce_n:   INC  R1
        IADD R5, R5, -0x1
        JZ   ce_d
        INT  0
        JMP  ce_l
ce_d:   OUT  R4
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
0xFFFFFFE2
0xFFFFFF51
0x00000053
0x00000056
0xFFFFFF45
0xFFFFFF61
0x000000A2
0xFFFFFFFB
0x000000C8
0x0000011B
0x00000126
0xFFFFFF0A
0xFFFFFED9
0x0000001E
