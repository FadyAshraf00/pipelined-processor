; ==========================================================================
; Program 389: Hazard matrix 29
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=C808D596  R2=8580  R3=C840  R4=EFC6E7A0  R5=42C0  R6=900  R7=8580
;   SP=FFF  Flags(C N Z)=000  OUT(7): FFFFD505 C808D596 8580 C840 EFC6E7A0 42C0 8580
;   instructions executed: 263
; ==========================================================================
; Hazard matrix 29
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x96A8
        LDM  R2, 0x9B86
        LDM  R3, 0xC37D
        LDM  R4, 0x4F18
        LDM  R5, 0x3DC2
        LDM  R7, 0xBA6C
        PUSH R6
        LDM  R5, 0x5025
        POP  R1
        STD  R4, 0x1(R1)
        SHR  R1, 0x17
        NOP
        MOV  R2, R4
        LDM  R4, 0x1AA8
        SUB  R2, R1, R5
        STD  R2, 0xB00(R0)
        SWAP R5, R3
        LDD  R3, 0xD(R6)
        ADD  R7, R4, R5
        STD  R7, 0xB01(R0)
        LDM  R3, 0x1
        LDM  R7, 0xF6D1
        NOT  R3
        LDM  R4, 0x589D
        LDM  R3, 0xCF46
        LDM  R7, 0xC9BD
        JZ   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB02(R0)
        LDM  R1, 0xA12E
        IADD R5, R4, 0x70EF
        LDM  R4, 0xE6AA
        IADD R4, R5, 0xB603
        AND  R3, R7, R1
        STD  R3, 0xB03(R0)
        IN   R5
        LDD  R1, 0x1A(R6)
        LDM  R4, 0x63BE
        LDD  R7, 0x14(R6)
        LDD  R2, 0x3(R5)
        STD  R2, 0xB04(R0)
        MOV  R1, R6
        SWAP R1, R7
        LDM  R5, 0xB0E2
        ADD  R3, R2, R4
        LDD  R2, 0xC(R7)
        STD  R2, 0xB05(R0)
        MOV  R1, R6
        SWAP R1, R4
        LDD  R7, 0x4(R6)
        STD  R3, 0x6(R4)
        NOT  R4
        ADD  R7, R3, R3
        IADD R3, R7, 0x8195
        LDM  R3, 0x5D57
        PUSH R4
        POP  R3
        STD  R3, 0xB06(R0)
        LDD  R0, 0xA91(R0)
        NOP
        LDM  R5, 0x87CD
        ADD  R4, R0, R1
        LDM  R0, 0
        LDD  R1, 0xD(R6)
        AND  R2, R4, R3
        STD  R2, 0xB07(R0)
        LDM  R7, 0x8000
        LDM  R1, 0x83FB
        SHL  R7, 0x12
        LDM  R2, 0x44F9
        LDM  R7, 0x650C
        MOV  R1, R2
        JC   hz2
        LDM  R4, 0x77
