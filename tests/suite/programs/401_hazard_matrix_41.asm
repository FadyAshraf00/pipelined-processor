; ==========================================================================
; Program 401: Hazard matrix 41
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=0  R2=7DC9AE89  R3=0  R4=0  R5=3EE4C894  R6=900  R7=1C05
;   SP=FFF  Flags(C N Z)=001  OUT(9): 2 3EE4E5F5 0 0 7DC9AE89 0 0 3EE4C894 1C05
;   instructions executed: 257
; ==========================================================================
; Hazard matrix 41
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0xFDD7
        LDM  R2, 0x4D2D
        LDM  R3, 0x6DA1
        LDM  R4, 0xD95
        LDM  R5, 0xC288
        LDM  R7, 0xCA16
        NOT  R2
        LDM  R4, 0xAAB6
        LDM  R7, 0x0
        JZ   hz1
        LDM  R7, 0x77
hz1:
        STD  R7, 0xB00(R0)
        IN   R7
        LDM  R3, 0x6F2
        LDD  R3, 0x1(R6)
        LDD  R5, 0x6(R6)
        AND  R5, R7, R4
        STD  R5, 0xB01(R0)
        SHL  R7, 0xB
        LDM  R4, 0xA9FC
        LDD  R2, 0x19(R6)
        AND  R4, R5, R7
        STD  R4, 0xB02(R0)
        LDM  R4, 0xFFFF
        LDM  R2, 0x3F13
        IADD R5, R4, 0xA6
        LDM  R2, 0x0
        JN   hz2
        LDM  R2, 0x77
hz2:
        STD  R2, 0xB03(R0)
        IN   R3
        ADD  R2, R2, R3
        STD  R2, 0xB04(R0)
        IN   R3
        IADD R1, R2, 0x9372
        LDD  R2, 0x9(R3)
        STD  R2, 0xB05(R0)
        LDM  R7, 0x8000
        LDM  R3, 0x8216
        INC  R7
        LDM  R5, 0x604B
        LDM  R2, 0x0
        JC   hz3
        LDM  R2, 0x77
hz3:
        STD  R2, 0xB06(R0)
        LDM  R3, 0x929
        ADD  R1, R1, R2
        MOV  R7, R1
        STD  R5, 0x3(R3)
        LDD  R3, 0xA9F(R0)
        NOT  R3
        STD  R3, 0xB07(R0)
        SHL  R3, 0xA
        MOV  R7, R4
        MOV  R1, R7
        NOP
        JC   hz4
        LDM  R2, 0x77
hz4:
        STD  R2, 0xB08(R0)
        LDM  R2, 0xBADD
        SWAP R2, R3
        STD  R3, 0xB09(R0)
        STD  R2, 0xB0A(R0)
        ADD  R7, R6, R0
        STD  R1, 0xC(R7)
        SHR  R2, 0x16
        ADD  R1, R7, R5
        ADD  R5, R5, R4
        MOV  R3, R1
        AND  R1, R7, R2
        STD  R1, 0xB0B(R0)
        IN   R3
        STD  R5, 0x8(R3)
        SHR  R7, 0x1A
        IADD R3, R1, 0x8556
        AND  R4, R4, R7
        STD  R4, 0xB0C(R0)
        SHR  R5, 0x13
        INT  0
        INC  R5
        STD  R5, 0xB0D(R0)
        INC  R5
        NOP
        ADD  R4, R7, R7
        ADD  R3, R7, R3
        OUT  R5
        SHL  R3, 0x11
        LDM  R2, 0x9554
        LDM  R5, 0x5B63
        LDM  R5, 0xEA43
        SUB  R5, R3, R7
        STD  R5, 0xB0E(R0)
        INC  R7
        NOP
        MOV  R5, R3
        MOV  R4, R3
        INC  R7
        STD  R7, 0xB0F(R0)
        LDD  R5, 0xA94(R0)
        LDD  R7, 0x1C(R6)
        LDD  R4, 0x1(R6)
        ADD  R7, R2, R7
        LDD  R4, 0xE(R5)
        STD  R4, 0xB10(R0)
        MOV  R4, R6
        SWAP R7, R4
        MOV  R4, R5
        LDM  R2, 0x825D
        LDD  R2, 0x6(R7)
        STD  R2, 0xB11(R0)
        LDD  R4, 0xA9F(R0)
        MOV  R3, R7
        SUB  R7, R4, R7
        STD  R7, 0xB12(R0)
        MOV  R2, R6
        IADD R3, R7, 0x221D
        STD  R5, 0x2(R2)
        AND  R5, R4, R4
        NOP
        NOP
        MOV  R4, R2
        LDM  R7, 0x0
        JN   hz5
        LDM  R7, 0x77
