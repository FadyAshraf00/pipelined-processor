; ==========================================================================
; Program 187: Missing Number
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=A  R3=F  R4=2  R5=5  R6=805  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 5
;   instructions executed: 56
; ==========================================================================
; Missing Number
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R1, 0x5
        LDM  R2, 0x0
mi_l:   LDD  R4, 0x0(R6)
        ADD  R2, R2, R4
        INC  R6
        IADD R1, R1, -0x1
        JZ   mi_e
        JMP  mi_l
mi_e:   LDM  R7, 0x5
        LDM  R3, 0x0
mi_s:   ADD  R3, R3, R7
        IADD R7, R7, -0x1
        JZ   mi_d
        JMP  mi_s
mi_d:   SUB  R5, R3, R2
        OUT  R5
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
0x00000003
0x00000001
0x00000004
0x00000000
0x00000002
