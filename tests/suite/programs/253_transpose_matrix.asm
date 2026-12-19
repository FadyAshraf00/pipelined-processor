; ==========================================================================
; Program 253: Transpose Matrix
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=1  R3=0  R4=C  R5=1  R6=801  R7=881
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 30
; ==========================================================================
; Transpose Matrix
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R5, 0x0
tp_i:   LDM  R2, 0x1
        NOP
        NOP
        CMP  R5, R2
        JZ   tp_d
        NOP
        NOP
        IADD R7, R5, 0x880
        LDM  R1, 0x1
tp_j:   LDD  R4, 0x0(R6)
        STD  R4, 0x0(R7)
        NOP
        INC  R6
        IADD R7, R7, 0x1
        NOP
        NOP
        IADD R1, R1, -0x1
        NOP
        NOP
        JZ   tp_ni
        NOP
        NOP
        NOP
        JMP  tp_j
        NOP
        NOP
        NOP
tp_ni:  INC  R5
        JMP  tp_i
        NOP
        NOP
        NOP
tp_d:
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
0x0000000C
