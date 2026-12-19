; ==========================================================================
; Program 274: CF 546A Soldier and Bananas
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=6680  R2=0  R3=5014  R4=6C4  R5=1  R6=4950  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 4950
;   instructions executed: 213
; ==========================================================================
; CF 546A Soldier and Bananas
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x28
        NOP
        NOP
        IADD R2, R1, 0x1
        CALL mul
        SHR  R3, 0x1
        NOP
        NOP
        NOP
        MOV  R1, R3
        NOP
        NOP
        NOP
        LDM  R2, 0x19
        CALL mul
        LDM  R4, 0x6C4
        NOP
        NOP
        SUB  R6, R3, R4
        JN   bn_z
        JMP  bn_o
bn_z:   LDM  R6, 0x0
bn_o:   OUT  R6
        HLT

mul:    LDM  R3, 0x0
        NOP
        NOP
mul_l:  LDM  R5, 0x1
        AND  R5, R2, R5
        NOP
        NOP
        NOP
        JZ   mul_s
        NOP
        ADD  R3, R3, R1
mul_s:  SHL  R1, 0x1
        NOP
        NOP
        SHR  R2, 0x1
        NOP
        NOP
        JZ   mul_d
        NOP
        NOP
        JMP  mul_l
        NOP
        NOP
mul_d:  RET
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

