; ==========================================================================
; Program 067: CF 546A Soldier and Bananas
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=AF8  R2=0  R3=57C  R4=1  R5=4D4  R6=A8  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): A8
;   instructions executed: 76
; ==========================================================================
; CF 546A Soldier and Bananas
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x1A
        IADD R2, R1, 0x1
        CALL mul
        SHR  R3, 0x1
        MOV  R1, R3
        LDM  R2, 0x4
        CALL mul
        LDM  R5, 0x4D4
        SUB  R6, R3, R5
        JN   bn_z
        JMP  bn_o
bn_z:   LDM  R6, 0x0
bn_o:   OUT  R6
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

