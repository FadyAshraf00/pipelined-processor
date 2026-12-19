; ==========================================================================
; Program 256: Missing Number
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=88  R3=0  R4=8  R5=1  R6=87  R7=810
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1
;   instructions executed: 275
; ==========================================================================
; Missing Number
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x800
        NOP
        NOP
        LDM  R3, 0x10
        NOP
        NOP
        NOP
        LDM  R6, 0x0
mi_l:   LDD  R4, 0x0(R7)
        ADD  R6, R6, R4
        NOP
        NOP
        INC  R7
        IADD R3, R3, -0x1
        NOP
        NOP
        JZ   mi_e
        JMP  mi_l
mi_e:   LDM  R1, 0x10
        NOP
        NOP
        LDM  R2, 0x0
        NOP
        NOP
mi_s:   ADD  R2, R2, R1
        IADD R1, R1, -0x1
        NOP
        NOP
        JZ   mi_d
        JMP  mi_s
        NOP
mi_d:   SUB  R5, R2, R6
        NOP
        OUT  R5
        NOP
        NOP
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
0x0000000A
0x0000000E
0x00000003
0x00000007
0x00000005
0x00000009
0x00000002
0x0000000B
0x0000000D
0x00000010
0x00000004
0x00000006
0x0000000F
0x0000000C
0x00000000
0x00000008
