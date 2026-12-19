; ==========================================================================
; Program 124: Second Largest Element
; Family: algorithm   variant: v1
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=810  R2=0  R3=AC  R4=A4  R5=AC  R6=FFFFFFF8  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(2): AC A4
;   instructions executed: 201
; ==========================================================================
; Second Largest Element
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R1, 0x800
        LDM  R2, 0x10
        LDM  R3, 0x8000
        NOP
        LDM  R4, 0x8000
sl_l:   LDD  R5, 0x0(R1)
        SUB  R6, R3, R5
        NOP
        JN   sl_nb
        SUB  R6, R4, R5
        JN   sl_n2
        JMP  sl_nx
sl_nb:  MOV  R4, R3
        MOV  R3, R5
        NOP
        JMP  sl_nx
        NOP
sl_n2:  MOV  R4, R5
sl_nx:  INC  R1
        IADD R2, R2, -0x1
        JZ   sl_d
        NOP
        JMP  sl_l
sl_d:   OUT  R3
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
0xFFFFFF3C
0x000000A4
0xFFFFFF88
0xFFFFFF45
0x00000024
0xFFFFFF58
0xFFFFFFA0
0x0000008E
0x0000000D
0xFFFFFF6C
0x0000002F
0xFFFFFFB9
0x00000006
0x00000044
0x00000076
0x000000AC
