; ==========================================================================
; Program 443: Random stress 13
; Family: random   variant: -
; IN.PORT = 2A68FC55
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=14D59279  R2=FFFFF6FF  R3=0  R4=0  R5=121A  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(17): FA9C9DAF 900 0 9EC69282 9EC69282 9EC69282 9EC69282 9EC69282 FFFFF6FF FFFFF6FF FFFFF6FF FFFFF6FF 14D59279 FFFFF6FF 0 0 121A
;   instructions executed: 471
; ==========================================================================
; Random stress 13
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x6626
        LDM  R2, 0xA6CA
        LDM  R3, 0x7D4
        LDM  R4, 0x35C1
        LDM  R5, 0x9F3D
        IADD R5, R6, 0x5
        LDM  R4, 0xE
        LDD  R2, 0x1(R5)
        LDM  R4, 0x34E5
        NOT  R4
        JN   rn1
        LDD  R3, 0xB(R6)
        SUB  R5, R5, R5
rn1:
        IADD R4, R6, 0x9
        LDM  R1, 0x3B
        LDD  R2, 0xF(R4)
        AND  R5, R4, R6
        PUSH R5
        INC  R5
        POP  R3
        CMP  R4, R0
        SHL  R3, 0xB
        INT  0
        CALL rs1
        SUB  R1, R2, R1
        IN   R3
        OUT  R1
        IADD R2, R6, 0x8
        LDM  R3, 0x16
        LDM  R1, 0xFFBB
        STD  R3, 0xB(R2)
        NOT  R3
        STD  R5, 0xC(R6)
        LDD  R5, 0x4(R6)
        LDM  R7, 0x3
rn2:
        PUSH R3
        POP  R4
        CMP  R1, R0
        IADD R4, R6, 0x28
        LDD  R2, 0x1(R4)
        CMP  R2, R1
        JC   rn4
        AND  R1, R2, R3
        LDD  R1, 0x3(R6)
rn4:
        SUB  R4, R2, R4
        MOV  R1, R6
        IADD R7, R7, -0x1
        JZ   rn3
        JMP  rn2
rn3:
        AND  R5, R6, R5
        MOV  R5, R6
        CALL rs1
        INT  1
        JC   rn5
        SETC
        INC  R5
        SWAP R1, R5
        STD  R1, 0x0(R6)
rn5:
        IADD R5, R6, 0x30
        STD  R5, 0xE(R5)
        SETC
        IADD R2, R6, 0x1C
        STD  R7, 0x2(R2)
        SWAP R2, R5
        LDM  R7, 0x1
rn6:
        IADD R3, R6, 0xA
        LDD  R5, 0xC(R3)
        SHR  R4, 0x1F
        SWAP R5, R1
        SHR  R1, 0x1C
        MOV  R2, R3
        IADD R3, R6, 0x27
        LDD  R4, 0x7(R3)
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        LDM  R7, 0x2
rn8:
        STD  R3, 0x2B(R6)
        NOT  R5
        ADD  R3, R2, R3
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        SUB  R1, R5, R4
        INC  R1
        SHL  R2, 0x18
        IADD R1, R6, 0x20
        STD  R4, 0xA(R1)
        PUSH R4
        POP  R3
        ADD  R2, R2, R5
        SUB  R2, R4, R0
        PUSH R0
        IADD R4, R4, 0x1421
        POP  R2
        ADD  R3, R7, R3
        PUSH R5
        CMP  R5, R3
        ADD  R4, R3, R6
        POP  R4
        ADD  R1, R2, R2
        SHL  R4, 0x7
        CALL rs1
        LDM  R4, 0x3896
        JN   rn10
        OUT  R6
rn10:
        ADD  R5, R5, R2
        JN   rn11
        ADD  R1, R3, R3
        MOV  R3, R2
        SWAP R5, R4
        SWAP R4, R4
rn11:
        NOP
        INC  R2
        PUSH R3
        ADD  R5, R5, R7
        IN   R4
        STD  R2, 0x39(R6)
        POP  R4
        CMP  R3, R0
        LDM  R7, 0x6
rn12:
        SWAP R2, R5
        CALL rs1
        OUT  R5
        LDM  R4, 0x2DB3
        JC   rn14
        LDD  R4, 0xB(R6)
        ADD  R2, R3, R4
rn14:
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        PUSH R2
        NOT  R5
        SHL  R4, 0xD
        NOT  R5
        POP  R3
        LDM  R7, 0x4
rn15:
        PUSH R4
        LDD  R5, 0xF(R6)
        SUB  R1, R4, R1
        POP  R2
        IADD R5, R6, 0x25
        STD  R5, 0x1(R5)
        NOT  R1
        JZ   rn17
        STD  R6, 0x2D(R6)
rn17:
        SHR  R3, 0xD
        INT  0
        IADD R7, R7, -0x1
        JZ   rn16
        JMP  rn15
rn16:
        AND  R2, R1, R6
        IADD R4, R6, 0x1A
        LDM  R5, 0xFFF3
        LDD  R5, 0x4(R4)
        CALL rs1
        ADD  R5, R7, R1
        LDM  R7, 0x4
rn18:
        LDD  R1, 0x37(R6)
        PUSH R2
        INC  R4
        SETC
        POP  R2
        OUT  R2
        AND  R4, R6, R0
        IADD R7, R7, -0x1
        JZ   rn19
        JMP  rn18
rn19:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        PUSH R6
        NOT  R2
        POP  R1
        ADD  R1, R1, R4
        JC   rn20
        CMP  R2, R2
        STD  R5, 0x3F(R6)
        STD  R6, 0x1C(R6)
rn20:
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
0xDBEA73D2
0xEBAB74C0
0x3E185EAB
0x98E4E738
0x3C935BCB
0xABC635CA
0x1F745FF0
0x2ECE85C5
0x08B9FE04
0x90E4AAB8
0x2EBBDD2D
0x9EC69283
0x0F32904B
0x45462667
0xC4565461
0x1408C8C0
0x66B6A8F3
0x8ECCB5D4
0x2D76A1B2
0x5BC1C9D0
0x75AAFA59
0xA58B835B
0xC2ED7201
0x668D9197
0x05635047
0x562C3213
0x442AB109
0xB9FF0E5A
0xB62AB1B0
0x60331312
0x159FFE82
0xEC6E407C
0x536A65C0
0x73767292
0xF27EEEA1
0x6339B94A
0xCBEF0620
0x658342A9
0xFBA59085
0x32168306
0xE3F8E8EE
0x8C88E831
0xED30A697
0x686C8E44
0x4599DA6A
0x5C0F83C1
0x7FD062ED
0x587AF35F
0x6314AA91
0x66590418
0xDCCF931A
0x72AC62C3
0x2BDDE146
0x04CEB694
0xA2A8FCAB
0x14D59279
0x08A374C3
0xF381D5C5
0x82FEFF1F
0x785FF14A
0xCBC1D2FC
0x41A2A869
0xEF0DB601
0xF5668CF1
