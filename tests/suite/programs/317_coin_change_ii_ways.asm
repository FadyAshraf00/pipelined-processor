; ==========================================================================
; Program 317: Coin Change II (ways)
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=1E  R2=1E  R3=B  R4=1F  R5=B  R6=804  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(1): B
;   instructions executed: 904
; ==========================================================================
; Coin Change II (ways)
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x1
        STD  R1, 0x900(R0)
        LDM  R6, 0x800
        LDM  R7, 0x4
cc_c:   LDD  R3, 0x0(R6)
        MOV  R4, R3
cc_a:   LDM  R2, 0x1E
        CMP  R2, R4
        JC   cc_nc
        SUB  R5, R4, R3
        LDD  R2, 0x900(R5)
        LDD  R5, 0x900(R4)
        ADD  R5, R5, R2
        STD  R5, 0x900(R4)
        INC  R4
        JMP  cc_a
cc_nc:  INC  R6
        IADD R7, R7, -0x1
        JZ   cc_d
        JMP  cc_c
cc_d:   LDM  R1, 0x1E
        INT  0
        LDD  R3, 0x900(R1)
        OUT  R3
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
0x00000005
0x00000007
0x00000019
