; ==========================================================================
; Program 174: Remove Duplicates from Sorted Array
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80C  R2=0  R3=0  R4=808  R5=9  R6=B  R7=C
;   SP=FFF  Flags(C N Z)=100  OUT(1): 9
;   instructions executed: 123
; ==========================================================================
; Remove Duplicates from Sorted Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x801
        LDM  R4, 0x800
        LDM  R3, 0xB
rd_l:   IADD R3, R3, 0x0
        JZ   rd_d
        LDD  R7, 0x0(R1)
        LDD  R6, 0x0(R4)
        CMP  R7, R6
        JZ   rd_sk
        INC  R4
        STD  R7, 0x0(R4)
rd_sk:  INC  R1
        IADD R3, R3, -0x1
        JMP  rd_l
rd_d:   IADD R5, R4, -0x7FF
        OUT  R5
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
0x00000000
0x00000001
0x00000002
0x00000003
0x00000004
0x00000004
0x00000005
0x00000005
0x00000007
0x0000000B
0x0000000B
0x0000000C
