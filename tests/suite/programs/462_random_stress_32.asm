; ==========================================================================
; Program 462: Random stress 32
; Family: random   variant: -
; IN.PORT = D498D4A4
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=3BB9A27  R2=926  R3=AD9CAD6E  R4=893CFB6B  R5=BF0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=010  OUT(21): FFFFF397 0 FFFFB027 39377619 A23DF5D3 5DC20A2C 65AC5658 56CE5FB7 893CFB6A 56CE5FB7 0 900 900 900 900 900 3BB9A27 926 AD9CAD6E 893CFB6B BF0
;   instructions executed: 301
; ==========================================================================
; Random stress 32
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xF397
        LDM  R2, 0x9F92
        LDM  R3, 0xB0E8
        LDM  R4, 0xB027
        LDM  R5, 0xF233
        CALL rs1
        SUB  R1, R6, R2
        PUSH R4
        POP  R1
        ADD  R5, R5, R3
        AND  R3, R2, R7
        JMP  rn1
        MOV  R5, R5
rn1:
        IADD R2, R6, 0x2D
        LDM  R1, 0xFFC1
        STD  R5, 0x6(R2)
        AND  R5, R1, R3
        PUSH R0
        OUT  R3
        POP  R1
        IADD R4, R6, 0xD
        LDD  R1, 0x3(R4)
        INT  1
        CALL rs1
        LDM  R1, 0x7B48
        IADD R2, R6, 0x19
        LDM  R1, 0x26
        STD  R7, 0x9(R2)
        SHR  R1, 0xF
        SWAP R3, R3
        JZ   rn2
        NOT  R5
        SHL  R4, 0x1F
        SHL  R2, 0x4
        SHR  R2, 0x8
rn2:
        IADD R1, R6, 0x3
        LDM  R5, 0xFFB4
        STD  R2, 0xF(R1)
        LDD  R2, 0x0(R6)
        SUB  R1, R1, R1
        AND  R1, R3, R1
        LDD  R1, 0x17(R6)
        LDD  R5, 0x15(R6)
        SETC
        PUSH R2
        POP  R5
        LDD  R2, 0x3C(R6)
        AND  R4, R1, R3
        IN   R3
        OUT  R2
        IN   R2
        SETC
        STD  R7, 0xE(R6)
        JN   rn3
        ADD  R5, R5, R7
        IN   R2
        NOP
rn3:
        JMP  rn4
        INC  R3
        STD  R3, 0xF(R6)
        INC  R1
        SUB  R2, R2, R1
rn4:
        SWAP R4, R5
        INC  R5
        CALL rs1
        ADD  R5, R3, R2
        IN   R3
        SHR  R4, 0x16
        AND  R3, R6, R3
        STD  R4, 0x15(R6)
        AND  R3, R3, R1
        PUSH R1
        SWAP R4, R3
        SETC
        NOT  R1
        POP  R4
        LDD  R2, 0x7(R6)
        INC  R4
        CALL rs1
        SUB  R3, R0, R0
        STD  R0, 0x2A(R6)
        CMP  R0, R1
        LDD  R1, 0x3A(R6)
        JC   rn5
        STD  R4, 0x3E(R6)
rn5:
        SUB  R3, R0, R3
        CALL rs1
        JZ   rn6
        NOT  R5
rn6:
        JMP  rn7
        STD  R3, 0x0(R6)
        IADD R3, R0, 0x9BA2
        ADD  R4, R4, R0
        LDD  R2, 0x2(R6)
rn7:
        PUSH R4
        ADD  R1, R0, R4
        POP  R1
        ADD  R1, R6, R5
        STD  R2, 0x1E(R6)
        PUSH R7
        POP  R3
        INT  0
        IADD R4, R6, 0x3
        STD  R7, 0x6(R4)
        CALL rs1
        LDM  R4, 0xD63E
        PUSH R1
        OUT  R2
        POP  R3
        CALL rs1
        JZ   rn8
        SHL  R3, 0x5
        OUT  R7
        SWAP R2, R4
rn8:
        NOP
        NOT  R1
        INC  R4
        JMP  rn9
        SHR  R1, 0x16
        SUB  R3, R6, R3
rn9:
        SETC
        LDD  R2, 0x20(R6)
        LDM  R7, 0x5
rn10:
        ADD  R1, R1, R2
        PUSH R5
        POP  R3
        OUT  R6
        IADD R7, R7, -0x1
        JZ   rn11
        JMP  rn10
rn11:
        IADD R2, R6, 0x26
        STD  R1, 0x0(R2)
        IADD R5, R7, 0xBF0
        ADD  R3, R3, R3
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        STD  R4, 0x10(R6)
        INC  R4
        INT  0
        PUSH R1
        STD  R1, 0x15(R6)
        OUT  R1
        POP  R1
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
0xF24090D9
0x6B9296B4
0xFC6B2806
0x7696F257
0x378EC3FF
0x29427D2F
0x21C29B94
0x893CFB6A
0x0C0D4C2F
0x1B4B897E
0x1D83F26A
0x66E43C0F
0x9450057C
0x660E6827
0x9C022D7D
0xE15E56F6
0x8B6857CD
0x945B0B9C
0x398E3AC6
0xE02BF3F2
0xD9EC1332
0xC21C4C76
0xE7E360FF
0xA23DF5D3
0xBFC47E90
0xBD37FBBD
0x18B030B6
0x429EAC3E
0x1AD19E21
0xAF30D215
0x1C426162
0x028DA5EB
0x454ECB93
0x1B089AA6
0x7AA95466
0xD83F9EF0
0x7B049D3E
0xE99AE480
0x2C25BE97
0x80A0A47A
0xCD8F9123
0x977E7B18
0xD3C62A14
0xD5038C8F
0xE0239480
0x59C10CD0
0x2C0D3CF3
0xE8F24A50
0xCDA7BC70
0xE383DC10
0xD7DDAC1F
0xEF6AD016
0xF5A09304
0xFB3E5853
0xCCE21B4F
0x948D8D9C
0x5D7E082E
0xF1E234FC
0x65AC5658
0xE5F984B9
0x39377619
0x8ECB9AF7
0xA858F1E8
0xBB6CFAD5
