; ==========================================================================
; Program 268: CF 231A Team
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=80F  R3=2  R4=0  R5=0  R6=0  R7=2
;   SP=FFF  Flags(C N Z)=100  OUT(1): 2
;   instructions executed: 103
; ==========================================================================
; CF 231A Team
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        NOP
        NOP
        LDM  R4, 0x5
        LDM  R7, 0x0
tm_l:   LDD  R1, 0x0(R2)
        LDD  R5, 0x1(R2)
        NOP
        ADD  R1, R1, R5
        LDD  R5, 0x2(R2)
        NOP
        ADD  R1, R1, R5
        NOP
        LDM  R3, 0x2
        NOP
        NOP
        CMP  R1, R3
        NOP
        NOP
        JC   tm_n
        INC  R7
tm_n:   IADD R2, R2, 0x3
        IADD R4, R4, -0x1
        JZ   tm_d
        JMP  tm_l
        NOP
        NOP
        NOP
tm_d:   OUT  R7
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
0x00000001
0x00000000
0x00000001
0x00000001
0x00000000
0x00000000
0x00000001
0x00000000
0x00000001
0x00000000
0x00000000
0x00000001
0x00000001
0x00000000
0x00000000
