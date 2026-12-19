; ==========================================================================
; Program 213: Linear Search
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=FFFFFFFF  R3=0  R4=805  R5=63  R6=5  R7=B
;   SP=FFF  Flags(C N Z)=000  OUT(1): FFFFFFFF
;   instructions executed: 92
; ==========================================================================
; Linear Search
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        NOP
        NOP
        NOP
        LDM  R2, 0x0
        LDM  R6, 0x5
        NOP
        NOP
        LDM  R5, 0x63
ls_l:   LDD  R7, 0x0(R4)
        NOP
        NOP
        CMP  R7, R5
        JZ   ls_f
        INC  R4
        NOP
        NOP
        INC  R2
        CMP  R2, R6
        NOP
        NOP
        NOP
        JZ   ls_nf
        JMP  ls_l
ls_nf:  LDM  R2, 0xFFFF
        NOP
        NOP
ls_f:   OUT  R2
        NOP
        STD  R2, 0xC00(R0)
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
0x00000014
0x00000023
0x00000020
0x0000001F
0x0000000B
