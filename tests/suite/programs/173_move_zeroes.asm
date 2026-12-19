; ==========================================================================
; Program 173: Move Zeroes
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80B  R2=0  R3=80B  R4=80B  R5=0  R6=0  R7=FFFFFFCE
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 117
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
        LDM  R3, 0x800
        LDM  R6, 0xB
mz_l:   LDD  R7, 0x0(R4)
        IADD R7, R7, 0x0
        JZ   mz_z
        STD  R7, 0x0(R3)
        INC  R3
mz_z:   INC  R4
        IADD R6, R6, -0x1
        JZ   mz_f
        JMP  mz_l
mz_f:   LDM  R1, 0x80B
mz_fl:  CMP  R3, R1
        JZ   mz_d
        STD  R0, 0x0(R3)
        INC  R3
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
0x00000000
0xFFFFFFDF
0x00000000
0x00000058
0x00000005
0x00000000
0x00000052
0xFFFFFFB1
0x00000000
0x00000038
0xFFFFFFCE
