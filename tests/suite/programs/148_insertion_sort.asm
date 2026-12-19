; ==========================================================================
; Program 148: Insertion Sort
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=809  R2=C  R3=800  R4=C  R5=74  R6=81  R7=FFFFFFF3
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 435
; ==========================================================================
; Insertion Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x1
        LDM  R2, 0xC
is_o:   CMP  R4, R2
        JZ   is_d
        LDM  R3, 0x800
        ADD  R1, R3, R4
        LDD  R5, 0x0(R1)
is_i:   CMP  R1, R3
        JZ   is_p
        LDD  R7, -0x1(R1)
        SUB  R6, R5, R7
        JN   is_sh
        JMP  is_p
is_sh:  STD  R7, 0x0(R1)
        IADD R1, R1, -0x1
        JMP  is_i
is_p:   STD  R5, 0x0(R1)
        INC  R4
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
0x000001A0
0xFFFFFF5F
0xFFFFFFF3
0xFFFFFEFD
0x000000E3
0xFFFFFE0F
0xFFFFFE24
0xFFFFFF73
0xFFFFFEAF
0xFFFFFF2F
0xFFFFFF60
0x00000074
