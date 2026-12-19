; ==========================================================================
; Program 353: Reverse Array
; Family: algorithm   variant: v5
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=27C  R2=1B  R3=0  R4=802  R5=802  R6=FFFFFCBB  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): FFFFFCBB
;   instructions executed: 158
; ==========================================================================
; Reverse Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R4, 0x800
        LDM  R5, 0x804
        NOP
        NOP
rv_l:   SUB  R3, R5, R4
        NOP
        NOP
        JN   rv_d
        INT  0
        NOP
        NOP
        INT  0
        JZ   rv_d
        LDD  R1, 0x0(R4)
        LDD  R2, 0x0(R5)
        NOP
        INT  0
        SWAP R1, R2
        STD  R1, 0x0(R4)
        NOP
        NOP
        NOP
        STD  R2, 0x0(R5)
        NOP
        INC  R4
        IADD R5, R5, -0x1
        JMP  rv_l
        NOP
        NOP
rv_d:   LDD  R6, 0x800(R0)
        OUT  R6
        NOP
        INT  1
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
0xFFFFFEF2
0x0000001B
0xFFFFFF2D
0x0000027C
0xFFFFFCBB
