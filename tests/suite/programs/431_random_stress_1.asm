; ==========================================================================
; Program 431: Random stress 1
; Family: random   variant: -
; IN.PORT = 497FBE59
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=24BF  R2=B4000000  R3=910  R4=72B375A7  R5=497FBE59  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(7): FFFFFCAF BA7C5001 24BF B4000000 910 72B375A7 497FBE59
;   instructions executed: 353
; ==========================================================================
; Random stress 1
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xA8BF
        LDM  R2, 0x6D0A
        LDM  R3, 0x8386
        LDM  R4, 0xF3A9
        LDM  R5, 0x695E
        INT  1
        SHR  R1, 0x1E
        NOP
        SHR  R5, 0x9
        ADD  R1, R1, R6
        IADD R2, R4, 0x42EC
        SHL  R1, 0x16
        JN   rn1
        STD  R6, 0x34(R6)
        IADD R3, R6, 0xA8A2
        SETC
rn1:
        MOV  R4, R4
        JZ   rn2
        SETC
rn2:
        LDD  R4, 0x8(R6)
        NOP
        IADD R3, R6, 0x3
        LDM  R1, 0xFFFF
        LDD  R3, 0xD(R3)
        JMP  rn3
        CMP  R0, R5
        SWAP R2, R1
        MOV  R2, R1
rn3:
        PUSH R6
        IADD R2, R0, 0xBB4E
        POP  R2
        CALL rs1
        ADD  R2, R6, R6
        JN   rn4
        NOP
rn4:
        JMP  rn5
        AND  R4, R7, R2
        LDM  R5, 0x67EE
        NOT  R2
        SHR  R1, 0x16
rn5:
        SWAP R2, R3
        IADD R1, R6, 0x24
        LDD  R2, 0x3(R1)
        PUSH R7
        INC  R3
        POP  R2
        IADD R4, R6, 0x2A
        LDM  R2, 0xFFB9
        LDM  R1, 0x39
        LDD  R4, 0xB(R4)
        JC   rn6
        CMP  R4, R0
        LDD  R2, 0x8(R6)
rn6:
        CALL rs2
        SUB  R2, R1, R2
        LDM  R1, 0xB7F
        CMP  R6, R2
        SHL  R3, 0x7
        PUSH R1
        ADD  R2, R2, R3
        SUB  R1, R5, R1
        NOP
        POP  R4
        NOT  R3
        PUSH R1
        SUB  R1, R3, R1
        POP  R2
        LDM  R5, 0xB708
        JC   rn7
        AND  R3, R0, R3
        CMP  R5, R5
        INC  R4
rn7:
        CALL rs3
        CALL rs2
        SUB  R2, R1, R2
        JMP  rn8
        STD  R3, 0x29(R6)
        OUT  R1
        AND  R2, R3, R5
        IN   R4
rn8:
        CALL rs3
        JMP  rn9
        SHR  R4, 0xC
        AND  R4, R6, R3
rn9:
        ADD  R1, R4, R0
        SHR  R3, 0x7
        IN   R3
        INT  1
        SUB  R4, R6, R4
        IADD R2, R6, 0x463F
        MOV  R2, R0
        LDM  R7, 0x2
rn10:
        INT  0
        IADD R5, R0, 0xCCF6
        LDD  R3, 0x5(R6)
        MOV  R2, R7
        JZ   rn12
        LDM  R4, 0xA0A0
        LDD  R2, 0x26(R6)
        SWAP R5, R5
rn12:
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        CALL rs1
        INT  0
        PUSH R2
        SETC
        POP  R5
        STD  R4, 0x3D(R6)
        IADD R5, R6, 0x3
        LDM  R3, 0xFFDB
        LDM  R3, 0xFFA2
        LDD  R1, 0x5(R5)
        CALL rs2
        INC  R1
        INC  R2
        OUT  R4
        JZ   rn13
        ADD  R3, R1, R5
        AND  R5, R0, R7
        IN   R4
rn13:
        OUT  R3
        IADD R2, R6, 0x9AF0
        JN   rn14
        IADD R4, R4, 0x7EEC
        ADD  R3, R3, R6
rn14:
        INT  1
        JZ   rn15
        SUB  R2, R7, R2
rn15:
        IN   R1
        IADD R3, R6, 0x22
        LDD  R2, 0x5(R3)
        SHR  R3, 0x9
        AND  R2, R2, R1
        INT  1
        SHR  R1, 0x11
        INT  0
        LDD  R3, 0x6(R6)
        STD  R5, 0x3B(R6)
        LDD  R4, 0x1F(R6)
        SETC
        IADD R3, R6, 0x10
        LDM  R2, 0x5A
        STD  R7, 0x2(R3)
        SHL  R2, 0x19
        IN   R5
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        JZ   rn16
        SETC
rn16:
        SETC
        JN   rn17
        IADD R5, R0, 0x6BE0
        ADD  R2, R2, R4
rn17:
        PUSH R1
        LDD  R4, 0x6(R6)
        SUB  R3, R0, R3
        SUB  R2, R3, R2
        POP  R4
        JN   rn18
        CMP  R6, R1
        STD  R6, 0x28(R6)
        STD  R2, 0xD(R6)
        SUB  R1, R5, R7
rn18:
        STD  R1, 0x19(R6)
        RET
rs2:
        SHL  R1, 0xA
        INT  0
        SUB  R5, R3, R3
        IADD R4, R4, 0xF3AF
        SHL  R5, 0x19
        RET
rs3:
        PUSH R6
        POP  R4
        INT  0
        SHR  R1, 0x3
        PUSH R6
        INC  R5
        POP  R5
        SUB  R2, R3, R3
        NOP
        SWAP R5, R5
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
0xF93B18C0
0xFCBCF5D9
0x1DCFED7D
0xD82C1C8A
0x6ACE79C6
0xA81FD29B
0x22393E49
0x44F849EE
0x762E9F14
0x73352C64
0xB24B0E2E
0x303DE755
0x753F0378
0xD2F64903
0xED054D3C
0xD2506854
0x0FDBDA71
0x79691500
0x38F758FB
0x09C15720
0x8D4F7482
0xD6E572F5
0x9B1F8801
0x5BA19532
0xAE1AAFD6
0xB03D6ACD
0xFF3EE790
0x31C5DF56
0x872428E7
0x57EB4CA0
0x59690E23
0x72B375A7
0xFCCED77F
0xF88C3785
0x00A12DA5
0x74C2CB45
0x65662904
0x41C05CBF
0x83747CF5
0xA55CDBE3
0xA5BBBFAE
0xCD18A836
0x60F35616
0xE72EFBC1
0xB5790C01
0xB92D930C
0xED201D18
0xA3CEB41A
0x74A7641C
0x4F74DCE3
0x79823A10
0x98B043DA
0x5695A320
0x12C1D9C6
0x649D3007
0xCD4C0BBF
0x1167776C
0x076C48C7
0xAF67BF10
0xC37ABF40
0x128B56A2
0x1FF5CBB7
0xC056979C
0xA7113AE5
