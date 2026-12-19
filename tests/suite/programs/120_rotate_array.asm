; ==========================================================================
; Program 120: Rotate Array
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=804  R2=803  R3=FFFFFFFF  R4=FFFFFFE9  R5=FFFFFFBD  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(0): 
;   instructions executed: 102
; ==========================================================================
; Rotate Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        NOP
        LDM  R2, 0x805
        CALL rev
        LDM  R1, 0x800
        LDM  R2, 0x801
        CALL rev
        LDM  R1, 0x802
        LDM  R2, 0x805
        NOP
        CALL rev
        HLT

rev:    SUB  R3, R2, R1
        NOP
        JN   rev_d
        JZ   rev_d
        NOP
        LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        SWAP R4, R5
        STD  R4, 0x0(R1)
        STD  R5, 0x0(R2)
        INC  R1
        IADD R2, R2, -0x1
        JMP  rev
rev_d:  RET
        NOP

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
0x00000044
0xFFFFFFE9
0xFFFFFFBD
0x0000005D
0x0000004F
0x0000002C
