library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- ============================================================================
-- Execute-1 stage
--
-- Forwarding muxes, sign extend, Use_Imm / Increment muxes, ALU control,
-- ALU and the CCR register.
--
-- Src1 mux (Rsrc1_selector, Forwarding_unit):
--   "000" R_data1   "001" MEM (EX2_MEM.ALU_result)   "010" IN port
--   "011" WB data   "100" EX2 (EX1_EX2.ALU_result)
-- Src2 mux (Rsrc2_selector):
--   "00" MEM   "01" R_data2   "10" WB data   "11" EX2
-- Then Use_Imm ('1': sign-extended imm) and Increment ('1': constant 1).
--
-- CCR (Z = bit 0, N = bit 1, C = bit 2):
--   * EX1 instruction writes its ccr_en flags, unless it is killed
--     (kill = EX1_EX2 flush: wrong path, HLT, reset).
--   * SETC: C <- 1.
--   * A taken JZ / JN / JC in EX2 clears its flag (clr_flags); a younger
--     flag write from EX1 in the same cycle wins.
--   * RTI in MEM (ccr_src_mem = '1') restores all flags from memory.
-- ============================================================================
entity ex1_stage is
    port (
        clk            : in  std_logic;
        rst            : in  std_logic;

        -- From ID_EX1
        r_data1        : in  std_logic_vector(31 downto 0);
        r_data2        : in  std_logic_vector(31 downto 0);
        imm            : in  std_logic_vector(15 downto 0);
        op_code        : in  std_logic_vector(4 downto 0);
        inc            : in  std_logic;
        use_imm        : in  std_logic;
        ccr_en         : in  std_logic_vector(2 downto 0);

        -- Forwarding
        rsrc1_sel      : in  std_logic_vector(2 downto 0);
        rsrc2_sel      : in  std_logic_vector(1 downto 0);
        fwd_ex2        : in  std_logic_vector(31 downto 0);  -- EX1_EX2.ALU_result
        fwd_mem        : in  std_logic_vector(31 downto 0);  -- EX2_MEM.ALU_result
        fwd_wb         : in  std_logic_vector(31 downto 0);  -- WB data
        in_port        : in  std_logic_vector(31 downto 0);

        -- CCR control
        kill           : in  std_logic;                      -- EX1 instruction killed
        clr_flags      : in  std_logic_vector(2 downto 0);   -- from EX2 (taken conditional jump)
        ccr_src_mem    : in  std_logic;                      -- EX2_MEM.ccr_src (RTI in MEM)
        reserved_flags : in  std_logic_vector(2 downto 0);   -- flags popped by RTI

        -- To EX1_EX2
        alu_result     : out std_logic_vector(31 downto 0);
        src1           : out std_logic_vector(31 downto 0);  -- forwarded Rsrc1 (r_data1)
        src2           : out std_logic_vector(31 downto 0);  -- forwarded Rsrc2
        imm_ext        : out std_logic_vector(31 downto 0);
        ccr_out        : out std_logic_vector(2 downto 0);   -- flags for the EX2 branch decision
        jmp_type       : out std_logic_vector(1 downto 0);

        flags          : out std_logic_vector(2 downto 0)    -- CCR register (saved by INT / HW interrupt)
    );
end entity ex1_stage;

architecture rtl of ex1_stage is
    constant OP_SETC : std_logic_vector(4 downto 0) := "00111";
    constant OP_LDM  : std_logic_vector(4 downto 0) := "00110";

    signal src1_i, src2_i     : std_logic_vector(31 downto 0);
    signal alu_src1           : std_logic_vector(31 downto 0);
    signal imm_ext_i          : std_logic_vector(31 downto 0);
    signal imm_mux, alu_src2  : std_logic_vector(31 downto 0);
    signal alu_sel            : std_logic_vector(2 downto 0);
    signal alu_flags          : std_logic_vector(2 downto 0);
    signal ex1_en             : std_logic_vector(2 downto 0);
    signal ccr_we             : std_logic_vector(2 downto 0);
    signal ccr_d              : std_logic_vector(2 downto 0);
    signal ccr_q              : std_logic_vector(2 downto 0);
    signal is_setc            : std_logic;
begin

    is_setc <= '1' when op_code = OP_SETC else '0';

    -- Forwarding muxes --------------------------------------------------------
    with rsrc1_sel select
        src1_i <= r_data1  when "000",
                  fwd_mem  when "001",
                  in_port  when "010",
                  fwd_wb   when "011",
                  fwd_ex2  when others;   -- "100"

    with rsrc2_sel select
        src2_i <= fwd_mem  when "00",
                  r_data2  when "01",
                  fwd_wb   when "10",
                  fwd_ex2  when others;   -- "11"

    imm_ext_i <= std_logic_vector(resize(signed(imm), 32));

    imm_mux  <= imm_ext_i when use_imm = '1' else src2_i;
    alu_src2 <= x"00000001" when inc = '1' else imm_mux;

    -- ALU control (Alu.vhd select codes) ---------------------------------------
    -- LDM: 0 + imm (ALU Src1 forced to 0, so the result forwarded from EX2 /
    -- MEM is the immediate whatever R0 holds). Everything not listed passes
    -- Src1 (MOV, SWAP, IN, OUT, PUSH, STD, ...).
    with op_code select
        alu_sel <= "001" when "01000" | "00001" | "11001" | "00110",  -- ADD, IADD, INC, LDM
                   "010" when "01001" | "01110",                      -- SUB, CMP
                   "011" when "01010",                                -- AND
                   "100" when "00100",                                -- SHL
                   "101" when "00101",                                -- SHR
                   "110" when "11000",                                -- NOT
                   "000" when others;                                 -- pass Src1

    alu_src1 <= (others => '0') when op_code = OP_LDM else src1_i;

    alu : entity work.Alu
        port map (
            Src_1     => alu_src1,
            Src_2     => alu_src2,
            Sel       => alu_sel,
            Outpot    => alu_result,
            CCR_flags => alu_flags
        );

    -- CCR ---------------------------------------------------------------------
    ex1_en <= ccr_en when kill = '0' else "000";

    -- Flag data: EX1 result where EX1 writes, '0' where only the clear applies
    ccr_d(0) <= alu_flags(0) and ex1_en(0);
    ccr_d(1) <= alu_flags(1) and ex1_en(1);
    ccr_d(2) <= ex1_en(2) and (alu_flags(2) or is_setc);   -- SETC: C <- 1

    ccr_we <= "111" when ccr_src_mem = '1' else (ex1_en or clr_flags);

    ccr : entity work.CCR_Reg
        port map (
            clk            => clk,
            reset          => rst,
            CCR_en         => ccr_we,
            CCR_src        => ccr_src_mem,
            Alu_flags      => ccr_d,
            Reserved_flags => reserved_flags,
            CCR_flags      => ccr_q
        );

    -- Outputs -----------------------------------------------------------------
    src1     <= src1_i;
    src2     <= src2_i;
    imm_ext  <= imm_ext_i;
    -- A branch in EX1 must not see a flag that the EX2 jump clears this cycle
    ccr_out  <= ccr_q and not clr_flags;
    -- JZ 10000 -> "11", JN 10001 -> "10", JC 10010 -> "01", JMP 10011 -> "00"
    jmp_type <= not op_code(1 downto 0);
    flags    <= ccr_q;

end architecture rtl;
