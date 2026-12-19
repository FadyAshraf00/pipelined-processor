; ==========================================================================
; Program 286: Insertion Sort
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFF2F  R2=806  R3=BC  R4=18D  R5=A  R6=800  R7=A
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 1285
; ==========================================================================
; Insertion Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x1
        INT  0
        LDM  R5, 0xA
is_o:   CMP  R7, R5
        JZ   is_d
        LDM  R6, 0x800
        ADD  R2, R6, R7
        INT  0
        LDD  R3, 0x0(R2)
is_i:   CMP  R2, R6
        JZ   is_p
        INT  0
        LDD  R1, -0x1(R2)
        SUB  R4, R3, R1
        JN   is_sh
        JMP  is_p
is_sh:  STD  R1, 0x0(R2)
        INT  1
        IADD R2, R2, -0x1
        JMP  is_i
is_p:   STD  R3, 0x0(R2)
        INC  R7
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
0x0000010F
0x00000189
0xFFFFFF2F
0xFFFFFEB9
0xFFFFFF0C
0xFFFFFEDB
0x0000011E
0xFFFFFE9B
0xFFFFFEAB
0x000000BC
