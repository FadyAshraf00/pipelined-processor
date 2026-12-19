; ==========================================================================
; Program 325: Missing Number
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8  R2=80F  R3=71  R4=0  R5=0  R6=7  R7=78
;   SP=FFF  Flags(C N Z)=000  OUT(1): 7
;   instructions executed: 332
; ==========================================================================
; Missing Number
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        LDM  R4, 0xF
        LDM  R3, 0x0
        INT  0
mi_l:   LDD  R1, 0x0(R2)
        ADD  R3, R3, R1
        INC  R2
        IADD R4, R4, -0x1
        JZ   mi_e
        JMP  mi_l
mi_e:   LDM  R5, 0xF
        LDM  R7, 0x0
mi_s:   ADD  R7, R7, R5
        INT  0
        IADD R5, R5, -0x1
        JZ   mi_d
        JMP  mi_s
mi_d:   SUB  R6, R7, R3
        OUT  R6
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
0x00000002
0x00000005
0x00000001
0x00000009
0x00000004
0x00000006
0x0000000E
0x0000000D
0x0000000A
0x0000000F
0x0000000C
0x00000003
0x0000000B
0x00000000
0x00000008
