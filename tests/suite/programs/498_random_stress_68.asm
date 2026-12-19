; ==========================================================================
; Program 498: Random stress 68
; Family: random   variant: -
; IN.PORT = 665F5BF5
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=665F5BF5  R2=FFFD4000  R3=25  R4=FFFFFFC4  R5=92B  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(10): FFFFFFEE 88C787F5 0 0 0 665F5BF5 FFFD4000 25 FFFFFFC4 92B
;   instructions executed: 269
; ==========================================================================
; Random stress 68
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xD73A
        LDM  R2, 0x1522
        LDM  R3, 0xCB4A
        LDM  R4, 0x366F
        LDM  R5, 0x811D
        LDD  R1, 0x30(R6)
        LDM  R7, 0x3
rn1:
        STD  R2, 0x6(R6)
        CALL rs2
        INC  R5
        ADD  R1, R1, R5
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        JZ   rn3
        ADD  R2, R2, R3
        IADD R2, R2, 0x1898
        OUT  R5
        ADD  R4, R0, R4
rn3:
        IADD R4, R6, 0x15
        LDM  R3, 0xFFD3
        STD  R7, 0x3(R4)
        LDD  R2, 0x2E(R6)
        IADD R3, R6, 0x18
        LDD  R1, 0xF(R3)
        JZ   rn4
        SHR  R3, 0x5
        MOV  R3, R1
        INC  R5
rn4:
        JN   rn5
        NOP
rn5:
        IADD R4, R6, 0xFB41
        CMP  R2, R2
        JC   rn6
        STD  R2, 0x38(R6)
        SHL  R3, 0x7
        IADD R5, R5, 0x6D30
rn6:
        JN   rn7
        STD  R5, 0x21(R6)
        IN   R5
        ADD  R4, R3, R3
rn7:
        JC   rn8
        LDD  R4, 0x24(R6)
rn8:
        SETC
        OUT  R2
        IADD R1, R6, 0x1A
        LDD  R4, 0xB(R1)
        ADD  R3, R7, R3
        NOP
        PUSH R0
        OUT  R7
        ADD  R2, R2, R1
        STD  R0, 0x1D(R6)
        POP  R3
        PUSH R6
        IADD R1, R1, 0x7CD2
        POP  R4
        SUB  R3, R2, R3
        PUSH R0
        SUB  R5, R2, R5
        ADD  R2, R4, R3
        POP  R2
        SETC
        IADD R4, R6, 0x19
        LDM  R1, 0xFFC3
        LDM  R1, 0x5D
        STD  R1, 0x6(R4)
        OUT  R7
        PUSH R4
        AND  R1, R0, R6
        NOT  R5
        POP  R1
        JZ   rn9
        OUT  R7
        LDD  R4, 0x11(R6)
        SETC
rn9:
        JC   rn10
        AND  R3, R7, R1
        LDD  R5, 0x31(R6)
        NOP
rn10:
        NOP
        IADD R2, R2, 0x713B
        JN   rn11
        ADD  R2, R2, R3
        AND  R5, R7, R3
        NOT  R1
        SWAP R5, R4
rn11:
        IADD R5, R6, 0x21
        LDM  R1, 0x4F
        LDM  R3, 0xFFB4
        LDD  R2, 0xA(R5)
        IADD R3, R1, 0x355A
        SUB  R5, R3, R1
        MOV  R3, R4
        SUB  R1, R4, R2
        SETC
        SHR  R5, 0xC
        IADD R1, R6, 0x23
        LDM  R4, 0xFFE0
        LDM  R3, 0x1D
        LDD  R2, 0xF(R1)
        JZ   rn12
        SUB  R2, R5, R2
rn12:
        IADD R2, R6, 0x1D
        LDM  R3, 0xFFD8
        STD  R0, 0xF(R2)
        IADD R3, R6, 0x2C
        STD  R1, 0xC(R3)
        IADD R4, R5, 0xA94B
        SHR  R3, 0xE
        PUSH R1
        POP  R4
        LDM  R7, 0x4
rn13:
        LDD  R1, 0x24(R6)
        PUSH R2
        NOP
        AND  R5, R1, R6
        ADD  R5, R5, R2
        POP  R3
        MOV  R2, R1
        CALL rs2
        IADD R7, R7, -0x1
        JZ   rn14
        JMP  rn13
rn14:
        IN   R5
        INT  0
        IADD R3, R6, 0x0
        STD  R0, 0x3(R3)
        LDD  R5, 0x25(R6)
        IADD R1, R6, 0x2C
        LDM  R4, 0xFFD7
        LDD  R5, 0x7(R1)
        STD  R4, 0xD(R6)
        JC   rn15
        SUB  R2, R3, R1
        SHL  R2, 0xC
        IN   R3
rn15:
        IN   R1
        IADD R5, R6, 0x2B
        LDM  R4, 0xFFC4
        LDM  R3, 0x25
        STD  R6, 0xC(R5)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SHR  R4, 0x1F
        NOT  R1
        SUB  R1, R4, R6
        STD  R3, 0x25(R6)
        INT  0
        SUB  R3, R0, R3
        RET
rs2:
        NOT  R1
        ADD  R3, R0, R4
        IADD R4, R6, 0x2C
        LDM  R5, 0x50
        LDM  R5, 0xFFED
        STD  R6, 0xC(R4)
        PUSH R5
        POP  R3
        INC  R4
        RET
rs3:
        IADD R2, R6, 0x13
        LDM  R3, 0x2B
        LDM  R3, 0xFFFD
        STD  R2, 0xC(R2)
        LDD  R3, 0x2C(R6)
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
0xA77DDFF4
0x234381DC
0xA1B4C11B
0xB0018EF5
0x386559E1
0xA952EA56
0xDCD6FC98
0x11AD443C
0x91461822
0xA4092DA9
0x18C5B22F
0xE42A8B08
0x60E4F238
0xDA9633D1
0x0AD807C6
0x8CDF5965
0xB1652A28
0xA578967D
0xC96A1282
0xFA2B7F64
0xA79697A7
0xC6209CAF
0x990575AD
0xCF1BE373
0x83FA5FCE
0x98FAED31
0xC5CB4B4E
0x63D55A66
0x40F3F9FD
0x83E879D7
0x6ED2FFD6
0x4175FA42
0x9375B3CB
0xD0E7E4D9
0x8E959094
0x9D9AF790
0xEA2C919B
0x443CDD33
0x7A724536
0x3194242B
0x01EF844D
0x3C43B778
0x47774215
0xFA0A52D0
0xDA8C19CB
0xCFC7ECAC
0x88C787F5
0xE205A6CF
0x86CF18C8
0x132B37E5
0x76D37E35
0x84D7DC4E
0x634E9259
0x83E49B5C
0xCBE0B015
0xDF6078DA
0xA5166372
0x8D80BAE4
0x8029DDF7
0x5327903C
0x2AD5F32D
0x98944171
0x459468CD
0x60D2D74B
