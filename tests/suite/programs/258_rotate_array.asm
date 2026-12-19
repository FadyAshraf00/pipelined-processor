; ==========================================================================
; Program 258: Rotate Array
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=800  R3=800  R4=0  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 32
; ==========================================================================
; Rotate Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x800
        NOP
        LDM  R2, 0x800
        CALL rev
        NOP
        LDM  R3, 0x800
        LDM  R2, 0x7FF
        CALL rev
        NOP
        NOP
        LDM  R3, 0x800
        LDM  R2, 0x800
        NOP
        NOP
        NOP
        CALL rev
        HLT

rev:    SUB  R1, R2, R3
        JN   rev_d
        NOP
        NOP
        JZ   rev_d
        NOP
        NOP
        LDD  R6, 0x0(R3)
        NOP
        NOP
        LDD  R4, 0x0(R2)
        NOP
        NOP
        SWAP R6, R4
        NOP
        NOP
        STD  R6, 0x0(R3)
        STD  R4, 0x0(R2)
        INC  R3
        NOP
        NOP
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
0xFFFFFFE3
