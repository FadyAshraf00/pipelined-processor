; ==========================================================================
; Program 003: Minimum Element
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=809  R2=0  R3=FFFFFCF0  R4=FFFFFCF0  R5=FFFFFFCA  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFCF0
;   instructions executed: 72
; ==========================================================================
; Minimum Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0xA
        LDD  R3, 0x0(R1)
mn_l:   IADD R2, R2, -0x1
        JZ   mn_d
        INC  R1
        LDD  R4, 0x0(R1)
        SUB  R5, R4, R3
        JN   mn_u
        JMP  mn_l
mn_u:   MOV  R3, R4
        JMP  mn_l
mn_d:   OUT  R3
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
0xFFFFFD8D
0xFFFFFD26
0xFFFFFFD8
0x00000034
0xFFFFFF4F
0x00000099
0x00000223
0x00000280
0x000000E3
0xFFFFFCF0
