; ==========================================================================
; Program 146: Reverse Array
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=803  R2=0  R3=FFFFFE3B  R4=804  R5=FFFFFFFF  R6=FFFFFFED  R7=30E
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFFED
;   instructions executed: 51
; ==========================================================================
; Reverse Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R1, 0x807
rv_l:   SUB  R5, R1, R4
        JN   rv_d
        JZ   rv_d
        LDD  R3, 0x0(R4)
        LDD  R7, 0x0(R1)
        SWAP R3, R7
        STD  R3, 0x0(R4)
        STD  R7, 0x0(R1)
        INC  R4
        IADD R1, R1, -0x1
        JMP  rv_l
rv_d:   LDD  R6, 0x800(R0)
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
0xFFFFFEAD
0xFFFFFF25
0x00000240
0x0000030E
0xFFFFFE3B
0xFFFFFE7A
0xFFFFFE86
0xFFFFFFED
