; ==========================================================================
; Program 277: Sum of Array
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=7B6  R3=0  R4=815  R5=136F  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 7B6
;   instructions executed: 170
; ==========================================================================
; Sum of Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R7, 0x15
        INT  1
        LDM  R2, 0x0
sa_l:   LDD  R5, 0x0(R4)
        ADD  R2, R2, R5
        INC  R4
        IADD R7, R7, -0x1
        JZ   sa_d
        JMP  sa_l
sa_d:   OUT  R2
        INT  0
        STD  R2, 0xC00(R0)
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
0xFFFFF9CC
0x000007F8
0xFFFFFD77
0xFFFFFF6B
0x000009CF
0x000002B4
0xFFFFFC2A
0x00001382
0xFFFFFA43
0x000010F5
0xFFFFFA24
0xFFFFEFE5
0xFFFFF5B5
0x0000043F
0xFFFFFA01
0x0000015B
0xFFFFEF1D
0x00000662
0x00000B15
0xFFFFEE4D
0x0000136F
