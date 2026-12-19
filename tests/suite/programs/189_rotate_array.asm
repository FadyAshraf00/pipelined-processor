; ==========================================================================
; Program 189: Rotate Array
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=809  R3=0  R4=44  R5=809  R6=0  R7=FFFFFFBA
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 164
; ==========================================================================
; Rotate Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R2, 0x80D
        CALL rev
        LDM  R5, 0x800
        LDM  R2, 0x804
        CALL rev
        LDM  R5, 0x805
        LDM  R2, 0x80D
        CALL rev
        HLT

rev:    SUB  R1, R2, R5
        JN   rev_d
        JZ   rev_d
        LDD  R7, 0x0(R5)
        LDD  R4, 0x0(R2)
        SWAP R7, R4
        STD  R7, 0x0(R5)
        STD  R4, 0x0(R2)
        INC  R5
        IADD R2, R2, -0x1
        JMP  rev
rev_d:  RET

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
0x00000022
0xFFFFFFD9
0xFFFFFFF7
0xFFFFFFBA
0xFFFFFFE0
0x00000044
0x0000003F
0xFFFFFFA3
0xFFFFFFC4
0xFFFFFFF0
0xFFFFFFA5
0xFFFFFFB6
0xFFFFFFB2
0x00000007
