; ==========================================================================
; Program 311: Move Zeroes
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=802  R2=4A  R3=0  R4=802  R5=802  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 52
; ==========================================================================
; Move Zeroes
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R5, 0x800
        LDM  R6, 0x2
mz_l:   LDD  R2, 0x0(R4)
        INT  1
        IADD R2, R2, 0x0
        JZ   mz_z
        STD  R2, 0x0(R5)
        INC  R5
mz_z:   INC  R4
        IADD R6, R6, -0x1
        JZ   mz_f
        JMP  mz_l
mz_f:   LDM  R1, 0x802
mz_fl:  CMP  R5, R1
        JZ   mz_d
        STD  R0, 0x0(R5)
        INC  R5
        INT  1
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
0x0000001D
0x0000004A
