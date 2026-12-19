; ==========================================================================
; Program 244: Merge Sorted Arrays
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=804  R2=90B  R3=887  R4=2E  R5=11  R6=804  R7=887
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 298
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
        LDM  R7, 0x880
        NOP
        NOP
        LDM  R2, 0x900
        NOP
        LDM  R6, 0x804
        LDM  R3, 0x887
mg_l:   CMP  R1, R6
        NOP
        JZ   mg_rb
        NOP
        NOP
        CMP  R7, R3
        NOP
        NOP
        NOP
        JZ   mg_ra
        LDD  R4, 0x0(R1)
        NOP
        NOP
        NOP
        LDD  R5, 0x0(R7)
        CMP  R5, R4
        NOP
        JN   mg_tb
        STD  R4, 0x0(R2)
        NOP
        NOP
        INC  R1
        NOP
        NOP
        NOP
        INC  R2
        NOP
        NOP
        NOP
        JMP  mg_l
mg_tb:  STD  R5, 0x0(R2)
        NOP
        NOP
        NOP
        INC  R7
        NOP
        INC  R2
        JMP  mg_l
mg_ra:  CMP  R1, R6
        NOP
        NOP
        NOP
        JZ   mg_d
        NOP
        LDD  R4, 0x0(R1)
        NOP
        NOP
        NOP
        STD  R4, 0x0(R2)
        INC  R1
        NOP
        INC  R2
        NOP
        JMP  mg_ra
        NOP
        NOP
mg_rb:  CMP  R7, R3
        JZ   mg_d
        NOP
        NOP
        LDD  R5, 0x0(R7)
        NOP
        STD  R5, 0x0(R2)
        INC  R7
        INC  R2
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
0xFFFFFFCF
0xFFFFFFE2
0x00000012
0x0000002E
.ORG 880
0xFFFFFFD0
0xFFFFFFDD
0xFFFFFFDE
0xFFFFFFE7
0xFFFFFFFA
0x0000000C
0x00000011
