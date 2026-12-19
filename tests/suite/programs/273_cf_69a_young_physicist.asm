; ==========================================================================
; Program 273: CF 69A Young Physicist
; Family: algorithm   variant: v3
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=818  R2=0  R3=0  R4=1  R5=0  R6=FFFFFFE6  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 1
;   instructions executed: 147
; ==========================================================================
; CF 69A Young Physicist
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        NOP
        NOP
        NOP
        LDM  R2, 0x8
        LDM  R3, 0x0
        NOP
        NOP
        NOP
        LDM  R7, 0x0
        NOP
        NOP
        NOP
        LDM  R5, 0x0
yp_l:   LDD  R6, 0x0(R1)
        ADD  R3, R3, R6
        LDD  R6, 0x1(R1)
        NOP
        ADD  R7, R7, R6
        NOP
        LDD  R6, 0x2(R1)
        NOP
        NOP
        NOP
        ADD  R5, R5, R6
        IADD R1, R1, 0x3
        IADD R2, R2, -0x1
        JZ   yp_c
        JMP  yp_l
yp_c:   IADD R3, R3, 0x0
        JZ   yp_2
        JMP  yp_n
        NOP
yp_2:   IADD R7, R7, 0x0
        NOP
        NOP
        NOP
        JZ   yp_3
        JMP  yp_n
        NOP
        NOP
        NOP
yp_3:   IADD R5, R5, 0x0
        NOP
        NOP
        JZ   yp_y
yp_n:   LDM  R4, 0x0
        NOP
        JMP  yp_o
        NOP
        NOP
        NOP
yp_y:   LDM  R4, 0x1
yp_o:   OUT  R4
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
0x0000000B
0x00000007
0x00000013
0x0000000F
0xFFFFFFF9
0xFFFFFFEC
0x00000007
0x00000004
0xFFFFFFF9
0x00000006
0x00000007
0x00000001
0x0000000C
0x0000000F
0x0000000D
0xFFFFFFF6
0xFFFFFFEC
0x00000011
0xFFFFFFF3
0x00000003
0x00000003
0xFFFFFFE4
0xFFFFFFF7
0xFFFFFFE6
