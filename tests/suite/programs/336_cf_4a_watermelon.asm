; ==========================================================================
; Program 336: CF 4A Watermelon
; Family: algorithm   variant: v4
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=80A  R2=0  R3=2  R4=3E  R5=1  R6=0  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(10): 0 1 1 1 1 1 1 1 0 1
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

        LDM  R1, 0x800
        LDM  R7, 0xA
        LDM  R3, 0x2
wm_l:   LDD  R4, 0x0(R1)
        LDM  R2, 0x1
        AND  R2, R4, R2
        JZ   wm_ev
        JMP  wm_no
wm_ev:  CMP  R3, R4
        JC   wm_y
        INT  0
wm_no:  LDM  R5, 0x0
        JMP  wm_o
wm_y:   LDM  R5, 0x1
wm_o:   OUT  R5
        INC  R1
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
0x00000003
0x00000030
0x0000004E
0x0000001E
0x0000005C
0x00000030
0x00000030
0x00000036
0x0000002B
0x0000003E
