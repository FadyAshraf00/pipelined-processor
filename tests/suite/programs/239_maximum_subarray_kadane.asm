; ==========================================================================
; Program 239: Maximum Subarray (Kadane)
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=3E  R3=5  R4=FFFFFFFC  R5=39  R6=5  R7=813
;   SP=FFF  Flags(C N Z)=100  OUT(1): 3E
;   instructions executed: 457
; ==========================================================================
; Maximum Subarray (Kadane)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x800
        LDM  R1, 0x14
        LDD  R2, 0x0(R7)
        NOP
        MOV  R6, R2
kd_l:   IADD R1, R1, -0x1
        NOP
        JZ   kd_d
        INC  R7
        LDD  R4, 0x0(R7)
        NOP
        ADD  R3, R6, R4
        IADD R5, R6, 0x0
        NOP
        NOP
        NOP
        JN   kd_tx
        MOV  R6, R3
        NOP
        NOP
        NOP
        JMP  kd_b
        NOP
kd_tx:  MOV  R6, R4
        NOP
        NOP
        NOP
kd_b:   SUB  R5, R2, R6
        NOP
        NOP
        NOP
        JN   kd_nb
        JMP  kd_l
kd_nb:  MOV  R2, R6
        NOP
        NOP
        NOP
        JMP  kd_l
        NOP
        NOP
kd_d:   OUT  R2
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
0x00000025
0xFFFFFFE7
0x0000001C
0xFFFFFFE7
0x00000014
0xFFFFFFE5
0xFFFFFFF0
0x00000032
0xFFFFFFDF
0x00000012
0xFFFFFFE3
0x00000017
0x00000021
0xFFFFFFD6
0x0000000F
0xFFFFFFEA
0x00000007
0xFFFFFFE8
0x00000009
0xFFFFFFFC
