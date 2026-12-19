; ==========================================================================
; Program 438: Random stress 8
; Family: random   variant: -
; IN.PORT = 811C89F5
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=811C89F6  R2=EE69C907  R3=916  R4=7209BDBD  R5=24  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(36): EE69C906 811C89F6 EE69C906 811C89F6 EE69C906 811C89F6 0 900 256DA413 2 1 EE69C906 811C89F5 900 EE69C906 E EE69C906 0 EE69C906 0 EE69C906 0 EE69C906 0 EE69C906 0 EE69C906 CEC3F72B 0 EE69C906 2239CDBE 811C89F6 EE69C907 916 7209BDBD 24
;   instructions executed: 577
; ==========================================================================
; Random stress 8
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF6BD
        LDM  R2, 0x4000
        LDM  R3, 0x85AB
        LDM  R4, 0xAC76
        LDM  R5, 0xC0FB
        MOV  R5, R0
        IADD R1, R6, 0xC
        LDM  R2, 0x47
        STD  R1, 0xC(R1)
        IN   R4
        INC  R5
        SETC
        SHR  R1, 0x15
        INT  0
        INC  R4
        SUB  R5, R0, R4
        LDM  R3, 0x797B
        ADD  R1, R1, R3
        LDM  R7, 0x3
rn1:
        INT  1
        ADD  R1, R1, R5
        CALL rs1
        CMP  R5, R4
        JC   rn3
        SHL  R2, 0x19
rn3:
        IADD R5, R6, 0x27
        LDD  R5, 0x2(R5)
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        LDM  R2, 0x8DC6
        SWAP R3, R2
        STD  R3, 0x4(R6)
        LDD  R4, 0x2C(R6)
        JMP  rn4
        ADD  R2, R0, R1
        IADD R3, R2, 0x9845
        IN   R5
        ADD  R2, R4, R5
rn4:
        PUSH R1
        LDD  R3, 0x3C(R6)
        ADD  R3, R3, R2
        SUB  R4, R6, R4
        POP  R1
        SUB  R4, R7, R4
        JC   rn5
        INC  R3
rn5:
        SUB  R2, R5, R2
        INC  R1
        LDM  R7, 0x2
rn6:
        ADD  R1, R1, R6
        STD  R4, 0x1C(R6)
        MOV  R4, R2
        JZ   rn8
        NOT  R1
        MOV  R1, R3
rn8:
        CMP  R2, R7
        IADD R7, R7, -0x1
        JZ   rn7
        JMP  rn6
rn7:
        JN   rn9
        STD  R5, 0x21(R6)
        SETC
rn9:
        OUT  R7
        JC   rn10
        STD  R3, 0x19(R6)
rn10:
        SUB  R5, R6, R6
        JN   rn11
        INC  R3
        INC  R2
        INC  R5
rn11:
        STD  R2, 0x1(R6)
        STD  R7, 0x10(R6)
        SUB  R5, R2, R5
        STD  R5, 0x28(R6)
        PUSH R4
        NOP
        MOV  R2, R7
        POP  R3
        NOT  R4
        IN   R4
        JMP  rn12
        IN   R5
rn12:
        SUB  R3, R7, R3
        OUT  R6
        NOP
        AND  R4, R1, R3
        OUT  R1
        PUSH R6
        STD  R1, 0x27(R6)
        POP  R5
        LDD  R1, 0x3D(R6)
        LDD  R2, 0x23(R6)
        AND  R1, R3, R3
        IADD R5, R6, 0x1E
        LDM  R1, 0xFFF2
        STD  R1, 0x3(R5)
        AND  R4, R3, R1
        PUSH R1
        POP  R3
        SHR  R3, 0x18
        INT  1
        IADD R2, R6, 0x6
        LDM  R1, 0xFFAA
        LDD  R5, 0xD(R2)
        IADD R1, R6, 0xE
        LDM  R3, 0x18
        STD  R4, 0xA(R1)
        JN   rn13
        LDM  R5, 0x280D
        STD  R6, 0x29(R6)
        SWAP R5, R3
rn13:
        MOV  R1, R7
        LDD  R1, 0x14(R6)
        SHL  R3, 0x10
        JN   rn14
        IADD R4, R5, 0xC13D
rn14:
        SWAP R3, R5
        LDM  R7, 0x2
rn15:
        SWAP R1, R1
        IN   R5
        SHR  R4, 0x9
        STD  R2, 0x25(R6)
        JN   rn17
        OUT  R7
rn17:
        SHR  R3, 0x1A
        PUSH R3
        CMP  R0, R5
        ADD  R2, R3, R5
        POP  R4
        IADD R1, R5, 0x701C
        IADD R7, R7, -0x1
        JZ   rn16
        JMP  rn15
