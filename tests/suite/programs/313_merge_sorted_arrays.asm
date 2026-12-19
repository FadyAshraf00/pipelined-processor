; ==========================================================================
; Program 313: Merge Sorted Arrays
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=888  R2=2F  R3=80A  R4=912  R5=888  R6=2C  R7=80A
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 322
; ==========================================================================
; Merge Sorted Arrays
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x800
        LDM  R5, 0x880
        LDM  R4, 0x900
        LDM  R7, 0x80A
        LDM  R1, 0x888
mg_l:   CMP  R3, R7
        JZ   mg_rb
        CMP  R5, R1
        JZ   mg_ra
        LDD  R2, 0x0(R3)
        LDD  R6, 0x0(R5)
        CMP  R6, R2
        JN   mg_tb
        INT  0
        STD  R2, 0x0(R4)
        INC  R3
        INC  R4
        JMP  mg_l
mg_tb:  STD  R6, 0x0(R4)
        INC  R5
        INC  R4
        JMP  mg_l
mg_ra:  CMP  R3, R7
        JZ   mg_d
        LDD  R2, 0x0(R3)
        STD  R2, 0x0(R4)
        INC  R3
        INC  R4
        JMP  mg_ra
mg_rb:  CMP  R5, R1
        JZ   mg_d
        LDD  R6, 0x0(R5)
        STD  R6, 0x0(R4)
        INC  R5
        INC  R4
        JMP  mg_rb
mg_d:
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
0xFFFFFFD7
0xFFFFFFDB
0xFFFFFFE9
0xFFFFFFEF
0xFFFFFFF2
0xFFFFFFFE
0x00000013
0x0000001A
0x0000002A
0x0000002F
.ORG 880
0xFFFFFFDD
0xFFFFFFE2
0xFFFFFFE2
0xFFFFFFF5
0x00000010
0x00000025
0x00000026
0x0000002C
