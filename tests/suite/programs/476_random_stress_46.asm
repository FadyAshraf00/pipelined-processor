; ==========================================================================
; Program 476: Random stress 46
; Family: random   variant: -
; IN.PORT = A575ABD1
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=FFFFFFB2  R2=901  R3=2D8D6DDE  R4=921  R5=FFFFFFC9  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=110  OUT(6): 91C FFFFFFB2 901 2D8D6DDE 921 FFFFFFC9
;   instructions executed: 261
; ==========================================================================
; Random stress 46
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x785F
        LDM  R2, 0xAD52
        LDM  R3, 0xE11F
        LDM  R4, 0xE849
        LDM  R5, 0x53E1
        LDD  R1, 0x10(R6)
        LDM  R4, 0x6595
        JN   rn1
        IN   R5
        LDD  R3, 0x33(R6)
        SETC
        IADD R2, R2, 0x9A1E
rn1:
        SETC
        PUSH R5
        STD  R5, 0x0(R6)
        POP  R3
        PUSH R7
        INC  R4
        POP  R5
        STD  R1, 0x22(R6)
        INT  1
        AND  R5, R4, R4
        MOV  R3, R7
        IADD R4, R6, 0x8
        LDM  R3, 0xFFA4
        LDM  R1, 0xFFCD
        STD  R7, 0x4(R4)
        LDD  R3, 0x8(R6)
        IADD R1, R6, 0x12
        LDM  R3, 0xFFEE
        STD  R0, 0xA(R1)
        IADD R5, R6, 0xC
        LDD  R5, 0x8(R5)
        PUSH R3
        SETC
        POP  R3
        NOT  R5
        NOP
        IADD R3, R6, 0x29
        LDM  R4, 0x1D
        LDM  R5, 0xFFC2
        STD  R0, 0x0(R3)
        LDM  R4, 0x31C4
        PUSH R7
        ADD  R1, R1, R0
        POP  R1
        LDD  R5, 0x3(R6)
        INT  0
        JN   rn2
        STD  R6, 0x12(R6)
rn2:
        PUSH R2
        SWAP R2, R5
        LDD  R3, 0x2E(R6)
        LDD  R2, 0x33(R6)
        POP  R2
        IADD R5, R6, 0x21
        LDM  R3, 0x5F
        STD  R1, 0x6(R5)
        PUSH R4
        STD  R4, 0x36(R6)
        NOT  R2
        MOV  R5, R7
        POP  R2
        LDM  R7, 0x4
rn3:
        ADD  R1, R5, R3
        SHL  R3, 0x5
        MOV  R3, R0
        SHL  R5, 0xE
        INT  0
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        ADD  R5, R5, R7
        ADD  R2, R2, R1
        JZ   rn5
        LDD  R5, 0x16(R6)
rn5:
        MOV  R1, R6
        NOP
        NOP
        PUSH R2
        SETC
        INC  R2
        POP  R1
        SUB  R4, R7, R4
        LDM  R5, 0xF608
        MOV  R1, R5
        SETC
        NOP
        JZ   rn6
        MOV  R1, R4
        CMP  R6, R4
rn6:
        SHR  R3, 0xF
        PUSH R0
        POP  R1
        NOP
        PUSH R3
        LDD  R3, 0x39(R6)
        CMP  R5, R6
        POP  R5
        IADD R3, R6, 0xC
        STD  R7, 0x7(R3)
        PUSH R3
        SWAP R3, R2
        POP  R3
        NOT  R3
        JN   rn7
        CMP  R4, R2
rn7:
        MOV  R4, R6
        NOP
        ADD  R4, R7, R6
        JN   rn8
        ADD  R3, R3, R3
        LDD  R1, 0x5(R6)
rn8:
        JZ   rn9
        LDM  R2, 0xD785
        SUB  R5, R2, R0
        SETC
        LDD  R4, 0x3B(R6)
rn9:
        ADD  R1, R1, R1
        IADD R2, R6, 0x1C
        LDM  R1, 0x49
        LDD  R4, 0x8(R2)
        CMP  R4, R2
        ADD  R3, R6, R3
        IADD R4, R5, 0xFCB3
        JN   rn10
        LDD  R2, 0x17(R6)
        SETC
        SWAP R3, R5
rn10:
        INT  1
        NOT  R3
        STD  R3, 0x3D(R6)
        STD  R4, 0x16(R6)
        CMP  R5, R4
        SETC
        JMP  rn11
        SHL  R5, 0x5
        ADD  R2, R2, R4
        NOP
rn11:
        MOV  R1, R7
        SUB  R4, R5, R4
        STD  R2, 0x39(R6)
        OUT  R2
        SHR  R5, 0xF
        INC  R3
        LDD  R2, 0x25(R6)
        AND  R5, R2, R5
        NOP
        IADD R3, R6, 0x1B
        LDM  R5, 0xFFC9
        LDM  R1, 0xFFE9
        STD  R1, 0xF(R3)
        IADD R4, R6, 0x21
        LDD  R2, 0x8(R4)
        ADD  R2, R7, R1
        LDM  R3, 0xE988
        IADD R2, R6, 0x1
        LDM  R3, 0x19
        LDD  R3, 0x1(R2)
        STD  R0, 0x1B(R6)
        ADD  R1, R5, R1
        MOV  R3, R3
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        PUSH R4
        CMP  R4, R2
        STD  R0, 0x5(R6)
        POP  R3
        ADD  R3, R7, R5
        IADD R3, R4, 0x39B1
        IADD R2, R2, 0x31DF
        INT  0
        IADD R5, R2, 0xA723
        AND  R4, R4, R0
        RET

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
.ORG 900
0x09A52D26
0x00DD6D92
0x2D8D6DDE
0x882C8CDF
0xC691BEF4
0xACAF92FF
0x96253D9F
0x40F3708C
0x8AB5CE4C
0xF9934B15
0xC8E35C7E
0xE89DAB46
0x32C4E2B0
0x7BFC9558
0x0ED9ABE0
0x1FB48AB3
0x5F54283A
0x0C553E92
0xF04B52DB
0xD060AA8F
0x30E2617A
0x03E273A4
0x1A8277A8
0xD46F1ECE
0xD0B53A8B
0xE888FFD4
0xE016F608
0xA2DB5687
0x7DC47771
0xD9D5E508
0x37A6D838
0xC01E35B3
0x76010406
0xCC69BA37
0x586CFAFE
0x4E2B3F99
0x879E1BE6
0x19C19A46
0x8D4E235E
0x2A424708
0x0F7964C5
0x65B02371
0x0208DC9E
0x53291D5F
0x571C785E
0x8A87B74A
0x3491BF91
0xE9A10A75
0x74398BD3
0x26D78DAB
0x1901938A
0x4EE2D9C4
0x26EEECCC
0x42A0B3DA
0x5D2CC696
0x9ED4E498
0xAE7EB732
0x6B862FF5
0x6C32DC1F
0x1DAAF708
0x8A084BDE
0x06071AA8
0x8F81CBB1
0xB4EC6642
