; ==========================================================================
; Program 441: Random stress 11
; Family: random   variant: -
; IN.PORT = 75C81D7F
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=701C  R2=DF8145F6  R3=942BCEB6  R4=62CD  R5=942BCEB6  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(11): 0 0 0 8A37E280 FFFFF700 0 701C DF8145F6 942BCEB6 62CD 942BCEB6
;   instructions executed: 517
; ==========================================================================
; Random stress 11
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x5CD5
        LDM  R2, 0xF7
        LDM  R3, 0xFCD6
        LDM  R4, 0x8CCE
        LDM  R5, 0x7952
        JC   rn1
        STD  R3, 0x1B(R6)
        NOT  R2
        SHL  R5, 0x1E
rn1:
        SWAP R5, R3
        SUB  R4, R0, R7
        LDM  R5, 0x6751
        JN   rn2
        SUB  R5, R7, R1
        ADD  R4, R4, R0
rn2:
        SHL  R3, 0x1D
        PUSH R6
        SHR  R1, 0xB
        IN   R4
        POP  R3
        IADD R4, R5, 0x5199
        SUB  R3, R6, R5
        NOP
        SETC
        ADD  R4, R4, R1
        IN   R3
        PUSH R4
        NOT  R2
        POP  R4
        IADD R3, R6, 0x1B
        LDM  R1, 0xFFEC
        LDD  R4, 0x4(R3)
        PUSH R3
        OUT  R0
        STD  R4, 0x3E(R6)
        STD  R1, 0x35(R6)
        POP  R2
        PUSH R0
        SUB  R1, R2, R1
        MOV  R3, R1
        POP  R2
        INC  R3
        IADD R4, R6, 0x24
        STD  R0, 0x4(R4)
        STD  R2, 0x27(R6)
        JN   rn3
        ADD  R2, R2, R0
        SHL  R1, 0x19
        INC  R5
rn3:
        SHR  R1, 0x7
        MOV  R5, R4
        LDM  R3, 0x7639
        CALL rs1
        STD  R4, 0x8(R6)
        PUSH R1
        NOT  R4
        ADD  R5, R5, R4
        POP  R2
        IADD R3, R4, 0x8CCF
        IADD R1, R6, 0x6
        LDD  R4, 0x4(R1)
        NOT  R1
        PUSH R4
        SWAP R5, R1
        STD  R4, 0x2D(R6)
        SWAP R4, R1
        POP  R1
        CMP  R0, R1
        PUSH R3
        POP  R2
        JC   rn4
        STD  R5, 0xB(R6)
        INC  R5
rn4:
        SHL  R1, 0x2
        JZ   rn5
        SHR  R2, 0x1A
        SWAP R5, R2
        NOT  R2
        SWAP R2, R3
rn5:
        IADD R2, R6, 0x27
        LDM  R1, 0xFFF8
        STD  R7, 0x6(R2)
        IADD R1, R2, 0x7AD6
        SWAP R2, R4
        LDM  R7, 0x6
rn6:
        LDD  R4, 0x32(R6)
        PUSH R3
        SHR  R2, 0x5
        SETC
        POP  R1
        SWAP R5, R3
        MOV  R1, R2
        SUB  R5, R1, R3
        PUSH R4
        STD  R2, 0x3D(R6)
        POP  R1
        NOP
        INT  0
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        SWAP R5, R2
        CMP  R5, R7
        LDM  R7, 0x4
rn8:
        SUB  R4, R7, R7
        INT  0
        IADD R4, R5, 0xCEBF
        PUSH R1
        POP  R5
        SHR  R4, 0x1E
        IADD R7, R7, -0x1
        JZ   rn9
        JMP  rn8
rn9:
        PUSH R5
        INC  R3
        POP  R4
        SUB  R3, R4, R4
        SWAP R5, R1
        JN   rn10
        INC  R5
        IN   R4
        NOT  R5
rn10:
        IADD R1, R6, 0x9
        LDD  R2, 0x6(R1)
        JZ   rn11
        SHR  R5, 0x14
        SUB  R3, R1, R3
        SWAP R2, R5
rn11:
        JN   rn12
        AND  R1, R3, R0
        LDD  R2, 0x22(R6)
        OUT  R7
        SUB  R5, R0, R7
