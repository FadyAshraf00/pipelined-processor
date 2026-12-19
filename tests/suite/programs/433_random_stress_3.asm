; ==========================================================================
; Program 433: Random stress 3
; Family: random   variant: -
; IN.PORT = 6ADFE070
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=90E  R2=34  R3=1F63B09F  R4=3EC7613  R5=1F63A68B  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(7): 0 6ADFE070 90E 34 1F63B09F 3EC7613 1F63A68B
;   instructions executed: 285
; ==========================================================================
; Random stress 3
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x56C0
        LDM  R2, 0xC160
        LDM  R3, 0x27C4
        LDM  R4, 0xC8DD
        LDM  R5, 0x72CC
        JN   rn1
        IADD R3, R7, 0x64A6
        INC  R4
        INC  R1
        SUB  R4, R3, R4
rn1:
        SHR  R4, 0x2
        LDD  R1, 0x39(R6)
        JC   rn2
        SUB  R2, R7, R7
        SUB  R5, R5, R5
        INC  R1
        ADD  R4, R6, R6
rn2:
        IADD R3, R6, 0x18
        LDM  R4, 0x33
        LDM  R5, 0xFFF7
        LDD  R4, 0x6(R3)
        LDD  R2, 0x10(R6)
        CMP  R7, R1
        SHR  R1, 0x14
        JN   rn3
        NOP
        OUT  R0
rn3:
        AND  R4, R6, R1
        IN   R4
        CALL rs1
        INC  R2
        SHL  R3, 0x1
        JZ   rn4
        STD  R3, 0x3A(R6)
        SHR  R4, 0x6
        IN   R5
rn4:
        MOV  R5, R5
        SHL  R4, 0x18
        SUB  R4, R5, R4
        SUB  R3, R6, R3
        SUB  R1, R7, R1
        SHR  R3, 0x8
        SUB  R2, R7, R2
        ADD  R4, R4, R5
        JN   rn5
        SETC
        LDD  R1, 0x31(R6)
        MOV  R1, R1
        ADD  R2, R6, R7
rn5:
        JC   rn6
        SUB  R2, R2, R5
rn6:
        STD  R4, 0x26(R6)
        LDM  R2, 0x651E
        SHR  R4, 0x16
        STD  R0, 0x14(R6)
        IADD R1, R6, 0x1D
        LDM  R4, 0x52
        STD  R6, 0x4(R1)
        JMP  rn7
        SHL  R4, 0x10
        STD  R4, 0x28(R6)
rn7:
        IADD R2, R6, 0x17
        LDM  R1, 0xFFE2
        LDD  R4, 0x1(R2)
        STD  R2, 0x16(R6)
        CALL rs3
        PUSH R6
        NOT  R2
        SUB  R5, R5, R3
        POP  R2
        JN   rn8
        LDD  R5, 0x32(R6)
        LDM  R1, 0xA12A
        SUB  R2, R1, R7
        STD  R2, 0x2E(R6)
rn8:
        CALL rs1
        LDM  R7, 0x5
rn9:
        IADD R4, R6, 0x1A
        LDM  R3, 0x28
        LDM  R3, 0x8
        STD  R2, 0x8(R4)
        NOP
        MOV  R4, R3
        INT  0
        SHL  R5, 0x11
        IN   R5
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        PUSH R0
        LDD  R2, 0x31(R6)
        NOP
        POP  R5
        PUSH R7
        POP  R4
        CALL rs2
        JZ   rn11
        SWAP R1, R4
        SWAP R3, R5
        LDD  R5, 0x16(R6)
rn11:
        IADD R5, R6, 0x5
        LDD  R3, 0x3(R5)
        AND  R5, R5, R0
        STD  R4, 0x33(R6)
        LDD  R1, 0x12(R6)
        STD  R1, 0x9(R6)
        CMP  R7, R3
        PUSH R7
        STD  R4, 0x18(R6)
        POP  R5
        NOT  R4
        CMP  R4, R0
        NOT  R3
        ADD  R3, R4, R7
        SUB  R2, R3, R4
        IADD R1, R6, 0xE
        LDM  R5, 0x62
        LDM  R2, 0x33
        STD  R1, 0x9(R1)
        JC   rn12
        SHR  R4, 0x3
        IADD R5, R3, 0xF5EC
        INC  R2
rn12:
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        SETC
        SUB  R4, R7, R2
        ADD  R2, R2, R7
        INT  1
        MOV  R2, R1
        IADD R5, R6, 0x7
        LDD  R1, 0x1(R5)
        PUSH R6
        INC  R4
        SHL  R1, 0x4
        POP  R5
        INC  R3
        RET
rs2:
        LDM  R5, 0x7A03
        SETC
        RET
rs3:
        OUT  R5
        PUSH R5
        POP  R3
        CMP  R1, R0
        IADD R2, R6, 0xE
        STD  R6, 0x3(R2)
        IADD R5, R6, 0x1A
        LDM  R2, 0xFFF6
        LDM  R4, 0x56
        STD  R5, 0xF(R5)
        INC  R3
        STD  R2, 0x6(R6)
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
0xDE7C6D94
0x50EE532D
0xEC215978
0xDAB6754E
0x11FADEE4
0x92B99532
0xE733BAF4
0xB15D7277
0x4E09C4F6
0xA6516BA2
0xA118C7D0
0x120213B7
0x39AF456C
0x36B3AC59
0x220A05F6
0x0FB4472A
0xA29A074C
0x4C48681B
0x59B98A9B
0x0C50A283
0xC41C9F4E
0x826DC242
0x56BEBF8A
0x8AFEB4FB
0x792AD265
0x54ED869F
0x81A3AE51
0x828CBC79
0x1805BF46
0x9B3208EB
0x33D6BDC5
0xB83A3CA4
0xAB43AF71
0x084137EB
0x52F32317
0x76482237
0x137ADE02
0xF5DE5EAA
0xD469BBAF
0x9611D28F
0xEC6392A1
0x2E513407
0xDD51619E
0x3D2A4762
0x6EA0BEAC
0x772DD202
0x88FAB397
0xF7F69EBE
0x2CF95FA5
0x25C9A3A1
0x3244EA0C
0xD36C495F
0xBD175011
0x73E15DFA
0x37317F87
0xAC8F3266
0xA82934AC
0x86A8D43F
0x9972DBA3
0x8EB46F7C
0x5422497D
0xEA92E75A
0x104095EB
0x00EDF619
