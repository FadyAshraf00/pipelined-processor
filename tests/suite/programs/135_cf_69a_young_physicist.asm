; ==========================================================================
; Program 135: CF 69A Young Physicist
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=C  R2=2  R3=F  R4=10  R5=0  R6=812  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(1): 0
;   instructions executed: 79
; ==========================================================================
; CF 69A Young Physicist
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R6, 0x800
        LDM  R7, 0x6
        LDM  R1, 0x0
        LDM  R2, 0x0
        LDM  R3, 0x0
yp_l:   LDD  R4, 0x0(R6)
        ADD  R1, R1, R4
        LDD  R4, 0x1(R6)
        ADD  R2, R2, R4
        LDD  R4, 0x2(R6)
        NOP
        ADD  R3, R3, R4
        IADD R6, R6, 0x3
        IADD R7, R7, -0x1
        JZ   yp_c
        JMP  yp_l
        NOP
yp_c:   IADD R1, R1, 0x0
        NOP
        JZ   yp_2
        JMP  yp_n
yp_2:   IADD R2, R2, 0x0
        NOP
        JZ   yp_3
        NOP
        JMP  yp_n
yp_3:   IADD R3, R3, 0x0
        NOP
        JZ   yp_y
yp_n:   LDM  R5, 0x0
        JMP  yp_o
yp_y:   LDM  R5, 0x1
        NOP
yp_o:   OUT  R5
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
0x00000014
0x00000010
0xFFFFFFFC
0xFFFFFFFE
0x00000001
0x00000011
0x00000011
0x00000000
0xFFFFFFFD
0x0000000B
0x00000006
0x00000001
0xFFFFFFEE
0xFFFFFFEF
0xFFFFFFF4
0xFFFFFFF0
0xFFFFFFFC
0x00000010
