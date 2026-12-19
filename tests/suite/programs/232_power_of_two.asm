; ==========================================================================
; Program 232: Power of Two
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=2  R3=3  R4=2  R5=0  R6=80C  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(12): 1 0 0 1 0 0 1 0 1 1 0 0
;   instructions executed: 258
; ==========================================================================
; Power of Two
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        NOP
        NOP
        LDM  R5, 0xC
p2_l:   LDD  R3, 0x0(R6)
        NOP
        NOP
        IADD R3, R3, 0x0
        JZ   p2_no
        IADD R2, R3, -0x1
        AND  R4, R3, R2
        NOP
        JZ   p2_y
p2_no:  LDM  R7, 0x0
        JMP  p2_o
        NOP
        NOP
p2_y:   LDM  R7, 0x1
        NOP
p2_o:   OUT  R7
        NOP
        INC  R6
        NOP
        NOP
        NOP
        IADD R5, R5, -0x1
        JZ   p2_d
        NOP
        NOP
        JMP  p2_l
        NOP
        NOP
p2_d:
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
0x00000001
0x00000000
0x00000000
0x00000010
0xA2B7AD27
0xE9A24F82
0x00000001
0x4C2D3672
0x00001000
0x00002000
0x00000003
0x00000003
