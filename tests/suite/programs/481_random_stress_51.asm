; ==========================================================================
; Program 481: Random stress 51
; Family: random   variant: -
; IN.PORT = E42B0081
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=5C  R2=FFFFF6FF  R3=1B74753E  R4=8ADCDFE8  R5=916  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(6): 27 5C FFFFF6FF 1B74753E 8ADCDFE8 916
;   instructions executed: 131
; ==========================================================================
; Random stress 51
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xB0A9
        LDM  R2, 0x4EE3
        LDM  R3, 0x5C70
        LDM  R4, 0x98E0
        LDM  R5, 0x5EA0
        IADD R1, R6, 0x16
        STD  R7, 0x8(R1)
        PUSH R7
        ADD  R4, R4, R5
        POP  R1
        PUSH R2
        SHR  R3, 0x4
        POP  R5
        JC   rn1
        IN   R1
        LDD  R1, 0x30(R6)
        LDD  R3, 0x3E(R6)
rn1:
        MOV  R1, R3
        SWAP R5, R5
        AND  R2, R3, R3
        CMP  R3, R1
        IN   R3
        LDD  R3, 0x9(R6)
        INC  R4
        ADD  R4, R0, R3
        INC  R3
        LDM  R7, 0x5
rn2:
        NOP
        SETC
        IN   R5
        SUB  R3, R6, R3
        LDD  R3, 0x28(R6)
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        SUB  R3, R1, R7
        LDM  R4, 0xBB5D
        LDD  R4, 0x18(R6)
        LDD  R3, 0x2B(R6)
        IN   R1
        JZ   rn4
        NOP
rn4:
        JN   rn5
        STD  R3, 0xA(R6)
        SWAP R4, R4
rn5:
        JMP  rn6
        LDD  R2, 0x13(R6)
        IN   R3
rn6:
        SETC
        STD  R5, 0x34(R6)
        IADD R5, R6, 0x7
        LDM  R1, 0xFFC0
        STD  R5, 0x9(R5)
        SHR  R1, 0x2
        PUSH R1
        SUB  R4, R7, R4
        POP  R3
        JC   rn7
        AND  R2, R6, R6
        LDD  R4, 0x35(R6)
rn7:
        NOP
        SHR  R2, 0x1A
        ADD  R4, R4, R0
        OUT  R2
        SETC
        JMP  rn8
        SUB  R3, R1, R3
        MOV  R2, R7
rn8:
        SUB  R4, R2, R7
        LDM  R3, 0xE381
        IADD R5, R6, 0x23
        LDM  R1, 0x5C
        STD  R3, 0xD(R5)
        CALL rs1
        IADD R4, R6, 0x2
        LDM  R5, 0xFFFC
        LDD  R3, 0x6(R4)
        SHR  R3, 0x15
        MOV  R2, R3
        JMP  rn9
        SETC
        ADD  R3, R3, R1
rn9:
        AND  R4, R3, R5
        IADD R3, R6, 0x5
        LDD  R2, 0x8(R3)
        SWAP R4, R2
        MOV  R2, R6
        NOP
        NOT  R2
        ADD  R4, R4, R5
        INC  R3
        CALL rs1
        SHR  R3, 0x3
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        ADD  R4, R4, R4
        IADD R5, R6, 0x16
        LDM  R3, 0x1C
        LDD  R3, 0xB(R5)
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
0xB23ADCF1
0x1CA32D48
0xEFAB00E5
0xA0BC5AEE
0xF82302FA
0x12A64938
0xF1549BD0
0xEF8731ED
0xD718FD29
0x26595B8E
0x8DAB1AAE
0xF46B67FB
0x413B252F
0x456E6FF8
0x163C09E8
0x544338CB
0xDDBAE501
0x1D944A87
0x451C09A7
0xCEFD3FD0
0xF88FC88D
0x1D66A540
0xB5B38DDD
0x9A0DDFEE
0x3B9E4977
0xC78F7114
0x2EBE0707
0x33443CDC
0xD041CE23
0x6707E3BA
0x84B4A0C5
0x77006114
0x880A9431
0xDBA3A9F0
0xE57B96B0
0x8A5D3F91
0x127B5A81
0x389C844B
0xEC191718
0x2E47A50F
0xDB1BB067
0xA5F13435
0x8CE6DD5B
0xA744A5D3
0xD4E0DF51
0x3AEF07AE
0x4AF87032
0x23AB99A9
0x18FCBC39
0x477E08AA
0xE3ECE9E7
0x9BE54920
0xA677B555
0xBA27F0D1
0x1F7BF182
0x23B39BFC
0x7E38B5B6
0xCF047903
0xE4EA3DD8
0x9AF03C59
0x8E4C9E43
0xE5B9D58C
0x9DD90470
0xCC9089C9
