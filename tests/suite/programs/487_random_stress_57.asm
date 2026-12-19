; ==========================================================================
; Program 487: Random stress 57
; Family: random   variant: -
; IN.PORT = BDF83265
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=19E74053  R2=BDF83265  R3=1FFF  R4=0  R5=19E76052  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(8): FFFFABD3 515DD8C8 11 19E74053 BDF83265 1FFF 0 19E76052
;   instructions executed: 559
; ==========================================================================
; Random stress 57
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x542D
        LDM  R2, 0x8E48
        LDM  R3, 0xB488
        LDM  R4, 0x4B8D
        LDM  R5, 0xB884
        IADD R2, R0, 0xC41C
        SUB  R4, R0, R7
        ADD  R2, R2, R7
        LDM  R4, 0x41
        SUB  R1, R7, R1
        INT  1
        INT  0
        INT  0
        IADD R2, R6, 0x5
        STD  R7, 0x0(R2)
        JZ   rn1
        SUB  R4, R0, R4
rn1:
        OUT  R1
        SUB  R5, R4, R5
        SUB  R2, R3, R2
        JZ   rn2
        LDD  R3, 0xE(R6)
        CMP  R5, R7
        MOV  R3, R4
        NOP
rn2:
        CALL rs1
        PUSH R6
        SHR  R5, 0x1B
        POP  R2
        INT  0
        LDM  R1, 0x26F5
        IADD R3, R7, 0xE644
        SUB  R2, R3, R2
        PUSH R0
        MOV  R2, R5
        POP  R5
        NOP
        PUSH R2
        POP  R5
        PUSH R6
        SWAP R3, R3
        SUB  R2, R5, R1
        SWAP R4, R4
        POP  R2
        CALL rs1
        NOT  R3
        MOV  R5, R1
        IADD R1, R6, 0xE
        LDM  R2, 0x4D
        LDD  R5, 0x5(R1)
        PUSH R5
        STD  R5, 0x27(R6)
        IADD R3, R1, 0x8287
        NOT  R2
        POP  R3
        PUSH R2
        IN   R4
        POP  R2
        IADD R5, R6, 0x6
        LDM  R3, 0x19
        LDD  R2, 0x9(R5)
        PUSH R2
        POP  R4
        PUSH R7
        INC  R3
        STD  R1, 0x38(R6)
        POP  R2
        ADD  R5, R3, R2
        LDD  R5, 0xB(R6)
        STD  R1, 0x38(R6)
        PUSH R4
        POP  R2
        CALL rs1
        JMP  rn3
        LDD  R3, 0x1B(R6)
        SHR  R4, 0x3
        SETC
        SHR  R3, 0xC
rn3:
        STD  R5, 0x14(R6)
        IADD R3, R6, 0x27
        STD  R3, 0x1(R3)
        CALL rs1
        JZ   rn4
        SHR  R5, 0x17
rn4:
        LDD  R5, 0x14(R6)
        IN   R1
        SWAP R5, R3
        ADD  R3, R3, R4
        CALL rs1
        SUB  R2, R1, R1
        ADD  R4, R4, R6
        SETC
        IADD R2, R6, 0x11
        LDM  R1, 0x2D
        STD  R7, 0xF(R2)
        SETC
        LDD  R2, 0x3(R6)
        OUT  R2
        SUB  R2, R2, R2
        IADD R3, R6, 0xC
        LDM  R2, 0x1D
        LDM  R4, 0x10
        LDD  R2, 0xA(R3)
        STD  R2, 0x29(R6)
        JN   rn5
        INC  R4
        OUT  R4
        CMP  R7, R6
        STD  R7, 0x30(R6)
rn5:
        INC  R4
        LDM  R4, 0x3DF2
        INT  0
        LDD  R5, 0x4(R6)
        SUB  R3, R6, R3
        STD  R1, 0x8(R6)
        CALL rs1
        MOV  R2, R6
        CALL rs1
        SUB  R4, R4, R4
        IADD R5, R6, 0xA
        LDM  R4, 0x2
        LDM  R4, 0x17
        STD  R1, 0x3(R5)
        JZ   rn6
        SHL  R2, 0x1A
rn6:
        STD  R3, 0x32(R6)
        AND  R4, R2, R3
        CALL rs1
        LDD  R2, 0x15(R6)
        IADD R1, R6, 0x1F
        LDM  R3, 0xFFA4
        LDM  R3, 0xFFCB
        STD  R6, 0x4(R1)
        AND  R5, R5, R7
        SUB  R2, R1, R2
        IADD R3, R6, 0x13
        LDM  R1, 0xFFBE
        LDD  R1, 0xC(R3)
        ADD  R5, R5, R0
        IADD R2, R6, 0x2B
        LDM  R5, 0x1C
        STD  R7, 0x8(R2)
        PUSH R4
        NOT  R3
        SETC
        POP  R2
        INC  R3
        SHR  R3, 0x13
        NOP
        STD  R4, 0x3B(R6)
        INC  R2
        STD  R3, 0xA(R6)
        PUSH R5
        STD  R4, 0x2D(R6)
        ADD  R2, R0, R1
        STD  R4, 0x29(R6)
        POP  R4
        SUB  R1, R7, R4
        ADD  R4, R4, R2
        SETC
        INT  0
        CALL rs1
        SWAP R4, R1
        STD  R3, 0x2E(R6)
        PUSH R7
        POP  R4
        MOV  R1, R1
        LDD  R5, 0x31(R6)
        SHL  R4, 0x2
        STD  R4, 0x38(R6)
        INC  R5
        IADD R1, R6, 0x2A
        LDD  R1, 0xB(R1)
        IN   R2
        INT  0
        SUB  R1, R5, R3
        STD  R4, 0x3F(R6)
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        ADD  R1, R4, R0
        STD  R4, 0x2A(R6)
        INT  1
        JZ   rn7
        SHL  R2, 0x14
        INC  R4
        STD  R5, 0x0(R6)
rn7:
        INT  0
        AND  R2, R5, R1
        ADD  R1, R1, R6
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
0x142E84B6
0x94BAC65B
0x7F94C80C
0x515DD8C8
0x6EC94A6E
0xA6A360A1
0x4FE70176
0xA7D1B4BF
0x8FDFBCBA
0x87B3A9C0
0x26E585A4
0x86674954
0x6C59C463
0x1DAC06E6
0xD37E302F
0xCC6BFE3C
0x5FA1D6A6
0x5FBEDF2B
0xE7E17EB7
0x2F402696
0x6540A0D0
0x57264950
0x7D51B4FE
0x4369E286
0x9A5EB7D9
0x12B60BE0
0x93B4117E
0x7AF85E5D
0xD391E4AF
0x28470FE3
0xFDD1AF7E
0x9E58A8FA
0x0308D479
0x6851A98D
0x6CD96656
0x5E5AA8FA
0x76B04E11
0xFF1885F0
0xA27B3EB7
0x8033721C
0x92748977
0x56C0FBDC
0xBF192350
0xEE6F195F
0x75D55EAE
0xCF5C7337
0xCBA8751E
0x4FB47147
0x9D6792B5
0x19E76051
0xD9CB4164
0x4470C8A0
0x7C586550
0x14D043AC
0x7E859D07
0xFD1AEB22
0x54EC8011
0xC1D83F8C
0x2E59D6F8
0xCE61FFF6
0x9C7C0F31
0xDDCD322F
0x64A68891
0x9E6589EF
