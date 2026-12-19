; ==========================================================================
; Program 101: Maximum Subarray (Kadane)
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=816  R2=0  R3=F6  R4=63  R5=FFFFFFEF  R6=63  R7=93
;   SP=FFF  Flags(C N Z)=100  OUT(1): F6
;   instructions executed: 337
; ==========================================================================
; Maximum Subarray (Kadane)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        NOP
        LDM  R2, 0x17
        NOP
        LDD  R3, 0x0(R1)
        MOV  R4, R3
kd_l:   IADD R2, R2, -0x1
        JZ   kd_d
        INC  R1
        NOP
        LDD  R5, 0x0(R1)
        ADD  R6, R4, R5
        NOP
        IADD R7, R4, 0x0
        JN   kd_tx
        MOV  R4, R6
        JMP  kd_b
kd_tx:  MOV  R4, R5
kd_b:   SUB  R7, R3, R4
        JN   kd_nb
        NOP
        JMP  kd_l
kd_nb:  MOV  R3, R4
        JMP  kd_l
kd_d:   OUT  R3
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
0x00000015
0xFFFFFFE4
0xFFFFFFF0
0xFFFFFFDC
0x00000031
0x0000002B
0x00000021
0xFFFFFFEE
0x00000030
0xFFFFFFF1
0x00000025
0xFFFFFFF0
0x00000027
0x0000002E
0xFFFFFFEB
0xFFFFFFE6
0xFFFFFFE9
0x00000008
0xFFFFFFE3
0xFFFFFFDE
0xFFFFFFF4
0x00000007
0xFFFFFFEF
