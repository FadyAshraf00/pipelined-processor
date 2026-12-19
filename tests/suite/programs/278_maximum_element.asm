; ==========================================================================
; Program 278: Maximum Element
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFE6F  R2=801  R3=0  R4=FFFFFE6F  R5=0  R6=FFFFFE9C  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFE6F
;   instructions executed: 41
; ==========================================================================
; Maximum Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        LDM  R3, 0x2
        LDD  R4, 0x0(R2)
mx_l:   IADD R3, R3, -0x1
        JZ   mx_d
        INC  R2
        LDD  R1, 0x0(R2)
        SUB  R6, R4, R1
        INT  0
        JN   mx_u
        JMP  mx_l
mx_u:   MOV  R4, R1
        JMP  mx_l
mx_d:   OUT  R4
        STD  R4, 0xC00(R0)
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

; ---- data
.ORG 800
0xFFFFFD0B
0xFFFFFE6F
