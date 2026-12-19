; ==========================================================================
; Program 060: CF 4A Watermelon
; Family: algorithm   variant: v0
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=4E  R2=0  R3=1  R4=0  R5=2  R6=80A  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(10): 1 1 0 0 0 0 1 1 0 1
;   instructions executed: 123
; ==========================================================================
; CF 4A Watermelon
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R7, 0xA
        LDM  R5, 0x2
wm_l:   LDD  R1, 0x0(R6)
        LDM  R2, 0x1
        AND  R2, R1, R2
        JZ   wm_ev
        JMP  wm_no
wm_ev:  CMP  R5, R1
        JC   wm_y
wm_no:  LDM  R3, 0x0
        JMP  wm_o
wm_y:   LDM  R3, 0x1
wm_o:   OUT  R3
        INC  R6
        IADD R7, R7, -0x1
        JZ   wm_d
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
0x00000038
0x00000046
0x00000011
0x00000037
0x0000002B
0x0000001D
0x00000048
0x00000058
0x0000000D
0x0000004E
