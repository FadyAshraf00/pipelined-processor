; ==========================================================================
; Program 321: Matrix Multiplication
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1  R2=0  R3=1  R4=8  R5=1  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 155
; ==========================================================================
; Matrix Multiplication
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R3, 0x0
        STD  R3, 0xC20(R0)
mm_i:   LDD  R3, 0xC20(R0)
        LDM  R1, 0x1
        CMP  R3, R1
        JZ   mm_dn
        LDM  R3, 0x0
        STD  R3, 0xC21(R0)
mm_j:   LDD  R3, 0xC21(R0)
        LDM  R1, 0x1
        CMP  R3, R1
        JZ   mm_ni
        LDM  R3, 0x0
        INT  1
        STD  R3, 0xC22(R0)
        STD  R3, 0xC23(R0)
mm_k:   LDD  R3, 0xC22(R0)
        LDM  R1, 0x1
        CMP  R3, R1
        JZ   mm_sj
        LDD  R6, 0xC20(R0)
        LDM  R2, 0x1
        CALL mul
        LDD  R3, 0xC22(R0)
        ADD  R7, R7, R3
        LDD  R4, 0x800(R7)
        LDD  R6, 0xC22(R0)
        LDM  R2, 0x1
        CALL mul
        LDD  R3, 0xC21(R0)
        ADD  R7, R7, R3
        LDD  R2, 0x840(R7)
        MOV  R6, R4
        CALL mul
        LDD  R3, 0xC23(R0)
        INT  0
        ADD  R3, R3, R7
        STD  R3, 0xC23(R0)
        LDD  R3, 0xC22(R0)
        INC  R3
        STD  R3, 0xC22(R0)
        JMP  mm_k
mm_sj:  LDD  R6, 0xC20(R0)
        LDM  R2, 0x1
        CALL mul
        LDD  R3, 0xC21(R0)
        ADD  R7, R7, R3
        LDD  R3, 0xC23(R0)
        STD  R3, 0x880(R7)
        INT  0
        LDD  R3, 0xC21(R0)
        INC  R3
        STD  R3, 0xC21(R0)
        JMP  mm_j
mm_ni:  LDD  R3, 0xC20(R0)
        INC  R3
        STD  R3, 0xC20(R0)
        JMP  mm_i
mm_dn:
        HLT

mul:    LDM  R7, 0x0
mul_l:  LDM  R5, 0x1
        AND  R5, R2, R5
        JZ   mul_s
        ADD  R7, R7, R6
mul_s:  SHL  R6, 0x1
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
0x00000008
.ORG 840
0x00000005
