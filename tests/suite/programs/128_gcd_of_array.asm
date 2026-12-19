; ==========================================================================
; Program 128: GCD of Array
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=12  R2=12  R3=0  R4=0  R5=0  R6=802  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): 12
;   instructions executed: 55
; ==========================================================================
; GCD of Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        NOP
        LDM  R7, 0x3
        NOP
        LDD  R1, 0x0(R6)
ga_l:   IADD R7, R7, -0x1
        JZ   ga_d
        INC  R6
        LDD  R2, 0x0(R6)
ga_g:   CMP  R1, R2
        NOP
        JZ   ga_l
        JC   ga_lt
        SUB  R1, R1, R2
        JMP  ga_g
ga_lt:  SUB  R2, R2, R1
        NOP
        JMP  ga_g
ga_d:   OUT  R1
        NOP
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
0x0000005A
0x0000006C
0x00000012
