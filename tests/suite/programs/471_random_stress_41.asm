; ==========================================================================
; Program 471: Random stress 41
; Family: random   variant: -
; IN.PORT = BB8B6C62
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=21D  R2=13  R3=92C  R4=19AF8  R5=633E0000  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(10): BC293305 92B 92B E712130F E712130F 21D 13 92C 19AF8 633E0000
;   instructions executed: 350
; ==========================================================================
; Random stress 41
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x2351
        LDM  R2, 0x62AA
        LDM  R3, 0xA196
        LDM  R4, 0x648E
        LDM  R5, 0xC57F
        IN   R4
        PUSH R6
        IN   R5
        INC  R5
        POP  R3
        INC  R3
        CALL rs1
        IADD R3, R6, 0x2A
        STD  R2, 0xC(R3)
        SUB  R5, R1, R5
        JMP  rn1
        NOP
        INC  R4
        LDM  R3, 0x359F
        SWAP R2, R4
rn1:
        SWAP R2, R3
        IADD R1, R6, 0xE
        STD  R0, 0x5(R1)
        LDD  R1, 0x14(R6)
        NOT  R3
        SHL  R3, 0x10
        ADD  R4, R1, R1
        JC   rn2
        SWAP R2, R5
        STD  R7, 0xA(R6)
rn2:
        LDM  R5, 0xABC5
        PUSH R0
        POP  R1
        PUSH R4
        SHL  R3, 0x19
        SUB  R2, R3, R5
        SHR  R4, 0xD
        POP  R2
        SHR  R4, 0x9
        STD  R5, 0x9(R6)
        JN   rn3
        SHL  R2, 0xC
        NOP
        NOT  R4
rn3:
        IADD R3, R6, 0x29
        LDM  R2, 0x1D
        LDD  R3, 0xF(R3)
        NOP
        SUB  R3, R7, R3
        PUSH R0
        LDD  R3, 0x1B(R6)
        NOT  R2
        POP  R2
        STD  R5, 0xF(R6)
        INC  R2
        PUSH R2
        SWAP R1, R3
        ADD  R1, R3, R4
        LDD  R4, 0x1C(R6)
        POP  R2
        JZ   rn4
        MOV  R3, R3
        NOT  R5
        IN   R3
        AND  R5, R1, R2
rn4:
        IN   R2
        IADD R1, R6, 0x21
        LDD  R2, 0x7(R1)
        PUSH R1
        IADD R2, R0, 0x1D7C
        ADD  R1, R1, R2
        AND  R2, R1, R5
        POP  R3
        JZ   rn5
        CMP  R2, R0
        IN   R1
        OUT  R4
        NOT  R4
rn5:
        MOV  R3, R0
        SUB  R1, R7, R1
        LDM  R5, 0xDBA9
        JZ   rn6
        STD  R2, 0x26(R6)
        STD  R2, 0x3D(R6)
        NOP
rn6:
        PUSH R2
        ADD  R2, R6, R7
        POP  R5
        LDD  R1, 0x3C(R6)
        SETC
        SHR  R4, 0x8
        PUSH R5
        STD  R2, 0x3E(R6)
        POP  R1
        INC  R2
        IADD R4, R6, 0x1
        LDM  R5, 0x3A
        STD  R2, 0x1(R4)
        INT  1
        STD  R6, 0x25(R6)
        CALL rs1
        SETC
        CALL rs2
        CMP  R2, R7
        SHR  R4, 0xD
        SHL  R4, 0xF
        STD  R6, 0x3A(R6)
        LDD  R2, 0x18(R6)
        IADD R5, R6, 0x22
        LDM  R4, 0x5B
        STD  R7, 0x9(R5)
        JC   rn7
        AND  R3, R5, R6
        NOT  R5
        MOV  R5, R1