hz2:
        STD  R4, 0xB08(R0)
        ADD  R3, R6, R0
        IADD R7, R4, 0x43F6
        LDD  R2, 0xA(R6)
        ADD  R2, R5, R1
        LDD  R2, 0x9(R3)
        STD  R2, 0xB09(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB0A(R0)
        SHL  R1, 0xF
        SHL  R1, 0x11
        STD  R1, 0xB0B(R0)
        INC  R2
        ADD  R1, R7, R1
        SUB  R1, R2, R4
        STD  R1, 0xB0C(R0)
        AND  R2, R1, R4
        LDM  R2, 0x2FD3
        NOP
        LDM  R2, 0x409
        LDM  R4, 0x0
        JC   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB0D(R0)
        SWAP R3, R7
        MOV  R4, R5
        INC  R7
        STD  R7, 0xB0E(R0)
        SHL  R1, 0xF
        MOV  R4, R1
        STD  R4, 0xB0F(R0)
        LDD  R2, 0xA8E(R0)
        STD  R5, 0x5(R2)
        IN   R2
        IADD R7, R3, 0x302E
        LDM  R7, 0xDA3
        MOV  R7, R5
        IADD R7, R2, 0x6F6
        STD  R7, 0xB10(R0)
        SWAP R2, R1
        STD  R2, 0x3F(R6)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB11(R0)
        LDD  R1, 0xA91(R0)
        ADD  R7, R5, R1
        STD  R7, 0xB12(R0)
        SHL  R2, 0xD
        NOP
        MOV  R2, R4
        MOV  R2, R5
        JC   hz4
        LDM  R3, 0x77
hz4:
        STD  R3, 0xB13(R0)
        LDM  R0, 0x2686
        LDD  R7, 0xD(R6)
        ADD  R1, R5, R2
        ADD  R3, R2, R0
        LDM  R0, 0
        LDM  R5, 0x4D54
        STD  R3, 0x16(R6)
        MOV  R3, R6
        IADD R2, R2, 0x1DB0
        ADD  R4, R2, R5
        MOV  R4, R2
        LDD  R1, 0x5(R3)
        STD  R1, 0xB14(R0)
        IN   R5
        LDM  R2, 0xD4FF
        IADD R2, R3, 0xB72B
        NOT  R5
        STD  R5, 0xB15(R0)
        LDM  R2, 0x3301
        LDD  R3, 0xA(R6)
        NOP
        STD  R2, 0xE(R6)
        SHR  R7, 0xF
        LDM  R5, 0x25C7
        LDM  R2, 0x3D20
        MOV  R5, R2
        ADD  R3, R7, R4
        STD  R3, 0xB16(R0)
        IADD R2, R7, 0x6DB8
        INC  R2
        STD  R2, 0xB17(R0)
        SHL  R1, 0x14
        LDM  R4, 0x1587
        SWAP R7, R1
        STD  R7, 0xB18(R0)
        STD  R1, 0xB19(R0)
        NOT  R5
        MOV  R4, R7
        LDD  R2, 0x16(R6)
        LDD  R3, 0x1A(R6)
        PUSH R5
        POP  R2
        STD  R2, 0xB1A(R0)
        LDD  R2, 0xA8B(R0)
        IADD R4, R1, 0xA122
        LDD  R5, 0x14(R6)
        MOV  R3, R4
        AND  R7, R7, R2
        STD  R7, 0xB1B(R0)
        LDM  R5, 0xFFFF
        LDM  R3, 0xD88B
        ADD  R5, R5, R3
        LDM  R1, 0x2DF4
        MOV  R1, R2
        LDM  R3, 0x0
        JC   hz5
        LDM  R3, 0x77
hz5:
        STD  R3, 0xB1C(R0)
        IADD R7, R5, 0xFC7B
        OUT  R7
        SWAP R5, R7
        MOV  R7, R1
        NOP
        AND  R3, R5, R3
        STD  R3, 0xB1D(R0)
        LDM  R3, 0x1D41
        IADD R1, R2, 0xE24
        AND  R4, R3, R7
        STD  R4, 0xB1E(R0)
        LDD  R5, 0xA90(R0)
        IADD R3, R3, 0xAFCF
        ADD  R2, R3, R2
        STD  R4, 0x1(R5)
        MOV  R3, R6
        SWAP R3, R5
        ADD  R7, R2, R4
        LDD  R1, 0x1D(R6)
        ADD  R3, R7, R3
        STD  R3, 0x3(R5)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB1F(R0)
        STD  R4, 0xB20(R0)
        LDM  R5, 0x5AD5
        IADD R1, R1, 0xF0AE
        AND  R2, R5, R4
        STD  R2, 0xB21(R0)
        IADD R7, R1, 0x6F06
        NOP
        MOV  R1, R2
        SWAP R7, R4
        STD  R4, 0xB22(R0)
        STD  R7, 0xB23(R0)
        PUSH R1
        IADD R4, R3, 0xB5AF
        LDD  R7, 0x1B(R6)
        POP  R5
        NOP
        NOP
        LDD  R7, 0x4(R6)
        SHR  R5, 0xF
        STD  R5, 0xB24(R0)
        LDD  R0, 0xA9D(R0)
        ADD  R7, R2, R2
        NOP
        ADD  R4, R5, R0
        LDM  R0, 0
        SUB  R5, R4, R2
        STD  R5, 0xB25(R0)
        SWAP R5, R3
        ADD  R2, R1, R2
        ADD  R3, R7, R1
        SWAP R1, R5
        STD  R1, 0xB26(R0)
        STD  R5, 0xB27(R0)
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
0x0000093E
0x484E47D7
0x00000921
0x364271D4
0x0000092C
0x91FAEA96
0x00000935
0x4FAF9BDA
0x0000091C
0x0D5AEB3A
0x0000092A
0xC8090886
0x0000092F
0xB5CE6B65
0x00000904
0x4B7DDEC9
0x00000912
0xB9F1CA67
0x0000090F
0x31A06879
0x0000091E
0x44C24907
0x00000926
0x8AE4B811
0x0000092F
0x3042B980
0x00000925
0x9E233B89
0x0000093C
0xEFC6E7A0
0x00000918
0x0066AB9E
