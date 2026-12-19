library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- ============================================================================
-- Execute-2 stage
--
-- Branch decision and LDD / STD address calculation.
--
-- Jump_Type mux: "00" 1 (JMP)  "01" C (JC)  "10" N (JN)  "11" Z (JZ)
-- jmp_taken = is_jmp and selected flag.
--
-- Address adder: src2 + imm (src2 = forwarded R[inst[20:18]]: STD's Rsrc2,
-- LDD's Rsrc). The memory is 4K words, so only 12 bits are added.
--
-- branch_addr: the jump target (imm). With dynamic prediction, a branch
-- predicted taken that is not taken must go back to its own PC + 1.
-- ============================================================================
entity ex2_stage is
    generic (
        DYNAMIC_PREDICTION : boolean := false
    );
    port (
        -- From EX1_EX2
        src2        : in  std_logic_vector(31 downto 0);
        imm         : in  std_logic_vector(31 downto 0);
        ccr         : in  std_logic_vector(2 downto 0);
        pc          : in  std_logic_vector(11 downto 0);  -- PC + 1 of this instruction
        is_jmp      : in  std_logic;
        jmp_type    : in  std_logic_vector(1 downto 0);
        pred_taken  : in  std_logic;

        jmp_taken   : out std_logic;
        branch_addr : out std_logic_vector(31 downto 0);  -- to PC
        mem_addr    : out std_logic_vector(31 downto 0);  -- LDD / STD address, to EX2_MEM.src2
        clr_flags   : out std_logic_vector(2 downto 0)    -- flag cleared by a taken JZ / JN / JC
    );
end entity ex2_stage;

architecture rtl of ex2_stage is
    signal cond    : std_logic;
    signal taken_i : std_logic;
begin

    with jmp_type select
        cond <= '1'    when "00",
                ccr(2) when "01",
                ccr(1) when "10",
                ccr(0) when others;   -- "11"

    taken_i   <= is_jmp and cond;
    jmp_taken <= taken_i;

    clr_flags(0) <= taken_i when jmp_type = "11" else '0';   -- JZ: Z <- 0
    clr_flags(1) <= taken_i when jmp_type = "10" else '0';   -- JN: N <- 0
    clr_flags(2) <= taken_i when jmp_type = "01" else '0';   -- JC: C <- 0

    mem_addr <= x"00000" & std_logic_vector(unsigned(src2(11 downto 0)) + unsigned(imm(11 downto 0)));

    static_target : if not DYNAMIC_PREDICTION generate
        branch_addr <= imm;
    end generate;

    dynamic_target : if DYNAMIC_PREDICTION generate
        branch_addr <= x"00000" & pc when (pred_taken = '1' and taken_i = '0') else imm;
    end generate;

end architecture rtl;
