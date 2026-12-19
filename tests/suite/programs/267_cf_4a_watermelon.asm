; ==========================================================================
; Program 267: CF 4A Watermelon
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=0  R3=0  R4=1  R5=809  R6=2  R7=46
;   SP=FFF  Flags(C N Z)=100  OUT(9): 1 1 1 1 1 0 0 0 1
;   instructions executed: 178
; ==========================================================================
; CF 4A Watermelon
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        NOP
        NOP
        LDM  R1, 0x9
        NOP
        LDM  R6, 0x2
wm_l:   LDD  R7, 0x0(R5)
        LDM  R2, 0x1
        AND  R2, R7, R2
        JZ   wm_ev
        NOP
        NOP
        JMP  wm_no
        NOP
wm_ev:  CMP  R6, R7
        JC   wm_y
        NOP
wm_no:  LDM  R4, 0x0
        NOP
        JMP  wm_o
wm_y:   LDM  R4, 0x1
        NOP
        NOP
wm_o:   OUT  R4
        INC  R5
        IADD R1, R1, -0x1
        NOP
        NOP
        NOP
        JZ   wm_d
        NOP
        NOP
        JMP  wm_l
wm_d:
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
0x00000016
0x0000003A
0x00000054
0x0000005E
0x00000052
0x0000001F
0x00000059
0x00000061
0x00000046
