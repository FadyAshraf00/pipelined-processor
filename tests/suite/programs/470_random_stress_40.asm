; ==========================================================================
; Program 470: Random stress 40
; Family: random   variant: -
; IN.PORT = 4291E299
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=91B  R2=0  R3=FFFFFF9F  R4=909  R5=FFFFFFAF  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(11): 900 900 0 900 42916496 900 91B 0 FFFFFF9F 909 FFFFFFAF
;   instructions executed: 270
; ==========================================================================
; Random stress 40
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xFCC9
        LDM  R2, 0xA6EF
        LDM  R3, 0x83C3
        LDM  R4, 0xEDBB
        LDM  R5, 0x1EA0
        INT  1
        LDD  R2, 0x25(R6)
        PUSH R0
        OUT  R6
        LDD  R1, 0x1E(R6)
        POP  R3
        CMP  R4, R6
        LDD  R3, 0x29(R6)
        ADD  R5, R5, R0
        PUSH R1
        POP  R1
        IADD R1, R6, 0x11
        STD  R0, 0xB(R1)
        SWAP R1, R2
        ADD  R1, R1, R1
        INT  1
        INC  R2
        SWAP R1, R5
        IADD R1, R6, 0x2A
        STD  R6, 0xA(R1)
        IN   R5
        CALL rs3
        INT  1
        IADD R1, R6, 0x2B
        LDM  R4, 0x28
        LDD  R1, 0x7(R1)
        INT  1
        STD  R0, 0x9(R6)
        SETC
        CMP  R1, R3
        STD  R1, 0x9(R6)
        IADD R5, R6, 0x2B
        LDM  R4, 0x52
        STD  R5, 0x6(R5)
        SHL  R1, 0x1E
        NOT  R2
        PUSH R3
        SUB  R4, R0, R6
        POP  R5
        IADD R5, R5, 0x81FD
        OUT  R7
        NOP
        CALL rs3
        ADD  R5, R4, R1
        INT  0
        IADD R3, R4, 0xD33B
        JMP  rn1
        LDD  R4, 0x2F(R6)
        MOV  R5, R6
        SWAP R5, R1
rn1:
        INC  R2
        SETC
        PUSH R4
        OUT  R4
        POP  R5
        SUB  R4, R2, R4
        LDD  R3, 0x5(R6)
        PUSH R5
        INC  R5
        POP  R5
        JN   rn2
        SUB  R2, R6, R2
rn2:
        JC   rn3
        SUB  R2, R0, R2
rn3:
        SETC
        JZ   rn4
        IADD R5, R1, 0x8AC2
        STD  R2, 0x20(R6)
rn4:
        IADD R3, R6, 0x16
        STD  R6, 0x2(R3)
        CALL rs2
        IADD R5, R6, 0x2F
        LDM  R4, 0x1D
        STD  R3, 0x8(R5)
        IADD R4, R6, 0x9
        LDM  R2, 0xFF9F
        STD  R3, 0xB(R4)
        SUB  R3, R5, R3
        SWAP R4, R4
        ADD  R5, R7, R4
        CALL rs3
        SETC
        JZ   rn5
        LDD  R3, 0x2F(R6)
        ADD  R3, R2, R7
        CMP  R3, R2
rn5:
        SHR  R2, 0x1E
        AND  R2, R6, R2
        SHR  R5, 0xA
        IADD R1, R6, 0x1B
        LDM  R5, 0xFFAF
        STD  R3, 0x5(R1)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        MOV  R2, R5
        MOV  R5, R0
        IADD R2, R6, 0x14
        LDM  R3, 0x47
        STD  R4, 0xC(R2)
        NOT  R5
        RET
rs2:
        IADD R5, R6, 0x6
        LDM  R2, 0xFFBB
        LDM  R1, 0x62
        LDD  R3, 0x9(R5)
        LDM  R4, 0xA374
        MOV  R1, R7
        IADD R1, R6, 0x1F
        LDM  R2, 0xFFFE
        LDD  R1, 0xB(R1)
        NOT  R5
        SWAP R4, R2
        INT  0
        SHR  R2, 0x16
        RET
rs3:
        INT  1
        JN   rn6
        OUT  R6
        LDD  R3, 0x15(R6)
        LDD  R1, 0x35(R6)
rn6:
        STD  R5, 0x5(R6)
        SETC
        CMP  R6, R0
        STD  R1, 0xC(R6)
        PUSH R5
        STD  R5, 0x25(R6)
        LDD  R4, 0x2E(R6)
        SWAP R4, R5
        POP  R3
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
0x10AC30C0
0x2060695E
0x5C4C8D3C
0xD9A33A28
0x4A8B4E72
0x619F05D0
0x5A9252F3
0x4DB43C15
0xA5C4D620
0xA90FB3A6
0x396D78E0
0x08D1DE42
0xD78171E5
0x0B4DC08F
0xA8B86F08
0xE404A4CB
0xE5DE96DB
0x3563039A
0x6A6853A0
0x8F2B9202
0xD3F49C13
0xC7C854A1
0x6B226578
0x1A34CA71
0x4594799B
0xE369F913
0xB3688275
0x939B5A86
0x32DDE45D
0xE32B8A7C
0x2612AFC5
0x1B9559D6
0xE8D92523
0x4BC43BB0
0x4B58B7DA
0xF94B0A02
0x27043F0D
0x2A3ECF13
0x8F260B64
0x9B908A48
0x61C7FC0A
0x92D8258C
0xF1B95CA1
0x0CB0D596
0x095FED61
0x61B00EC6
0x459255E3
0x7F55380A
0x5D80368E
0x199C5438
0xE0011138
0xFE5B5EF8
0x897A8386
0x0962A134
0xB41D41DF
0xC9945B67
0xA9313755
0x6958E874
0xD8479770
0x39302730
0xAF3C5E45
0x2D964B04
0xC3C53800
0xA1C91E3D