hz5:
        STD  R7, 0xB13(R0)
        LDD  R5, 0xA8B(R0)
        SWAP R5, R2
        STD  R2, 0xB14(R0)
        STD  R5, 0xB15(R0)
        IADD R5, R3, 0xAFA7
        ADD  R3, R4, R1
        STD  R5, 0x31(R6)
        SHL  R3, 0x5
        MOV  R5, R4
        ADD  R7, R5, R3
        STD  R7, 0xB16(R0)
        SUB  R2, R5, R5
        IADD R4, R2, 0x63A9
        STD  R4, 0xB17(R0)
        SWAP R2, R3
        IADD R7, R5, 0xEE2A
        SWAP R4, R3
        STD  R4, 0xB18(R0)
        STD  R3, 0xB19(R0)
        SWAP R4, R1
        IADD R1, R7, 0xAC1B
        LDM  R3, 0x7129
        IADD R7, R5, 0x1C37
        AND  R5, R2, R4
        STD  R5, 0xB1A(R0)
        AND  R4, R7, R7
        NOP
        MOV  R2, R1
        LDM  R3, 0xEAF1
        MOV  R1, R4
        STD  R1, 0xB1B(R0)
        LDM  R4, 0x6EFE
        ADD  R5, R2, R3
        IADD R2, R2, 0x78BF
        PUSH R4
        POP  R7
        STD  R7, 0xB1C(R0)
        IADD R5, R7, 0x2E23
        NOP
        NOT  R5
        STD  R5, 0xB1D(R0)
        LDD  R0, 0xA89(R0)
        ADD  R5, R3, R7
        IADD R3, R2, 0x39BE
        ADD  R1, R0, R5
        LDM  R0, 0
        CMP  R7, R1
        LDM  R4, 0x0
        JZ   hz6
        LDM  R4, 0x1
hz6:
        STD  R4, 0xB1E(R0)
        LDD  R0, 0xA9D(R0)
        ADD  R7, R3, R0
        LDM  R0, 0
        LDD  R4, 0x4(R6)
        SHL  R7, 0x1E
        STD  R7, 0xB1F(R0)
        MOV  R3, R2
        MOV  R4, R1
        STD  R3, 0x19(R6)
        SHL  R4, 0xA
        IADD R5, R3, 0x81A7
        SHL  R4, 0x18
        STD  R4, 0xB20(R0)
        INC  R5
        MOV  R4, R1
        INT  1
        LDM  R3, 0x0
        JC   hz7
        LDM  R3, 0x77
hz7:
        STD  R3, 0xB21(R0)
        LDD  R4, 0xA9B(R0)
        LDD  R3, 0x9(R6)
        LDD  R1, 0x1E(R6)
        MOV  R7, R3
        OUT  R4
        SHR  R5, 0x1C
        NOT  R5
        STD  R5, 0xB22(R0)
        SWAP R4, R2
        LDD  R7, 0x1(R6)
        NOP
        LDD  R5, 0x1D(R6)
        ADD  R7, R5, R4
        STD  R7, 0xB23(R0)
        PUSH R3
        POP  R7
        LDD  R1, 0x1(R6)
        LDD  R5, 0x1E(R6)
        OUT  R7
        IN   R7
        IADD R5, R2, 0xE29F
        STD  R1, 0xD(R7)
        SWAP R7, R4
        ADD  R2, R5, R2
        NOP
        SHR  R4, 0x18
        STD  R4, 0xB24(R0)
        INC  R7
        AND  R4, R7, R1
        STD  R4, 0xB25(R0)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        OUT  R7
        HLT

hz_add: ADD  R5, R1, R2
        RET
hz_ld:  LDD  R7, 0x5(R6)
        RET
hz_nest: PUSH R1
        LDM  R1, 0x1234
        CALL hz_add
        POP  R1
        MOV  R4, R5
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
.ORG A80
0x0000092D
0x91FDFAA5
0x0000093F
0xC05761B9
0x0000092D
0x84784C0B
0x0000090C
0xE36D8169
0x00000932
0xF8464ED4
0x00000929
0x7E601855
0x00000936
0x1CF643B3
0x0000091C
0x2CB52EE6
0x00000903
0x8545A3AF
0x0000093F
0xB4170607
0x00000909
0x1EAE5AC2
0x00000918
0x38633013
0x00000940
0x4468551D
0x0000090B
0x3EE4E5F5
0x00000905
0xBA46B750
0x00000936
0x0DC71F89
