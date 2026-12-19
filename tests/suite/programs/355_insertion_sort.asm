; ==========================================================================
; Program 355: Insertion Sort
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFE9D  R2=C  R3=FFFFFE83  R4=801  R5=800  R6=1A  R7=C
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 1412
; ==========================================================================
; Insertion Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x1
        NOP
        LDM  R7, 0xC
        INT  0
is_o:   CMP  R2, R7
        NOP
        NOP
        JZ   is_d
        NOP
        LDM  R5, 0x800
        NOP
        ADD  R4, R5, R2
        NOP
        LDD  R1, 0x0(R4)
        INT  0
is_i:   CMP  R4, R5
        JZ   is_p
        NOP
        INT  0
        LDD  R3, -0x1(R4)
        NOP
        NOP
        SUB  R6, R1, R3
        JN   is_sh
        NOP
        JMP  is_p
is_sh:  STD  R3, 0x0(R4)
        IADD R4, R4, -0x1
        NOP
        NOP
        JMP  is_i
        NOP
is_p:   STD  R1, 0x0(R4)
        NOP
        NOP
        INT  0
        NOP
        INC  R2
        JMP  is_o
is_d:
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
0xFFFFFE83
0x00000040
0x00000100
0x000000A4
0xFFFFFF8B
0xFFFFFEFF
0x00000177
0x000001B0
0xFFFFFECD
0xFFFFFF0B
0x000001E2
0xFFFFFE9D