rn12:
        CALL rs1
        PUSH R6
        POP  R5
        SUB  R2, R5, R0
        LDM  R3, 0x1A21
        PUSH R3
        OUT  R0
        OUT  R4
        SUB  R2, R7, R5
        POP  R2
        JN   rn13
        SUB  R1, R5, R1
        IADD R2, R2, 0x210
        SUB  R4, R4, R2
        CMP  R7, R0
rn13:
        ADD  R2, R2, R3
        ADD  R1, R6, R0
        IN   R2
        IADD R2, R6, 0x252A
        INC  R3
        IADD R4, R6, 0x27
        LDM  R2, 0x1D
        LDM  R5, 0x11
        LDD  R4, 0x5(R4)
        STD  R2, 0x25(R6)
        SWAP R1, R3
        STD  R1, 0x2C(R6)
        SUB  R2, R0, R6
        OUT  R2
        AND  R5, R4, R7
        LDD  R4, 0x24(R6)
        JC   rn14
        NOP
        SHR  R4, 0x11
        SHR  R5, 0x2
        NOP
rn14:
        IN   R3
        NOP
        JC   rn15
        INC  R2
rn15:
        PUSH R4
        LDM  R1, 0xF209
        OUT  R5
        POP  R3
        CALL rs1
        CALL rs1
        PUSH R7
        NOP
        SHL  R5, 0x8
        POP  R5
        JN   rn16
        LDM  R4, 0x64C3
rn16:
        NOP
        LDD  R1, 0x27(R6)
        PUSH R6
        MOV  R5, R2
        INC  R5
        POP  R2
        INC  R1
        IADD R3, R6, 0x1F
        LDM  R1, 0x53
        STD  R4, 0x8(R3)
        PUSH R4
        POP  R3
        CALL rs1
        SHL  R5, 0x18
        INT  0
        SETC
        SHL  R5, 0x9
        PUSH R2
        SHR  R5, 0x10
        POP  R3
        PUSH R0
        CMP  R1, R6
        POP  R3
        SWAP R5, R5
        ADD  R3, R3, R7
        JMP  rn17
        SUB  R5, R0, R5
        INC  R2
        IN   R2
        SHR  R4, 0x13
rn17:
        IADD R4, R6, 0x2F
        LDD  R3, 0x7(R4)
        CALL rs1
        SWAP R1, R4
        LDD  R1, 0x15(R6)
        INT  1
        LDM  R4, 0xAE48
        CALL rs1
        NOP
        LDM  R4, 0x10A1
        LDD  R4, 0x3C(R6)
        SWAP R1, R2
        SUB  R4, R6, R4
        INT  0
        ADD  R1, R7, R2
        MOV  R5, R3
        LDM  R1, 0x701C
        ADD  R4, R4, R1
        JC   rn18
        SUB  R2, R3, R2
        LDD  R2, 0xB(R6)
rn18:
        LDM  R4, 0x62CD
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SETC
        NOT  R4
        IADD R1, R6, 0x23
        LDD  R5, 0x2(R1)
        NOT  R2
        SWAP R2, R3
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
0x9DA78F9A
0xCE958927
0x0D373F1D
0xE954E47A
0xC9ED628C
0xBE35FF3D
0x8A0F21C3
0x730472F3
0x00EEFBF2
0x1C7D68CF
0x6BE3B76C
0xDF8145F6
0xA2405D23
0x823B93CB
0x0F928442
0xA138999F
0x716AEEC5
0xF1811221
0x85A87566
0x3193D9CC
0xF048BD68
0xD5D79A55
0x30302E08
0x9F234028
0xCF2EC0D0
0x93BFD843
0xE3D7880D
0x30BE5193
0x2D56D357
0xAFA518BF
0xE755739F
0x5C5B59C6
0x97231088
0x222D1BFD
0xD94E213A
0x85AAFBA6
0x5F681D2E
0xA04281A8
0x0DEAA637
0xACEADDFC
0x8D1E320B
0xD248B56C
0xAC050359
0xCDDF0533
0x46F91E95
0x1912B678
0x27EC575A
0x3E477ED2
0x8C570F09
0xE85B72CC
0xD4C54207
0x6A640805
0xAED60C76
0x94076749
0x6BD43149
0xBF5475C4
0x1913F52E
0xFE465180
0x11719922
0x3E7D5F90
0xB9C086F2
0x61930478
0x8B3052AE
0x8ADA37A6
