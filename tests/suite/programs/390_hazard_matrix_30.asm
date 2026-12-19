; ==========================================================================
; Program 390: Hazard matrix 30
; Family: hazard   variant: -
; IN.PORT = 9A0
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=511F  R2=FFFF8585  R3=FFFFE39E  R4=0  R5=FFFFA1E7  R6=900  R7=A6A40
;   SP=FFF  Flags(C N Z)=110  OUT(6): 511F FFFF8585 FFFFE39E 0 FFFFA1E7 A6A40
;   instructions executed: 327
; ==========================================================================
; Hazard matrix 30
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x906
        LDM  R2, 0xA963
        LDM  R3, 0x511F
        LDM  R4, 0x726A
        LDM  R5, 0xB916
        LDM  R7, 0x903D
        LDM  R0, 0xCFEE
        ADD  R5, R4, R0
        LDM  R0, 0
        IADD R1, R7, 0x588F
        ADD  R4, R3, R3
        MOV  R2, R7
        SWAP R2, R5
        STD  R2, 0xB00(R0)
        STD  R5, 0xB01(R0)
        NOT  R1
        NOP
        IADD R5, R3, 0xF1C4
        ADD  R7, R2, R2
        SWAP R2, R1
        STD  R2, 0xB02(R0)
        STD  R1, 0xB03(R0)
        LDM  R5, 0x1
        MOV  R2, R5
        SHR  R5, 0x17
        LDM  R2, 0xC80
        MOV  R2, R3
        LDM  R1, 0x0
        JC   hz1
        LDM  R1, 0x77
hz1:
        STD  R1, 0xB04(R0)
        MOV  R5, R6
        SWAP R7, R5
        NOP
        IADD R5, R1, 0x3E36
        LDD  R1, 0xA(R6)
        STD  R2, 0x7(R7)
        LDM  R2, 0x7FFF
        LDM  R5, 0x8497
        ADD  R5, R2, R5
        INT  1
        LDM  R7, 0x0
        JC   hz2
        LDM  R7, 0x77
hz2:
        STD  R7, 0xB05(R0)
        PUSH R6
        LDM  R1, 0x5953
        POP  R2
        LDD  R1, 0x1(R2)
        STD  R1, 0xB06(R0)
        LDM  R2, 0x42D
        MOV  R7, R3
        STD  R2, 0xB(R6)
        SWAP R1, R2
        LDD  R7, 0x1E(R6)
        ADD  R3, R7, R3
        IADD R1, R2, 0x8172
        STD  R1, 0xB07(R0)
        NOT  R1
        IADD R4, R2, 0x4EBD
        LDD  R4, 0x14(R6)
        ADD  R5, R4, R7
        INC  R1
        STD  R1, 0xB08(R0)
        SWAP R4, R3
        ADD  R3, R1, R5
        ADD  R7, R4, R5
        STD  R7, 0xB09(R0)
        LDM  R1, 0x0
        MOV  R3, R1
        SUB  R3, R1, R3
        NOP
        INT  1
        JZ   hz3
        LDM  R4, 0x77
hz3:
        STD  R4, 0xB0A(R0)
        IADD R1, R2, 0x5BB7
        NOP
        LDM  R7, 0x1950
        ADD  R5, R5, R1
        STD  R5, 0xB0B(R0)
        SWAP R3, R1
        LDM  R2, 0x48E2
        NOP
        ADD  R2, R2, R7
        STD  R1, 0x15(R6)
        SWAP R2, R5
        IADD R4, R3, 0xA988
        ADD  R5, R7, R5
        LDD  R1, 0xA(R6)
        PUSH R2
        POP  R3
        STD  R3, 0xB0C(R0)
        IADD R4, R2, 0x4627
        ADD  R3, R2, R4
        STD  R3, 0xB0D(R0)
        SHL  R1, 0x5
        CMP  R3, R1
        LDM  R7, 0x0
        JZ   hz4
        LDM  R7, 0x1
hz4:
        STD  R7, 0xB0E(R0)
        AND  R4, R3, R2
        NOP
        LDM  R1, 0x18AB
        ADD  R7, R7, R5
        SHR  R4, 0x17
        STD  R4, 0xB0F(R0)
        SWAP R4, R1
        IADD R2, R3, 0xD89B
        LDM  R3, 0xD1BD
        CMP  R1, R4
        LDM  R7, 0x0
        JC   hz5
        LDM  R7, 0x1
hz5:
        STD  R7, 0xB10(R0)
        MOV  R1, R7
        LDD  R2, 0xA(R6)
        IADD R2, R5, 0x162A
        ADD  R2, R7, R2
        SHL  R1, 0x9
        STD  R1, 0xB11(R0)
        IADD R1, R5, 0x4D5B
        SWAP R4, R1
        STD  R4, 0xB12(R0)
        STD  R1, 0xB13(R0)
        AND  R3, R2, R5
        LDM  R5, 0xF29E
        LDD  R2, 0x17(R6)
        NOP
        SWAP R1, R3
        STD  R1, 0xB14(R0)
        STD  R3, 0xB15(R0)
        AND  R2, R3, R4
        LDM  R2, 0x349B
        NOP
        INT  1
        JC   hz6
        LDM  R3, 0x77
