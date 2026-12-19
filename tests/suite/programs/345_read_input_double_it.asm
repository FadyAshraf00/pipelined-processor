; ==========================================================================
; Program 345: Read Input / Double It
; Family: algorithm   variant: v4
; IN.PORT = 590997F
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=590997F  R2=590997F  R3=0  R4=590997F  R5=B2132FE  R6=0  R7=590997F
;   SP=FFF  Flags(C N Z)=001  OUT(3): 590997F B2132FE 0
;   instructions executed: 40
; ==========================================================================
; Read Input / Double It
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        IN   R1
        OUT  R1
        IN   R7
        ADD  R5, R1, R7
        OUT  R5
        INT  1
        IN   R4
        STD  R4, 0xC00(R0)
        IN   R2
        SWAP R2, R1
        SUB  R3, R2, R1
        OUT  R3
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

