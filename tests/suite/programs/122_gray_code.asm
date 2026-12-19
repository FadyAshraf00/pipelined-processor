; ==========================================================================
; Program 122: Gray Code
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8  R2=3  R3=6  R4=4  R5=0  R6=0  R7=8
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 116
; ==========================================================================
; Gray Code
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x0
        NOP
        LDM  R7, 0x8
        NOP
gc_l:   MOV  R2, R1
        SHR  R2, 0x1
        AND  R3, R1, R2
        SHL  R3, 0x1
        NOP
        ADD  R4, R1, R2
        NOP
        SUB  R4, R4, R3
        NOP
        STD  R4, 0x900(R1)
        INC  R1
        CMP  R1, R7
        JZ   gc_d
        JMP  gc_l
        NOP
gc_d:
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

