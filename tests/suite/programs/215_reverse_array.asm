; ==========================================================================
; Program 215: Reverse Array
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=802  R2=26C  R3=0  R4=37  R5=FFFFFFFF  R6=FFFFFEC0  R7=801
;   SP=FFF  Flags(C N Z)=100  OUT(1): 37
;   instructions executed: 58
; ==========================================================================
; Reverse Array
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
        LDM  R7, 0x803
rv_l:   SUB  R5, R7, R1
        NOP
        NOP
        NOP
        JN   rv_d
        NOP
        JZ   rv_d
        LDD  R6, 0x0(R1)
        NOP
        LDD  R2, 0x0(R7)
        SWAP R6, R2
        NOP
        NOP
        STD  R6, 0x0(R1)
        STD  R2, 0x0(R7)
        NOP
        INC  R1
        NOP
        NOP
        IADD R7, R7, -0x1
        NOP
        JMP  rv_l
rv_d:   LDD  R4, 0x800(R0)
        OUT  R4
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
0x0000031B
0x0000026C
0xFFFFFEC0
0x00000037
