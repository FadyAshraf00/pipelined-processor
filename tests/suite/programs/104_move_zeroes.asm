; ==========================================================================
; Program 104: Move Zeroes
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=807  R2=807  R3=0  R4=0  R5=807  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 115
; ==========================================================================
; Move Zeroes
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        NOP
        LDM  R2, 0x800
        NOP
        LDM  R3, 0x7
mz_l:   LDD  R4, 0x0(R1)
        IADD R4, R4, 0x0
        NOP
        JZ   mz_z
        STD  R4, 0x0(R2)
        INC  R2
        NOP
mz_z:   INC  R1
        NOP
        IADD R3, R3, -0x1
        NOP
        JZ   mz_f
        JMP  mz_l
mz_f:   LDM  R5, 0x807
mz_fl:  CMP  R2, R5
        JZ   mz_d
        STD  R0, 0x0(R2)
        NOP
        INC  R2
        NOP
        JMP  mz_fl
mz_d:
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
0x0000002B
0x0000003A
0x00000000
0xFFFFFFE7
0x00000000
0x00000000
0x00000000
