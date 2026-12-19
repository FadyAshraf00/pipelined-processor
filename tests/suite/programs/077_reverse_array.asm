; ==========================================================================
; Program 077: Reverse Array
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80A  R2=809  R3=FFFFFFFF  R4=FFFFFE59  R5=FFFFFD4C  R6=FFFFFF4D  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFF4D
;   instructions executed: 117
; ==========================================================================
; Reverse Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x813
rv_l:   SUB  R3, R2, R1
        JN   rv_d
        JZ   rv_d
        LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        SWAP R4, R5
        STD  R4, 0x0(R1)
        STD  R5, 0x0(R2)
        INC  R1
        IADD R2, R2, -0x1
        JMP  rv_l
rv_d:   LDD  R6, 0x800(R0)
        OUT  R6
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
0xFFFFFE83
0x0000024D
0xFFFFFE18
0x00000232
0xFFFFFFAB
0xFFFFFD08
0xFFFFFC9D
0x000002B2
0xFFFFFC4F
0xFFFFFD4C
0xFFFFFE59
0x000002C5
0xFFFFFD7C
0xFFFFFE2E
0xFFFFFF2C
0xFFFFFD16
0xFFFFFDA7
0x00000372
0x00000173
0xFFFFFF4D
