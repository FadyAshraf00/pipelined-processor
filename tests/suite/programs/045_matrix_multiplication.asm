; ==========================================================================
; Program 045: Matrix Multiplication
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8  R2=0  R3=8  R4=1  R5=7  R6=3  R7=3
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 2722
; ==========================================================================
; Matrix Multiplication
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x0
        STD  R6, 0xC20(R0)
mm_i:   LDD  R6, 0xC20(R0)
        LDM  R7, 0x3
        CMP  R6, R7
        JZ   mm_dn
        LDM  R6, 0x0
        STD  R6, 0xC21(R0)
mm_j:   LDD  R6, 0xC21(R0)
        LDM  R7, 0x3
        CMP  R6, R7
        JZ   mm_ni
        LDM  R6, 0x0
        STD  R6, 0xC22(R0)
        STD  R6, 0xC23(R0)
mm_k:   LDD  R6, 0xC22(R0)
        LDM  R7, 0x3
        CMP  R6, R7
        JZ   mm_sj
        LDD  R1, 0xC20(R0)
        LDM  R2, 0x3
        CALL mul
        LDD  R6, 0xC22(R0)
        ADD  R3, R3, R6
        LDD  R5, 0x800(R3)
        LDD  R1, 0xC22(R0)
        LDM  R2, 0x3
        CALL mul
        LDD  R6, 0xC21(R0)
        ADD  R3, R3, R6
        LDD  R2, 0x840(R3)
        MOV  R1, R5
        CALL mul
        LDD  R6, 0xC23(R0)
        ADD  R6, R6, R3
        STD  R6, 0xC23(R0)
        LDD  R6, 0xC22(R0)
        INC  R6
        STD  R6, 0xC22(R0)
        JMP  mm_k
mm_sj:  LDD  R1, 0xC20(R0)
        LDM  R2, 0x3
        CALL mul
        LDD  R6, 0xC21(R0)
        ADD  R3, R3, R6
        LDD  R6, 0xC23(R0)
        STD  R6, 0x880(R3)
        LDD  R6, 0xC21(R0)
        INC  R6
        STD  R6, 0xC21(R0)
        JMP  mm_j
mm_ni:  LDD  R6, 0xC20(R0)
        INC  R6
        STD  R6, 0xC20(R0)
        JMP  mm_i
mm_dn:
        HLT

mul:    LDM  R3, 0x0
mul_l:  LDM  R4, 0x1
        AND  R4, R2, R4
        JZ   mul_s
        ADD  R3, R3, R1
mul_s:  SHL  R1, 0x1
        SHR  R2, 0x1
        JZ   mul_d
        JMP  mul_l
mul_d:  RET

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
0x00000003
0x00000005
0x00000000
0x00000008
0x00000008
0x00000013
0x00000004
0x00000007
.ORG 840
0x0000000C
0x00000014
0x0000000B
0x00000003
0x00000011
0x0000000C
0x00000006
0x00000004
0x00000001
