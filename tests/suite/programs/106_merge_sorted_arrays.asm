; ==========================================================================
; Program 106: Merge Sorted Arrays
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=807  R2=889  R3=910  R4=32  R5=2B  R6=807  R7=889
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 232
; ==========================================================================
; Merge Sorted Arrays
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        NOP
        LDM  R2, 0x880
        NOP
        LDM  R3, 0x900
        LDM  R6, 0x807
        LDM  R7, 0x889
        NOP
mg_l:   CMP  R1, R6
        NOP
        JZ   mg_rb
        NOP
        CMP  R2, R7
        JZ   mg_ra
        LDD  R4, 0x0(R1)
        LDD  R5, 0x0(R2)
        CMP  R5, R4
        JN   mg_tb
        STD  R4, 0x0(R3)
        INC  R1
        INC  R3
        JMP  mg_l
mg_tb:  STD  R5, 0x0(R3)
        INC  R2
        INC  R3
        JMP  mg_l
mg_ra:  CMP  R1, R6
        NOP
        JZ   mg_d
        LDD  R4, 0x0(R1)
        STD  R4, 0x0(R3)
        INC  R1
        INC  R3
        NOP
        JMP  mg_ra
mg_rb:  CMP  R2, R7
        JZ   mg_d
        LDD  R5, 0x0(R2)
        STD  R5, 0x0(R3)
        NOP
        INC  R2
        NOP
        INC  R3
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
0xFFFFFFDF
0xFFFFFFEA
0xFFFFFFEE
0x00000002
0x00000027
0x0000002F
0x00000032
.ORG 880
0xFFFFFFE0
0xFFFFFFE9
0xFFFFFFEA
0xFFFFFFEF
0xFFFFFFF2
0x00000008
0x0000001C
0x00000028
0x0000002B
