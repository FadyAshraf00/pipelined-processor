; ==========================================================================
; Program 207: Read Input / Double It
; Family: algorithm   variant: v2
; IN.PORT = 5CB4F3DA
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=5CB4F3DA  R3=5CB4F3DA  R4=0  R5=5CB4F3DA  R6=B969E7B4  R7=5CB4F3DA
;   SP=FFF  Flags(C N Z)=001  OUT(3): 5CB4F3DA B969E7B4 0
;   instructions executed: 12
; ==========================================================================
; Read Input / Double It
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        IN   R7
        OUT  R7
        IN   R3
        ADD  R6, R7, R3
        OUT  R6
        IN   R2
        STD  R2, 0xC00(R0)
        IN   R5
        SWAP R5, R7
        SUB  R4, R5, R7
        OUT  R4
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

