; ==========================================================================
; Program 195: String Length / Compare
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5  R2=1  R3=E  R4=0  R5=9  R6=800  R7=880
;   SP=FFF  Flags(C N Z)=110  OUT(2): 5 1
;   instructions executed: 46
; ==========================================================================
; String Length / Compare
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R7, 0x880
        LDM  R1, 0x0
sc_ln:  LDD  R5, 0x0(R6)
        IADD R5, R5, 0x0
        JZ   sc_c
        INC  R1
        INC  R6
        JMP  sc_ln
sc_c:   OUT  R1
        LDM  R6, 0x800
sc_l:   LDD  R5, 0x0(R6)
        LDD  R3, 0x0(R7)
        CMP  R5, R3
        JZ   sc_eq
        LDM  R2, 0x1
        JMP  sc_o
sc_eq:  IADD R5, R5, 0x0
        JZ   sc_same
        INC  R6
        INC  R7
        JMP  sc_l
sc_same: LDM R2, 0x0
sc_o:   OUT  R2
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
0x00000009
0x0000000D
0x00000013
0x00000017
0x0000001A
0x00000000
.ORG 880
0x0000000E
0x00000006
0x00000019
0x0000001A
0x00000001
0x00000012
0x00000006
0x0000000D
0x00000018
0x00000019
0x00000001
0x00000012
0x00000000
