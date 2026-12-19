; ==========================================================================
; Program 149: Selection Sort
; Family: algorithm   variant: v2
; IN.PORT = 0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5C  R2=142  R3=807  R4=806  R5=807  R6=807  R7=142
;   SP=FFF  Flags(C N Z)=000  OUT(0): 
;   instructions executed: 320
; ==========================================================================
; Selection Sort
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:

        LDM  R5, 0x800
        LDM  R3, 0x807
ss_o:   CMP  R5, R3
        JZ   ss_d
        MOV  R4, R5
        MOV  R6, R5
ss_i:   INC  R6
        LDD  R7, 0x0(R6)
        LDD  R2, 0x0(R4)
        SUB  R1, R7, R2
        JN   ss_nm
        JMP  ss_ck
ss_nm:  MOV  R4, R6
ss_ck:  CMP  R6, R3
        JZ   ss_sw
        JMP  ss_i
ss_sw:  LDD  R7, 0x0(R5)
        LDD  R2, 0x0(R4)
        STD  R2, 0x0(R5)
        STD  R7, 0x0(R4)
        INC  R5
        JMP  ss_o
ss_d:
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
0x00000011
0xFFFFFE9E
0xFFFFFF5A
0x00000142
0x00000065
0x000000A4
0xFFFFFF80
0x0000019E
