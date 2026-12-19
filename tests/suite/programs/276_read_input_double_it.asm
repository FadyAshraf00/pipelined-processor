; ==========================================================================
; Program 276: Read Input / Double It
; Family: algorithm   variant: v3
; IN.PORT = 692724C5
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=692724C5  R2=692724C5  R3=0  R4=D24E498A  R5=692724C5  R6=0  R7=692724C5
;   SP=FFF  Flags(C N Z)=001  OUT(3): 692724C5 D24E498A 0
;   instructions executed: 27
; ==========================================================================
; Read Input / Double It
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        IN   R2
        OUT  R2
        IN   R7
        ADD  R4, R2, R7
        NOP
        NOP
        NOP
        OUT  R4
        NOP
        NOP
        NOP
        IN   R5
        STD  R5, 0xC00(R0)
        IN   R1
        NOP
        NOP
        NOP
        SWAP R1, R2
        NOP
        NOP
        NOP
        SUB  R6, R1, R2
        OUT  R6
        NOP
        NOP
        NOP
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

