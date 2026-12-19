; ==========================================================================
; Program 252: Matrix Multiplication
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=8  R2=8  R3=A  R4=1  R5=0  R6=3  R7=3
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 5692
; ==========================================================================
; Matrix Multiplication
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x0
        NOP
        STD  R7, 0xC20(R0)
mm_i:   LDD  R7, 0xC20(R0)
        NOP
        LDM  R6, 0x3
        NOP
        NOP
        NOP
        CMP  R7, R6
        NOP
        JZ   mm_dn
        LDM  R7, 0x0
        NOP
        NOP
        NOP
        STD  R7, 0xC21(R0)
        NOP
        NOP
        NOP
mm_j:   LDD  R7, 0xC21(R0)
        NOP
        NOP
        NOP
        LDM  R6, 0x3
        NOP
        NOP
        CMP  R7, R6
        JZ   mm_ni
        NOP
        NOP
        LDM  R7, 0x0
        NOP
        NOP
        NOP
        STD  R7, 0xC22(R0)
        NOP
        STD  R7, 0xC23(R0)
        NOP
        NOP
        NOP
mm_k:   LDD  R7, 0xC22(R0)
        LDM  R6, 0x3
        CMP  R7, R6
        JZ   mm_sj
        NOP
        LDD  R2, 0xC20(R0)
        NOP
        LDM  R5, 0x3
        CALL mul
        NOP
        LDD  R7, 0xC22(R0)
        NOP
        NOP
        NOP
        ADD  R1, R1, R7
        NOP
        LDD  R3, 0x800(R1)
        LDD  R2, 0xC22(R0)
        LDM  R5, 0x3
        CALL mul
        NOP
        LDD  R7, 0xC21(R0)
        ADD  R1, R1, R7
        NOP
        LDD  R5, 0x840(R1)
        NOP
        NOP
        NOP
        MOV  R2, R3
        NOP
        CALL mul
        LDD  R7, 0xC23(R0)
        ADD  R7, R7, R1
        STD  R7, 0xC23(R0)
        LDD  R7, 0xC22(R0)
        NOP
        INC  R7
        NOP
        NOP
        STD  R7, 0xC22(R0)
        NOP
        NOP
        NOP
        JMP  mm_k
mm_sj:  LDD  R2, 0xC20(R0)
        NOP
        NOP
        LDM  R5, 0x3
        CALL mul
        NOP
        NOP
        NOP
        LDD  R7, 0xC21(R0)
        NOP
        NOP
        ADD  R1, R1, R7
        NOP
        LDD  R7, 0xC23(R0)
        NOP
        STD  R7, 0x880(R1)
        NOP
        NOP
        NOP
        LDD  R7, 0xC21(R0)
        NOP
        NOP
        NOP
        INC  R7
        STD  R7, 0xC21(R0)
        JMP  mm_j
        NOP
        NOP
mm_ni:  LDD  R7, 0xC20(R0)
        INC  R7
        NOP
        NOP
        STD  R7, 0xC20(R0)
        NOP
        NOP
        NOP
        JMP  mm_i
        NOP
mm_dn:
        HLT

mul:    LDM  R1, 0x0
mul_l:  LDM  R4, 0x1
        NOP
        NOP
        AND  R4, R5, R4
        NOP
        NOP
        NOP
        JZ   mul_s
        NOP
        ADD  R1, R1, R2
mul_s:  SHL  R2, 0x1
        SHR  R5, 0x1
        NOP
        NOP
        JZ   mul_d
        NOP
        JMP  mul_l
mul_d:  RET
        NOP
        NOP
        NOP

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
0x00000013
0x00000008
0x00000005
0x0000000C
0x0000000C
0x00000001
0x00000001
0x0000000E
0x0000000A
.ORG 840
0x0000000F
0x00000006
0x00000008
0x00000008
0x00000009
0x00000010
0x00000012
0x0000000F
0x0000000D
