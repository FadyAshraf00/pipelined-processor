; ==========================================================================
; Program 241: Majority Element
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=0  R3=FFFFFFFC  R4=803  R5=0  R6=FFFFFFFC  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFFFC
;   instructions executed: 59
; ==========================================================================
; Majority Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        NOP
        NOP
        NOP
        LDM  R2, 0x3
        NOP
        NOP
        LDM  R3, 0x0
        LDM  R1, 0x0
mj_l:   LDD  R6, 0x0(R4)
        IADD R1, R1, 0x0
        JZ   mj_nc
        CMP  R6, R3
        JZ   mj_sm
        IADD R1, R1, -0x1
        JMP  mj_nx
mj_nc:  MOV  R3, R6
        LDM  R1, 0x1
        NOP
        JMP  mj_nx
        NOP
        NOP
        NOP
mj_sm:  INC  R1
        NOP
        NOP
mj_nx:  INC  R4
        NOP
        NOP
        NOP
        IADD R2, R2, -0x1
        NOP
        JZ   mj_d
        NOP
        JMP  mj_l
        NOP
        NOP
mj_d:   OUT  R3
        NOP
        NOP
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
0xFFFFFFFE
0xFFFFFFFC
0xFFFFFFFC
