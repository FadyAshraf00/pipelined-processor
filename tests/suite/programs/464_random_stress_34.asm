; ==========================================================================
; Program 464: Random stress 34
; Family: random   variant: -
; IN.PORT = 9A3D88B8
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=9A3D88B8  R2=9A3D88B8  R3=503F  R4=FFFFFFFE  R5=14  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=000  OUT(13): 0 67E5AEDD 0 FFFFFFFF 4377D6BE 0 3A 65C26E1A 9A3D88B8 9A3D88B8 503F FFFFFFFE 14
;   instructions executed: 429
; ==========================================================================
; Random stress 34
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x354E
        LDM  R2, 0xB9B8
        LDM  R3, 0xD40E
        LDM  R4, 0xBB49
        LDM  R5, 0x108B
        JMP  rn1
        SHR  R5, 0xE
rn1:
        JZ   rn2
        STD  R1, 0x1(R6)
        NOP
        IN   R1
        STD  R3, 0x33(R6)
rn2:
        IADD R2, R2, 0xE12B
        IADD R4, R6, 0xF
        LDM  R1, 0xFFC9
        STD  R7, 0x1(R4)
        ADD  R5, R5, R0
        IN   R1
        LDM  R7, 0x3
rn3:
        AND  R1, R6, R3
        IADD R4, R6, 0x30
        STD  R4, 0xE(R4)
        LDD  R3, 0x3(R6)
        STD  R2, 0x3A(R6)
        IADD R4, R6, 0x1A
        LDM  R3, 0x28
        LDM  R1, 0xFFF3
        STD  R1, 0xF(R4)
        NOP
        IADD R4, R6, 0x17
        LDM  R5, 0xFFBC
        STD  R6, 0xA(R4)
        NOT  R2
        IADD R7, R7, -0x1
        JZ   rn4
        JMP  rn3
rn4:
        AND  R2, R4, R0
        LDD  R3, 0x3(R6)
        JZ   rn5
        AND  R1, R3, R1
        LDD  R1, 0x31(R6)
rn5:
        CALL rs2
        STD  R0, 0x31(R6)
        NOT  R4
        CALL rs1
        JC   rn6
        SWAP R3, R5
        NOT  R2
        OUT  R7
rn6:
        JMP  rn7
        IADD R5, R4, 0x95A0
        LDM  R3, 0x59C0
        LDD  R2, 0x27(R6)
rn7:
        SETC
        SHR  R1, 0xD
        CMP  R4, R3
        SHL  R4, 0x12
        JMP  rn8
        OUT  R2
        SUB  R3, R7, R3
rn8:
        SWAP R1, R5
        CALL rs2
        SUB  R1, R1, R1
        IADD R5, R3, 0x9794
        INC  R1
        LDD  R3, 0x3A(R6)
        SUB  R4, R5, R4
        MOV  R4, R1
        IADD R3, R6, 0xB
        LDD  R4, 0x6(R3)
        LDM  R5, 0x79CD
        IADD R3, R4, 0x6F9B
        IADD R2, R3, 0x163A
        INC  R2
        IADD R2, R2, 0xFCC1
        JN   rn9
        NOP
        SUB  R4, R1, R5
        LDD  R3, 0x2D(R6)
        ADD  R4, R2, R1
rn9:
        CALL rs1
        INT  0
        LDD  R2, 0x13(R6)
        JN   rn10
        SHL  R5, 0xA
rn10:
        PUSH R4
        POP  R3
        STD  R5, 0x1D(R6)
        JMP  rn11
        LDM  R4, 0x867F
        IADD R2, R1, 0x8819
        SETC
rn11:
        IADD R5, R6, 0x9
        LDD  R1, 0x0(R5)
        JN   rn12
        OUT  R1
        SUB  R3, R7, R3
        IN   R2
        MOV  R4, R2
rn12:
        JC   rn13
        NOP
        SWAP R1, R2
rn13:
        IADD R2, R6, 0x26
        STD  R6, 0x1(R2)
        NOP
        INT  1
        JC   rn14
        IADD R3, R6, 0xCC45
        LDD  R2, 0x3D(R6)
        SUB  R1, R1, R1
rn14:
        NOT  R1
        OUT  R0
        OUT  R1
        LDD  R1, 0x11(R6)
        JMP  rn15
        LDD  R5, 0x10(R6)
rn15:
        SHL  R3, 0x7
        PUSH R2
        POP  R4
        IADD R5, R4, 0xEAD4
        IADD R5, R4, 0xA98D
        SHL  R5, 0x11
        IN   R4
        JN   rn16
        NOT  R3
        CMP  R6, R6
        NOT  R2
        ADD  R5, R5, R2
