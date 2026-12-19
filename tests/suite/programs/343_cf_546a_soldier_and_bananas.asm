; ==========================================================================
; Program 343: CF 546A Soldier and Bananas
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=986  R2=3E04  R3=347E  R4=0  R5=1  R6=0  R7=5E80
;   SP=FFF  Flags(C N Z)=000  OUT(1): 347E
;   instructions executed: 140
; ==========================================================================
; CF 546A Soldier and Bananas
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x1B
        IADD R4, R7, 0x1
        CALL mul
        INT  1
        SHR  R2, 0x1
        MOV  R7, R2
        LDM  R4, 0x2A
        CALL mul
        LDM  R1, 0x986
        SUB  R3, R2, R1
        INT  1
        JN   bn_z
        INT  1
        JMP  bn_o
bn_z:   LDM  R3, 0x0
bn_o:   OUT  R3
        HLT

mul:    LDM  R2, 0x0
mul_l:  LDM  R5, 0x1
        AND  R5, R4, R5
        JZ   mul_s
        ADD  R2, R2, R7
mul_s:  SHL  R7, 0x1
        SHR  R4, 0x1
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

