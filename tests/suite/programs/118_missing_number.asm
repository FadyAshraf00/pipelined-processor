; ==========================================================================
; Program 118: Missing Number
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=813  R2=0  R3=AC  R4=D  R5=0  R6=BE  R7=12
;   SP=FFF  Flags(C N Z)=000  OUT(1): 12
;   instructions executed: 252
; ==========================================================================
; Missing Number
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x13
        LDM  R3, 0x0
mi_l:   LDD  R4, 0x0(R1)
        ADD  R3, R3, R4
        NOP
        INC  R1
        IADD R2, R2, -0x1
        JZ   mi_e
        NOP
        JMP  mi_l
mi_e:   LDM  R5, 0x13
        LDM  R6, 0x0
mi_s:   ADD  R6, R6, R5
        NOP
        IADD R5, R5, -0x1
        JZ   mi_d
        JMP  mi_s
mi_d:   SUB  R7, R6, R3
        OUT  R7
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
0x00000008
0x00000004
0x00000002
0x0000000C
0x00000000
0x00000005
0x00000009
0x00000003
0x00000001
0x00000006
0x00000013
0x00000011
0x0000000F
0x0000000E
0x00000007
0x0000000B
0x0000000A
0x00000010
0x0000000D
