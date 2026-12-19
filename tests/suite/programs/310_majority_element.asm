; ==========================================================================
; Program 310: Majority Element
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5  R2=5  R3=0  R4=0  R5=808  R6=0  R7=2
;   SP=FFF  Flags(C N Z)=100  OUT(1): 5
;   instructions executed: 324
; ==========================================================================
; Majority Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        INT  1
        LDM  R4, 0x8
        LDM  R2, 0x0
        LDM  R7, 0x0
mj_l:   LDD  R1, 0x0(R5)
        INT  1
        IADD R7, R7, 0x0
        JZ   mj_nc
        CMP  R1, R2
        JZ   mj_sm
        IADD R7, R7, -0x1
        INT  0
        JMP  mj_nx
mj_nc:  MOV  R2, R1
        LDM  R7, 0x1
        JMP  mj_nx
mj_sm:  INC  R7
mj_nx:  INC  R5
        IADD R4, R4, -0x1
        JZ   mj_d
        INT  0
        JMP  mj_l
mj_d:   OUT  R2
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
0x00000005
0xFFFFFFFF
0xFFFFFFF9
0x00000005
0xFFFFFFFC
0x00000005
0x00000005
0x00000005
