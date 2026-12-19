; ==========================================================================
; Program 307: Running Sum of Array
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=809  R3=4  R4=0  R5=0  R6=9F  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 9F
;   instructions executed: 189
; ==========================================================================
; Running Sum of Array
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R2, 0x800
        INT  0
        LDM  R4, 0x9
        LDD  R6, 0x0(R2)
ps_l:   IADD R4, R4, 0x0
        JZ   ps_d
        INT  0
        INC  R2
        LDD  R3, 0x0(R2)
        ADD  R6, R6, R3
        STD  R6, 0x0(R2)
        IADD R4, R4, -0x1
        JMP  ps_l
ps_d:   OUT  R6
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
0x00000012
0x00000007
0x00000037
0xFFFFFFA1
0x00000011
0x0000005B
0xFFFFFFFF
0xFFFFFFE4
0x0000005B
0x00000004
