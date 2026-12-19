; ==========================================================================
; Program 308: Maximum Subarray (Kadane)
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=54  R2=32  R3=0  R4=32  R5=813  R6=22  R7=2E
;   SP=FFF  Flags(C N Z)=100  OUT(1): 54
;   instructions executed: 647
; ==========================================================================
; Maximum Subarray (Kadane)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R3, 0x14
        LDD  R1, 0x0(R5)
        MOV  R4, R1
kd_l:   IADD R3, R3, -0x1
        JZ   kd_d
        INC  R5
        LDD  R7, 0x0(R5)
        INT  0
        ADD  R2, R4, R7
        IADD R6, R4, 0x0
        JN   kd_tx
        MOV  R4, R2
        JMP  kd_b
kd_tx:  MOV  R4, R7
kd_b:   SUB  R6, R1, R4
        INT  0
        JN   kd_nb
        JMP  kd_l
kd_nb:  MOV  R1, R4
        JMP  kd_l
kd_d:   OUT  R1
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
0x00000022
0xFFFFFFD7
0xFFFFFFF0
0xFFFFFFDA
0xFFFFFFD9
0x0000002F
0xFFFFFFF5
0x00000030
0xFFFFFFEC
0xFFFFFFDD
0xFFFFFFEF
0xFFFFFFF8
0xFFFFFFF4
0xFFFFFFEA
0xFFFFFFE6
0x00000011
0xFFFFFFD0
0xFFFFFFEF
0x00000004
0x0000002E
