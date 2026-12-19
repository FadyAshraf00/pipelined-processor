; ==========================================================================
; Program 452: Random stress 22
; Family: random   variant: -
; IN.PORT = EA451611
; Expected after HLT (no hardware interrupt):
;   R0=0  R1=906  R2=FFFFF  R3=FFFFFF42  R4=FFFFFFA1  R5=F9236EFE  R6=900  R7=0
;   SP=FFF  Flags(C N Z)=100  OUT(6): 0 906 FFFFF FFFFFF42 FFFFFFA1 F9236EFE
;   instructions executed: 219
; ==========================================================================
; Random stress 22
.ORG 0
main
hw_isr
int0_isr
int1_isr
.ORG 10
main:
        LDM  R6, 0x900
        LDM  R1, 0x563D
        LDM  R2, 0x90D7
        LDM  R3, 0xCC48
        LDM  R4, 0x3009
        LDM  R5, 0xCBAD
        NOT  R4
        MOV  R5, R7
        STD  R2, 0x33(R6)
        IADD R2, R6, 0x1D
        STD  R0, 0xC(R2)
        LDM  R7, 0x2
rn1:
        IADD R5, R6, 0xB
        LDM  R3, 0xFFBE
        STD  R1, 0x1(R5)
        PUSH R0
        ADD  R3, R1, R3
        ADD  R5, R5, R2
        POP  R5
        STD  R4, 0x21(R6)
        IADD R7, R7, -0x1
        JZ   rn2
        JMP  rn1
rn2:
        LDD  R4, 0x28(R6)
        INC  R3
        NOT  R5
        PUSH R1
        CMP  R5, R0
        POP  R1
        CALL rs1
        CALL rs2
        JC   rn3
        STD  R1, 0xB(R6)
        LDM  R4, 0xA260
        INC  R5
        NOT  R4
rn3:
        SHR  R5, 0x1B
        IN   R1
        SHL  R4, 0xC
        JN   rn4
        ADD  R5, R5, R4
        SETC
        LDM  R4, 0x31D9
rn4:
        JZ   rn5
        INC  R2
        LDM  R4, 0xA9E3
        SWAP R4, R2
rn5:
        NOP
        JN   rn6
        NOP
rn6:
        NOT  R5
        INT  1
        STD  R1, 0xB(R6)
        NOP
        CALL rs2
        SETC
        PUSH R1
        INC  R2
        INC  R1
        POP  R1
        JC   rn7
        NOP
rn7:
        PUSH R1
        MOV  R2, R5
        SUB  R1, R1, R1
        POP  R4
        PUSH R3
        POP  R2
        JN   rn8
        SHR  R5, 0x9
        MOV  R5, R4
        SHL  R3, 0x17
rn8:
        IADD R1, R6, 0x2F
        LDM  R4, 0x36
        STD  R1, 0x0(R1)
        MOV  R5, R4
        IADD R1, R6, 0x2A
        LDM  R3, 0xFFBF
        LDM  R5, 0x23
        STD  R4, 0x6(R1)
        PUSH R0
        STD  R3, 0x35(R6)
        POP  R5
        ADD  R2, R2, R7
        NOP
        NOP
        LDM  R7, 0x2
rn9:
        PUSH R4
        STD  R4, 0x23(R6)
        LDM  R3, 0x8CB
        POP  R1
        MOV  R1, R7
        IADD R3, R6, 0x7
        LDM  R1, 0x28
        LDD  R2, 0x1(R3)
        SUB  R1, R1, R5
        CALL rs2
        IADD R7, R7, -0x1
        JZ   rn10
        JMP  rn9
rn10:
        CALL rs2
        JC   rn11
        CMP  R2, R3
rn11:
        IADD R2, R6, 0x0
        LDM  R4, 0x1A
        LDM  R3, 0xFFE3
        STD  R2, 0xA(R2)
        IADD R4, R6, 0x15
        LDM  R2, 0x5C
        STD  R0, 0xE(R4)
        OUT  R0
        CALL rs2
        MOV  R5, R2
        NOT  R5
        NOT  R1
        LDM  R4, 0x5034
        IADD R3, R6, 0x6
        LDD  R2, 0x4(R3)
        SETC
        SETC
        PUSH R5
        POP  R4
        PUSH R5
        STD  R5, 0x24(R6)
        ADD  R5, R5, R4
        POP  R2
        SWAP R3, R5
        JN   rn12
        MOV  R2, R4
        IN   R2
        STD  R5, 0x2C(R6)
        ADD  R1, R1, R3
rn12:
        SWAP R2, R4
        CALL rs2
        STD  R3, 0x24(R6)
        JN   rn13
        IN   R3
rn13:
        SHR  R2, 0xC
        OUT  R1
        OUT  R2
        OUT  R3
        OUT  R4
        OUT  R5
        HLT
rs1:
        ADD  R2, R2, R4
        CMP  R2, R5
        RET
rs2:
        MOV  R1, R5
        INC  R2
        IADD R5, R3, 0xAAE5
        INC  R2
        LDD  R5, 0x4(R6)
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
0x5563705F
0xD1859DE3
0x1EE7EC8D
0x6F29D6B9
0xF9236EFE
0x7EED050B
0xB9F704F0
0x104D6D4E
0x3C6BCD54
0xE9B0C46D
0xB872335C
0x9DABE299
0xC2366A65
0x94CA57AA
0xAD9D844D
0x5C57BF92
0x636A6598
0x72AF9522
0x2F106B05
0x47AEBFE8
0x5A45A2E2
0xDAF3802B
0xB61D9E14
0x131F4B79
0xE6E70784
0x9BDE9825
0xAA2A7B02
0xEB01D897
0x4CBC7CF7
0xA70F167D
0xB229D78D
0x2B393C6B
0xF51EB084
0x3AE9DAA0
0x1BDD2CC9
0x6378ED8B
0x3B3E6D9A
0x4D6B2779
0xCFCADD7A
0x4E07D5F1
0x7A7F4C5C
0x412AFBEC
0x406E2EBF
0xE1A87434
0xE3EF8FBD
0x7E2D6189
0xE6854409
0xF0565A43
0xE0EC5FD3
0x8456FE64
0x250F18C4
0x06CFF90D
0xDC992791
0x7DD89840
0x8BC8813C
0x0DB72848
0x930240B6
0xC9E130F1
0xF26E39F4
0xBE70F68D
0xBF71550F
0x2D644937
0xACEC9E8A
0x23BA54DE
