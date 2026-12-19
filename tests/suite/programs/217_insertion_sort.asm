; ==========================================================================
; Program 217: Insertion Sort
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1A  R2=9  R3=FFFFFEC3  R4=9  R5=800  R6=801  R7=FFFFFEDD
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 351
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
        LDM  R4, 0x9
        NOP
        NOP
is_o:   CMP  R2, R4
        JZ   is_d
        LDM  R5, 0x800
        ADD  R6, R5, R2
        NOP
        LDD  R7, 0x0(R6)
is_i:   CMP  R6, R5
        JZ   is_p
        LDD  R3, -0x1(R6)
        SUB  R1, R7, R3
        NOP
        JN   is_sh
        NOP
        NOP
        NOP
        JMP  is_p
        NOP
        NOP
is_sh:  STD  R3, 0x0(R6)
        NOP
        NOP
        IADD R6, R6, -0x1
        NOP
        JMP  is_i
is_p:   STD  R7, 0x0(R6)
        NOP
        NOP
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
0xFFFFFEC3
0xFFFFFF05
0x000000D9
0xFFFFFF03
0xFFFFFEF6
0xFFFFFF58
0x00000115
0x000000EA
0xFFFFFEDD
