; ==========================================================================
; Program 357: Fibonacci Number
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=6197ECB  R4=9DE8D6D  R5=0  R6=928  R7=9DE8D6D
;   SP=FFF  Flags(C N Z)=100  OUT(1): 6197ECB
;   instructions executed: 548
; ==========================================================================
; Fibonacci Number
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x0
        NOP
        LDM  R7, 0x1
        NOP
        INT  1
        NOP
        NOP
        LDM  R5, 0x28
        LDM  R6, 0x900
        NOP
        IADD R5, R5, 0x0
        JZ   fi_d
fi_l:   STD  R3, 0x0(R6)
        NOP
        NOP
        NOP
        INC  R6
        ADD  R4, R3, R7
        NOP
        MOV  R3, R7
        MOV  R7, R4
        NOP
        IADD R5, R5, -0x1
        JZ   fi_d
        JMP  fi_l
fi_d:   OUT  R3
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

