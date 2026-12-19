; ==========================================================================
; Program 450: Random stress 20
; Family: random   variant: -
; IN.PORT = 8BB441E0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=6FE284B2  R2=0  R3=6FE284B2  R4=8BB441E0  R5=8BB441E0  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): FFFF8CAA 744BBE2B 6FE284B2 0 6FE284B2 8BB441E0 8BB441E0
;   instructions executed: 188
; ==========================================================================
; Random stress 20
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x10CA
        LDM  R2, 0x38B
        LDM  R3, 0x2ADD
        LDM  R4, 0x8CAA
        LDM  R5, 0x6A1
        SHL  R1, 0x18
        CMP  R3, R0
        SUB  R1, R1, R1
        IADD R2, R6, 0x18
        LDM  R3, 0x1F
        STD  R3, 0xA(R2)
        ADD  R5, R6, R6
        JMP  rn1
        LDD  R3, 0x3B(R6)
rn1:
        SWAP R5, R2
        ADD  R5, R5, R4
        PUSH R1
        STD  R3, 0x5(R6)
        CMP  R7, R0
        SETC
        POP  R3
        INT  0
        CALL rs1
        LDD  R3, 0x10(R6)
        PUSH R0
        IADD R3, R0, 0x9292
        POP  R5
        CALL rs1
        PUSH R3
        POP  R1
        OUT  R4
        SWAP R1, R3
        SWAP R4, R5
        AND  R3, R7, R2
        IADD R4, R6, 0x1
        LDM  R5, 0x2F
        STD  R3, 0xF(R4)
        PUSH R2
        MOV  R3, R7
        POP  R4
        STD  R2, 0x2E(R6)
        PUSH R1
        SETC
        SUB  R5, R5, R2
        POP  R4
        SWAP R1, R2
        JN   rn2
        AND  R3, R4, R7
        ADD  R3, R3, R7
rn2:
        ADD  R2, R3, R7
        LDD  R5, 0x2C(R6)
        NOT  R5
        NOP
        ADD  R5, R5, R7
        JC   rn3
        STD  R0, 0x2F(R6)
        IADD R2, R0, 0xFA27
        IN   R5
        NOT  R1
rn3:
        STD  R2, 0x1A(R6)
        IADD R1, R1, 0x30CF
        SWAP R1, R1
        JMP  rn4
        MOV  R2, R4
        INC  R5
        SETC
        IADD R5, R0, 0x2F9C
rn4:
        IN   R1
        IADD R3, R6, 0x2C
        LDM  R4, 0xB
        LDD  R5, 0x4(R3)
        INT  0
        JN   rn5
        LDM  R2, 0x8B0B
rn5:
        SWAP R2, R4
        CALL rs1
        OUT  R1
        NOP
        IADD R5, R2, 0x388
        JC   rn6
        STD  R2, 0x3F(R6)
        LDD  R2, 0x29(R6)
        CMP  R5, R5
        SETC
rn6:
        JZ   rn7
        MOV  R2, R7
        LDD  R4, 0x2E(R6)
rn7:
        LDD  R5, 0x2E(R6)
        IN   R5
        PUSH R2
        POP  R5
        CALL rs1
        INT  0
        PUSH R7
        POP  R4
        IADD R4, R3, 0x8C7D
        SETC
        LDM  R2, 0xA2AE
        SWAP R5, R3
        IADD R1, R6, 0x11
        LDM  R3, 0x54
        STD  R1, 0x3(R1)
        JZ   rn8
        IADD R5, R0, 0x1D3B
rn8:
        JN   rn9
        IN   R1
        SUB  R1, R4, R1
        STD  R2, 0x25(R6)
rn9:
        SHR  R5, 0x1E
        INC  R3
        IN   R1
        ADD  R2, R4, R0
        LDD  R5, 0x20(R6)
        ADD  R2, R5, R4
        AND  R4, R7, R1
        ADD  R4, R3, R5
        SHR  R3, 0xD
        IN   R2
        SWAP R4, R3
        PUSH R3
        SWAP R4, R2
        POP  R1
        STD  R0, 0x15(R6)
        SETC
        INC  R5
        IN   R5
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SUB  R1, R2, R1
        STD  R4, 0xF(R6)
        INC  R2
        JN   rn10
        ADD  R2, R0, R6
        STD  R1, 0x25(R6)
rn10:
        CMP  R4, R4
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
0x1250725D
0x40BF646B
0x6DCC92B5
0x6915E0A4
0xA3570A6C
0xC0DB5AC4
0xA0B68366
0x13B485B8
0xF2D8E813
0x05003A21
0x398CAFB7
0x216BDE07
0xBD6432B9
0x776E34EC
0x53BCC292
0xF5AE5E96
0xC03A767E
0x3071E7F8
0xF981E996
0x33CAB760
0xCC8E161C
0x0F4148DA
0xEDD4DC81
0xE2702EB0
0x544D9EE2
0x5191E7A9
0x57A02660
0x7A9080E4
0x11BA7998
0xF5978387
0xBD96F507
0x2C4D4DE0
0x6FE2845D
0x84372158
0x77115F7F
0x53D6B111
0x6606A1C7
0x8F0142FF
0x07E7D5FC
0xBC91D394
0x7FED46EE
0xEBBB0EE9
0x03C3D57D
0x727509BA
0xA363EEF4
0x3C51D87C
0xC449D2BC
0x92FB2F44
0x0AF71CCF
0x380B8AB9
0x13A1DF32
0xE7B66C34
0x8A3B09B2
0x5F988D9F
0xB8165E95
0xF2F4BAA7
0xA63F7F6A
0x327C6B4A
0x7DAAA108
0x82FCCED9
0x88B64A0A
0xFB35F985
0x0B42A1E0
0xD9AD02C4
