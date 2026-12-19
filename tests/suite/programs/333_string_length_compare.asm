; ==========================================================================
; Program 333: String Length / Compare
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=9  R3=809  R4=889  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(2): 9 0
;   instructions executed: 388
; ==========================================================================
; String Length / Compare
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x800
        LDM  R4, 0x880
        LDM  R2, 0x0
sc_ln:  LDD  R6, 0x0(R3)
        IADD R6, R6, 0x0
        INT  0
        JZ   sc_c
        INC  R2
        INC  R3
        JMP  sc_ln
sc_c:   OUT  R2
        LDM  R3, 0x800
sc_l:   LDD  R6, 0x0(R3)
        LDD  R5, 0x0(R4)
        CMP  R6, R5
        JZ   sc_eq
        INT  1
        LDM  R1, 0x1
        JMP  sc_o
sc_eq:  IADD R6, R6, 0x0
        JZ   sc_same
        INC  R3
        INT  1
        INC  R4
        JMP  sc_l
sc_same: LDM R1, 0x0
sc_o:   OUT  R1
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
0x00000018
0x00000002
0x0000000F
0x0000000D
0x00000002
0x0000000F
0x00000016
0x00000016
0x0000000A
0x00000000
.ORG 880
0x00000018
0x00000002
0x0000000F
0x0000000D
0x00000002
0x0000000F
0x00000016
0x00000016
0x0000000A
0x00000000