rn7:
        IADD R4, R7, 0xE4E8
        NOT  R4
        IN   R5
        MOV  R1, R3
        CALL rs2
        IADD R5, R6, 0xE
        LDM  R4, 0x61
        LDD  R4, 0xE(R5)
        LDD  R5, 0x24(R6)
        IADD R2, R6, 0x12
        LDM  R5, 0xFFF7
        LDM  R1, 0x17
        STD  R6, 0x2(R2)
        ADD  R1, R1, R2
        MOV  R3, R4
        SETC
        PUSH R6
        STD  R5, 0x17(R6)
        POP  R3
        SUB  R2, R4, R2
        LDD  R3, 0x3B(R6)
        NOT  R2
        IADD R4, R6, 0x28
        STD  R3, 0x5(R4)
        JC   rn8
        ADD  R1, R4, R3
        LDD  R1, 0x2A(R6)
        NOT  R4
        ADD  R4, R2, R6
rn8:
        LDD  R4, 0x34(R6)
        STD  R1, 0x1E(R6)
        STD  R1, 0x38(R6)
        STD  R2, 0x12(R6)
        LDM  R7, 0x2
rn9:
        AND  R4, R2, R3
        LDD  R4, 0x30(R6)
        SWAP R2, R5
        ADD  R4, R4, R6
        STD  R2, 0x2F(R6)
        OUT  R4
        LDM  R4, 0xD915
        IADD R1, R6, 0x3
        LDD  R5, 0x2(R1)
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        PUSH R1
        SWAP R4, R1
        POP  R3
        CALL rs1
        NOT  R4
        JC   rn11
        INC  R1
rn11:
        LDM  R7, 0x2
rn12:
        INT  1
        IADD R3, R6, 0x13
        LDD  R2, 0x2(R3)
        CMP  R4, R4
        IADD R7, R7, -0x1
        JZ   rn13
        JMP  rn12
rn13:
        IADD R3, R7, 0xB21
        ADD  R1, R3, R4
        JN   rn14
        INC  R2
        NOP
        LDD  R3, 0x29(R6)
rn14:
        ADD  R5, R1, R5
        PUSH R7
        SUB  R3, R3, R5
        POP  R2
        SWAP R2, R4
        PUSH R5
        LDD  R4, 0x2F(R6)
        SHL  R5, 0x11
        NOP
        POP  R3
        CALL rs1
        PUSH R3
        NOT  R3
        POP  R4
        ADD  R3, R4, R0
        IADD R3, R6, 0x2C
        LDM  R2, 0x13
        STD  R4, 0xD(R3)
        INT  0
        SHR  R4, 0xE
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INT  1
        SETC
        RET
rs2:
        IADD R1, R6, 0x2B
        LDD  R5, 0x8(R1)
        NOP
        PUSH R0
        LDD  R3, 0x32(R6)
        SUB  R3, R5, R3
        POP  R3
        OUT  R1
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
0x6D0DA689
0x9E366597
0x4CC204EE
0x7E707C81
0xF43734D6
0x66BE2F82
0x90391EE3
0x78B86EAB
0xA7803B80
0x337D26C7
0x64DF0D98
0xDC30E01C
0x067F4BE4
0xDE58332C
0x92B8BB16
0x8101772B
0x884F4D11
0xEC2BD873
0x9C1C45C5
0xB4D6BFB2
0xB65FECB1
0xBD2D3EAF
0x16F22EA3
0x6F71213C
0x78686238
0xB9DBEAD1
0xB17E5054
0x0D97A28B
0xBC293305
0xBC4DC9B8
0xB78D335E
0xB1F6AC4D
0x8CED19A7
0x6D82075F
0x0B532A6A
0x1B1241FA
0x675AADBA
0x942D7C64
0x358A57E5
0x365B6452
0xA2C96C10
0xBF4F5732
0x5E3B7B88
0x18BCDB57
0x0762FFC5
0x8469A357
0x415F3624
0x5E36AE93
0xE7120A0F
0x13B9C6D5
0x4045BD56
0x3D4F16DD
0x02C3247B
0x4AC6AB3C
0x94AE5F99
0x48C99122
0x3C1B3527
0xE8963D28
0xFE419458
0x525A6C11
0x67B94C64
0x85179E9A
0xB20193D8
0x6D3A4BED
