; ==========================================================================
; Program 170: Maximum Subarray (Kadane)
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=817  R3=82  R4=82  R5=AC  R6=FFFFFFD6  R7=2A
;   SP=FFF  Flags(C N Z)=100  OUT(1): AC
;   instructions executed: 287
; ==========================================================================
; Maximum Subarray (Kadane)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        LDM  R1, 0x18
        LDD  R5, 0x0(R2)
        MOV  R4, R5
kd_l:   IADD R1, R1, -0x1
        JZ   kd_d
        INC  R2
        LDD  R6, 0x0(R2)
        ADD  R3, R4, R6
        IADD R7, R4, 0x0
        JN   kd_tx
        MOV  R4, R3
        JMP  kd_b
kd_tx:  MOV  R4, R6
kd_b:   SUB  R7, R5, R4
        JN   kd_nb
        JMP  kd_l
kd_nb:  MOV  R5, R4
        JMP  kd_l
kd_d:   OUT  R5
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
0xFFFFFFE0
0x0000002B
0x00000000
0xFFFFFFCF
0x00000012
0xFFFFFFCE
0x00000005
0x00000026
0xFFFFFFF1
0xFFFFFFCF
0xFFFFFFF6
0x0000002C
0x00000028
0x00000014
0xFFFFFFDD
0x00000005
0x00000008
0xFFFFFFF4
0x00000018
0x00000029
0x00000010
0x0000000A
0x0000000B
0xFFFFFFD6
