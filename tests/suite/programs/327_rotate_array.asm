; ==========================================================================
; Program 327: Rotate Array
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFE7  R2=FFFFFFD9  R3=80C  R4=80C  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 209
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
        LDM  R4, 0x80C
        CALL rev
        INT  1
        LDM  R3, 0x800
        LDM  R4, 0x80B
        CALL rev
        LDM  R3, 0x80C
        INT  1
        LDM  R4, 0x80C
        INT  1
        CALL rev
        INT  1
        HLT

rev:    SUB  R6, R4, R3
        JN   rev_d
        JZ   rev_d
        LDD  R2, 0x0(R3)
        LDD  R1, 0x0(R4)
        SWAP R2, R1
        STD  R2, 0x0(R3)
        STD  R1, 0x0(R4)
        INC  R3
        IADD R4, R4, -0x1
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
0xFFFFFFB3
0x00000048
0x00000004
0x0000005D
0x00000010
0xFFFFFFB4
0xFFFFFFD9
0xFFFFFFE7
0xFFFFFFC6
0x00000002
0xFFFFFFC7
0xFFFFFFDD
0x0000004C
