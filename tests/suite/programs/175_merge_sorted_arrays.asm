; ==========================================================================
; Program 175: Merge Sorted Arrays
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=90E  R2=17  R3=88A  R4=88A  R5=804  R6=21  R7=804
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 170
; ==========================================================================
; Merge Sorted Arrays
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R4, 0x880
        LDM  R1, 0x900
        LDM  R7, 0x804
        LDM  R3, 0x88A
mg_l:   CMP  R5, R7
        JZ   mg_rb
        CMP  R4, R3
        JZ   mg_ra
        LDD  R6, 0x0(R5)
        LDD  R2, 0x0(R4)
        CMP  R2, R6
        JN   mg_tb
        STD  R6, 0x0(R1)
        INC  R5
        INC  R1
        JMP  mg_l
mg_tb:  STD  R2, 0x0(R1)
        INC  R4
        INC  R1
        JMP  mg_l
mg_ra:  CMP  R5, R7
        JZ   mg_d
        LDD  R6, 0x0(R5)
        STD  R6, 0x0(R1)
        INC  R5
        INC  R1
        JMP  mg_ra
mg_rb:  CMP  R4, R3
        JZ   mg_d
        LDD  R2, 0x0(R4)
        STD  R2, 0x0(R1)
        INC  R4
        INC  R1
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
0xFFFFFFD1
0x00000003
0x00000019
0x00000021
.ORG 880
0xFFFFFFDA
0xFFFFFFDE
0xFFFFFFE3
0xFFFFFFE9
0xFFFFFFEC
0xFFFFFFF0
0xFFFFFFF3
0xFFFFFFFC
0x0000000F
0x00000017