hz6:
        STD  R3, 0xB16(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB17(R0)
        STD  R4, 0xB18(R0)
        IADD R2, R1, 0xEF47
        INT  1
        LDM  R4, 0x0
        JC   hz7
        LDM  R4, 0x77
hz7:
        STD  R4, 0xB19(R0)
        PUSH R6
        IADD R4, R4, 0xF7A5
        IADD R3, R2, 0x67A6
        POP  R5
        LDM  R3, 0x903E
        LDD  R1, 0x1B(R6)
        NOP
        LDD  R3, 0x8(R5)
        STD  R3, 0xB1A(R0)
        CMP  R5, R1
        MOV  R3, R7
        LDM  R2, 0x7CE
        MOV  R4, R7
        LDM  R5, 0x0
        JC   hz8
        LDM  R5, 0x77
hz8:
        STD  R5, 0xB1B(R0)
        ADD  R5, R6, R0
        LDM  R2, 0xC46E
        STD  R7, 0xD(R5)
        IN   R3
        NOP
        IADD R7, R2, 0xA6F9
        MOV  R7, R3
        STD  R7, 0xB1C(R0)
        NOT  R5
        LDM  R4, 0x5CE0
        SHL  R5, 0x17
        STD  R5, 0xB1D(R0)
        LDM  R4, 0xD468
        IADD R5, R2, 0xB21B
        CMP  R3, R4
        LDM  R2, 0x0
        JZ   hz9
        LDM  R2, 0x1
hz9:
        STD  R2, 0xB1E(R0)
        LDD  R1, 0xA88(R0)
        NOP
        LDD  R4, 0x17(R6)
        ADD  R4, R4, R3
        STD  R2, 0x7(R1)
        AND  R5, R7, R3
        SUB  R3, R5, R1
        STD  R3, 0xB1F(R0)
        INC  R7
        JZ   hz10
        LDM  R5, 0x77
hz10:
        STD  R5, 0xB20(R0)
        IADD R4, R3, 0x85C5
        IADD R2, R2, 0xA484
        SWAP R4, R2
        STD  R2, 0xB21(R0)
        STD  R4, 0xB22(R0)
        AND  R4, R4, R3
        JZ   hz11
        LDM  R3, 0x77
hz11:
        STD  R3, 0xB23(R0)
        CALL hz_ld
        ADD  R5, R7, R7
        STD  R5, 0xB24(R0)
        IADD R5, R1, 0xAEA1
        LDM  R4, 0x0
        JN   hz12
        LDM  R4, 0x77
hz12:
        STD  R4, 0xB25(R0)
        PUSH R2
        CALL hz_nest
        POP  R3
        STD  R3, 0xB26(R0)
        STD  R4, 0xB27(R0)
        SWAP R3, R1
        IADD R3, R1, 0xC7FE
        STD  R3, 0xB28(R0)
        NOT  R1
        LDM  R3, 0x883F
        CMP  R1, R5
        LDM  R7, 0x0
        JC   hz13
        LDM  R7, 0x1
hz13:
        STD  R7, 0xB29(R0)
        LDM  R1, 0x1BB1
        CALL hz_add
        STD  R5, 0xB2A(R0)
        ADD  R3, R6, R0
        LDD  R1, 0x5(R6)
        LDM  R4, 0xDB1E
        LDD  R1, 0xE(R3)
        STD  R1, 0xB2B(R0)
        MOV  R7, R6
        ADD  R4, R4, R5
        LDM  R4, 0x4
        MOV  R4, R2
        LDD  R4, 0x3(R7)
        STD  R4, 0xB2C(R0)
        IADD R7, R4, 0x29A9
        IADD R3, R1, 0x9FE7
        SHL  R7, 0x6
        STD  R7, 0xB2D(R0)
        LDM  R3, 0xE39E
        LDD  R1, 0x7(R6)
        ADD  R2, R3, R5
        STD  R2, 0xB2E(R0)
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
0x00000925
0xDDD02621
0x00000901
0x4CDA6009
0x00000924
0xC6CD68FB
0x0000090C
0x30E1E931
0x0000092F
0x1C7E753F
0x0000092A
0x07C52968
0x00000930
0x7DAD1BFE
0x00000914
0x393C24D4
0x00000903
0x72A8025A
0x00000925
0xA63B87FA
0x00000907
0xC780D2FA
0x00000935
0x7749C661
0x00000927
0xCD6DB785
0x00000927
0x5636EE3E
0x00000900
0x56B14C28
0x00000900
0xA3DF8FAC
