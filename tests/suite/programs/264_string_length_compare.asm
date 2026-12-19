; ==========================================================================
; Program 264: String Length / Compare
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5  R2=9  R3=E  R4=884  R5=1  R6=0  R7=804
;   SP=FFF  Flags(C N Z)=110  OUT(2): 5 1
;   instructions executed: 119
; ==========================================================================
; String Length / Compare
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x800
        NOP
        LDM  R4, 0x880
        LDM  R1, 0x0
        NOP
        NOP
sc_ln:  LDD  R2, 0x0(R7)
        IADD R2, R2, 0x0
        JZ   sc_c
        NOP
        INC  R1
        NOP
        INC  R7
        JMP  sc_ln
sc_c:   OUT  R1
        LDM  R7, 0x800
sc_l:   LDD  R2, 0x0(R7)
        LDD  R3, 0x0(R4)
        CMP  R2, R3
        NOP
        NOP
        NOP
        JZ   sc_eq
        LDM  R5, 0x1
        NOP
        JMP  sc_o
        NOP
sc_eq:  IADD R2, R2, 0x0
        JZ   sc_same
        NOP
        INC  R7
        NOP
        INC  R4
        JMP  sc_l
sc_same: LDM R5, 0x0
        NOP
        NOP
        NOP
sc_o:   OUT  R5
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
0x0000000E
0x00000001
0x00000015
0x0000000B
0x00000009
0x00000000
.ORG 880
0x0000000E
0x00000001
0x00000015
0x0000000B
0x0000000E
0x00000000
