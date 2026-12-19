; ==========================================================================
; Program 208: Sum of Array
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80F  R2=0  R3=0  R4=FFFFFEBF  R5=636  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 636
;   instructions executed: 166
; ==========================================================================
; Sum of Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        NOP
        NOP
        NOP
        LDM  R2, 0xF
        NOP
        LDM  R5, 0x0
        NOP
        NOP
        NOP
sa_l:   LDD  R4, 0x0(R1)
        NOP
        ADD  R5, R5, R4
        INC  R1
        NOP
        NOP
        NOP
        IADD R2, R2, -0x1
        JZ   sa_d
        JMP  sa_l
sa_d:   OUT  R5
        NOP
        NOP
        STD  R5, 0xC00(R0)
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

; ---- data
.ORG 800
0x000006BD
0x00001322
0xFFFFF75A
0x00000B80
0xFFFFF693
0xFFFFF6EF
0xFFFFF883
0xFFFFEE08
0x00000A4E
0x00000561
0xFFFFFBBD
0x00001076
0xFFFFEE2F
0x00000CA0
0xFFFFFEBF
