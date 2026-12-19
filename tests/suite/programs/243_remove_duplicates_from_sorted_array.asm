; ==========================================================================
; Program 243: Remove Duplicates from Sorted Array
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=2  R2=802  R3=0  R4=0  R5=2  R6=7  R7=801
;   SP=FFF  Flags(C N Z)=100  OUT(1): 2
;   instructions executed: 40
; ==========================================================================
; Remove Duplicates from Sorted Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x801
        NOP
        NOP
        NOP
        LDM  R7, 0x800
        NOP
        NOP
        NOP
        LDM  R4, 0x1
        NOP
        NOP
        NOP
rd_l:   IADD R4, R4, 0x0
        JZ   rd_d
        NOP
        NOP
        NOP
        LDD  R6, 0x0(R2)
        NOP
        NOP
        LDD  R5, 0x0(R7)
        CMP  R6, R5
        NOP
        JZ   rd_sk
        INC  R7
        STD  R6, 0x0(R7)
rd_sk:  INC  R2
        NOP
        NOP
        NOP
        IADD R4, R4, -0x1
        NOP
        JMP  rd_l
rd_d:   IADD R1, R7, -0x7FF
        NOP
        NOP
        OUT  R1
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
0x00000002
0x00000007
