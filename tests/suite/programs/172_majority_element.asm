; ==========================================================================
; Program 172: Majority Element
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFFA  R2=813  R3=0  R4=FFFFFFFA  R5=0  R6=0  R7=5
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFFFA
;   instructions executed: 202
; ==========================================================================
; Majority Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        LDM  R5, 0x13
        LDM  R1, 0x0
        LDM  R7, 0x0
mj_l:   LDD  R4, 0x0(R2)
        IADD R7, R7, 0x0
        JZ   mj_nc
        CMP  R4, R1
        JZ   mj_sm
        IADD R7, R7, -0x1
        JMP  mj_nx
mj_nc:  MOV  R1, R4
        LDM  R7, 0x1
        JMP  mj_nx
mj_sm:  INC  R7
mj_nx:  INC  R2
        IADD R5, R5, -0x1
        JZ   mj_d
        JMP  mj_l
mj_d:   OUT  R1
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
0x00000008
0xFFFFFFF9
0xFFFFFFFA
0x00000007
0xFFFFFFFA
0x00000008
0x00000003
0xFFFFFFFA
0xFFFFFFFA
0xFFFFFFFA
0xFFFFFFFA
0xFFFFFFFA
0xFFFFFFFA
0xFFFFFFFA
0x00000007
0xFFFFFFFF
0xFFFFFFFA
0x00000007
0xFFFFFFFA
