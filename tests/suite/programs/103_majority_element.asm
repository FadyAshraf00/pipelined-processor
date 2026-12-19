; ==========================================================================
; Program 103: Majority Element
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=814  R2=0  R3=FFFFFFFD  R4=2  R5=0  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): FFFFFFFD
;   instructions executed: 250
; ==========================================================================
; Majority Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x14
        LDM  R3, 0x0
        LDM  R4, 0x0
mj_l:   LDD  R5, 0x0(R1)
        IADD R4, R4, 0x0
        JZ   mj_nc
        CMP  R5, R3
        NOP
        JZ   mj_sm
        IADD R4, R4, -0x1
        NOP
        JMP  mj_nx
mj_nc:  MOV  R3, R5
        LDM  R4, 0x1
        JMP  mj_nx
        NOP
mj_sm:  INC  R4
        NOP
mj_nx:  INC  R1
        IADD R2, R2, -0x1
        JZ   mj_d
        JMP  mj_l
        NOP
mj_d:   OUT  R3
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
0xFFFFFFFD
0xFFFFFFFD
0x00000002
0xFFFFFFFD
0xFFFFFFFD
0xFFFFFFFF
0x00000002
0x00000000
0xFFFFFFFD
0xFFFFFFFD
0xFFFFFFFD
0xFFFFFFF8
0xFFFFFFFD
0xFFFFFFFD
0xFFFFFFFD
0xFFFFFFF9
0xFFFFFFFD
0x00000007
0xFFFFFFFF
0x00000000