rn16:
        SETC
        IADD R4, R6, 0x12
        STD  R0, 0x8(R4)
        IADD R4, R6, 0x1A
        LDM  R1, 0x38
        LDD  R4, 0xB(R4)
        LDD  R2, 0x3(R6)
        NOT  R1
        CALL rs1
        CALL rs1
        CALL rs2
        LDM  R4, 0x58B6
        STD  R3, 0x31(R6)
        PUSH R7
        NOT  R1
        LDD  R2, 0x31(R6)
        POP  R2
        SHL  R1, 0x3
        STD  R4, 0x2A(R6)
        STD  R3, 0x12(R6)
        CMP  R5, R6
        LDD  R1, 0x2E(R6)
        STD  R4, 0x18(R6)
        SUB  R5, R5, R7
        CALL rs1
        CMP  R4, R0
        SHR  R2, 0x4
        LDM  R2, 0xD6C8
        PUSH R4
        POP  R3
        STD  R7, 0x0(R6)
        STD  R1, 0x0(R6)
        PUSH R1
        NOT  R3
        STD  R7, 0x27(R6)
        POP  R4
        INC  R2
        SHR  R5, 0xA
        CALL rs1
        CALL rs1
        SWAP R5, R2
        LDD  R4, 0xA(R6)
        SHL  R4, 0x13
        CALL rs2
        ADD  R2, R2, R3
        SETC
        ADD  R5, R5, R4
        OUT  R2
        OUT  R7
        ADD  R2, R2, R0
        SWAP R4, R3
        JMP  rn17
        IADD R5, R2, 0x914F
        MOV  R5, R4
        AND  R1, R4, R6
rn17:
        SUB  R4, R0, R1
        NOP
        OUT  R3
        PUSH R0
        SHR  R3, 0x7
        SUB  R1, R1, R1
        IN   R2
        POP  R5
        JC   rn18
        STD  R2, 0x19(R6)
rn18:
        IN   R1
        JN   rn19
        MOV  R3, R1
        SUB  R5, R7, R1
rn19:
        LDM  R4, 0x2CAF
        INT  1
        IADD R4, R6, 0x2D
        STD  R7, 0x7(R4)
        PUSH R2
        NOT  R4
        MOV  R2, R7
        ADD  R5, R5, R4
        POP  R2
        INT  1
        OUT  R5
        IADD R3, R6, 0x10
        LDM  R4, 0xFFFE
        LDM  R5, 0x14
        STD  R5, 0x0(R3)
        IADD R3, R7, 0x503F
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        INC  R4
        PUSH R6
        POP  R2
        IADD R1, R0, 0xA11E
        PUSH R7
        MOV  R1, R1
        ADD  R1, R7, R1
        MOV  R5, R4
        POP  R4
        SWAP R4, R3
        RET
rs2:
        IADD R4, R6, 0x0
        LDD  R2, 0xC(R4)
        IADD R2, R6, 0x2
        LDM  R3, 0x5D
        LDM  R5, 0x9
        LDD  R2, 0xE(R2)
        IADD R3, R6, 0x28
        LDM  R4, 0x3A
        LDD  R3, 0x7(R3)
        INC  R5
        PUSH R6
        SUB  R2, R2, R2
        POP  R5
        ADD  R1, R2, R7
        JN   rn20
        SHR  R1, 0xD
rn20:
        SHL  R5, 0x14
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
0x4A096BA3
0x780329EC
0x8A48518A
0xD4A895F4
0x20D6E938
0xBC351567
0xD69E1912
0x2A4F2525
0xEF8E4F8E
0x67E5AEDD
0x5663343E
0x05198267
0x9B4E3ED6
0xC54EDB7E
0xC01110B9
0xE589C4A5
0x4F93BEE4
0x29CF25BA
0xF13874E0
0xBC16789E
0x9700EA12
0x76B25D10
0x69640B61
0x3B3A10C4
0x358A7B4A
0xA278C0E4
0x867057F2
0x70B25BB9
0x92BFB51A
0x1E7BA0E8
0x15D9484A
0xA0561615
0xEC2A68DB
0x7388AB5D
0x83338A0E
0x8057B975
0x99E3AEF8
0x9DB5747F
0x2C7C9C6A
0x86B9A1D2
0x422E3FE5
0xE9A85102
0x72A41903
0x7291D77F
0xE7851060
0xF9F56043
0xECE2EAF6
0x4377D6BE
0x3908AE76
0xE6783046
0x7C83868E
0xEC185EDC
0xD240C2AF
0xF929505D
0x1A555889
0x4C6DD5D8
0x456585C3
0xEAA7DB49
0xB4536A41
0x44A1EBDA
0x88C82B2D
0xD9E85144
0x57DE5C91
0x858FE67E
