; ==========================================================================
; Program 347: Maximum Element
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4B3  R2=0  R3=FFFFFDD7  R4=0  R5=806  R6=28A  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 28A
;   instructions executed: 142
; ==========================================================================
; Maximum Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R4, 0x7
        NOP
        NOP
        LDD  R6, 0x0(R5)
mx_l:   IADD R4, R4, -0x1
        NOP
        NOP
        JZ   mx_d
        INT  0
        INC  R5
        LDD  R3, 0x0(R5)
        NOP
        SUB  R1, R6, R3
        JN   mx_u
        JMP  mx_l
        NOP
mx_u:   MOV  R6, R3
        NOP
        JMP  mx_l
        NOP
mx_d:   OUT  R6
        STD  R6, 0xC00(R0)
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
0xFFFFFD71
0xFFFFFD9C
0x0000028A
0x00000205
0xFFFFFF22
0xFFFFFCE5
0xFFFFFDD7