rn16:
        STD  R1, 0x1E(R6)
        SHR  R1, 0x13
        PUSH R2
        POP  R4
        IADD R1, R0, 0x3445
        SUB  R5, R2, R5
        CALL rs1
        JN   rn18
        SUB  R1, R6, R4
rn18:
        PUSH R2
        MOV  R1, R2
        SUB  R3, R5, R7
        OUT  R5
        POP  R4
        ADD  R4, R4, R7
        SWAP R1, R3
        LDM  R7, 0x6
rn19:
        SHR  R4, 0x1C
        CALL rs1
        LDD  R1, 0x31(R6)
        IADD R7, R7, -0x1
        JZ   rn20
        JMP  rn19
rn20:
        PUSH R7
        LDD  R4, 0x23(R6)
        POP  R3
        IADD R1, R6, 0x24
        LDM  R2, 0xFFFF
        LDM  R5, 0xFFC0
        LDD  R2, 0x1(R1)
        CMP  R2, R7
        SETC
        SHL  R1, 0x8
        JC   rn21
        ADD  R3, R4, R4
        STD  R5, 0x3B(R6)
rn21:
        SHL  R3, 0xF
        CALL rs1
        PUSH R0
        ADD  R2, R1, R4
        POP  R4
        AND  R3, R7, R7
        STD  R4, 0x19(R6)
        SETC
        INT  0
        PUSH R5
        POP  R1
        STD  R5, 0x37(R6)
        SHL  R2, 0x17
        LDD  R2, 0x33(R6)
        INT  1
        PUSH R4
        INC  R1
        SUB  R4, R4, R6
        POP  R5
        AND  R5, R0, R5
        SHL  R1, 0x9
        JN   rn22
        ADD  R4, R4, R2
        OUT  R5
rn22:
        STD  R4, 0x2B(R6)
        IN   R2
        CMP  R0, R0
        INC  R2
        LDD  R3, 0xE(R6)
        PUSH R1
        SETC
        STD  R0, 0x2B(R6)
        POP  R1
        IN   R5
        CALL rs1
        INT  0
        NOP
        PUSH R3
        CMP  R5, R3
        LDM  R5, 0xCF0
        POP  R5
        JN   rn23
        ADD  R4, R0, R2
        ADD  R5, R0, R7
rn23:
        CMP  R0, R2
        AND  R5, R4, R2
        JZ   rn24
        LDD  R4, 0x36(R6)
        SHR  R5, 0x1F
        IN   R1
rn24:
        INC  R2
        INT  0
        JZ   rn25
        AND  R1, R0, R3
        SUB  R4, R6, R4
        NOP
        IN   R1
rn25:
        SETC
        IADD R3, R6, 0x15
        LDM  R5, 0x24
        STD  R1, 0xF(R3)
        STD  R4, 0x1B(R6)
        INC  R3
        INC  R1
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        PUSH R3
        SHL  R1, 0x12
        SHR  R3, 0xC
        LDD  R2, 0x1F(R6)
        POP  R3
        AND  R3, R2, R6
        JZ   rn26
        MOV  R5, R0
        OUT  R2
        SWAP R3, R5
        MOV  R3, R2
rn26:
        OUT  R4
        SETC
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
0xCF816925
0xACAB8D1E
0xAF671960
0xACAE1CC5
0xE0B3DEB7
0x3A3695AF
0x2EF2B663
0x604B3F31
0x7E016E29
0x0FA4A3A3
0xD60D457C
0xD6D75EB1
0x761B818E
0x860066FD
0x1FE7154A
0x990C638F
0x8DE826F4
0x676A6125
0xF32A17BD
0xAE4069E9
0x2CEE6432
0x1665F177
0x9DFEF288
0x8AC08336
0x269E02C2
0x424267BE
0x8F8315D2
0x3E787910
0xE444AE46
0x83F67DC9
0xE51C790B
0xEE69C906
0x30E846F3
0x0FF07C33
0x7410365F
0xCEC3F72B
0x529622C6
0x46DA90B9
0x78868695
0xE35A7F74
0xB43BFF11
0xCF75DB59
0x90FD3A5F
0x9122E6D1
0x187B1000
0x1582F2E5
0x2895EE19
0x96B84594
0x1C45C326
0xA82A20EE
0xFA1321B9
0x2239D6BE
0xF9CFC7A2
0x61767C46
0x8DF64B43
0x69BF9144
0xCC899FEE
0xEBF9883E
0x253A7FA5
0x5E2FA947
0x3703DB0D
0x742E94FE
0xE85A1E7F
0xAAF55DE9
