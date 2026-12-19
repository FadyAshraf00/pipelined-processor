; ==========================================================================
; Program 248: Coin Change II (ways)
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=20  R2=0  R3=12  R4=12  R5=804  R6=1F  R7=1F
;   SP=FFF  Flags(C N Z)=100  OUT(1): 12
;   instructions executed: 2094
; ==========================================================================
; Coin Change II (ways)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R7, 0x1
        STD  R7, 0x900(R0)
        LDM  R5, 0x800
        LDM  R2, 0x4
cc_c:   LDD  R4, 0x0(R5)
        NOP
        MOV  R1, R4
        NOP
        NOP
        NOP
cc_a:   LDM  R6, 0x1F
        NOP
        NOP
        CMP  R6, R1
        NOP
        NOP
        JC   cc_nc
        NOP
        NOP
        NOP
        SUB  R3, R1, R4
        NOP
        LDD  R6, 0x900(R3)
        LDD  R3, 0x900(R1)
        ADD  R3, R3, R6
        NOP
        NOP
        NOP
        STD  R3, 0x900(R1)
        NOP
        INC  R1
        JMP  cc_a
        NOP
        NOP
cc_nc:  INC  R5
        NOP
        NOP
        IADD R2, R2, -0x1
        NOP
        NOP
        JZ   cc_d
        JMP  cc_c
cc_d:   LDM  R7, 0x1F
        NOP
        LDD  R4, 0x900(R7)
        OUT  R4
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
0x00000002
0x00000003
0x00000007
0x00000019
