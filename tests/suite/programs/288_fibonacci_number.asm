; ==========================================================================
; Program 288: Fibonacci Number
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=6FF1  R2=0  R3=452F  R4=0  R5=6FF1  R6=0  R7=916
;   SP=FFF  Flags(C N Z)=100  OUT(1): 452F
;   instructions executed: 447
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
        LDM  R1, 0x1
        INT  0
        LDM  R6, 0x16
        LDM  R7, 0x900
        INT  0
        IADD R6, R6, 0x0
        JZ   fi_d
fi_l:   STD  R3, 0x0(R7)
        INC  R7
        ADD  R5, R3, R1
        MOV  R3, R1
        MOV  R1, R5
        INT  0
        IADD R6, R6, -0x1
        JZ   fi_d
        JMP  fi_l
fi_d:   OUT  R3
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

