library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- ============================================================================
-- Memory stage
--
-- The one memory (program + data), the SP and the memory muxes. The fetch
-- stage reads instructions through this memory too: Hazard_unit's addr_sel
-- picks who uses it each cycle.
--
-- addr_sel (from Hazard_unit):
--   "000" LDD/STD address   "001" PC (fetch)   "010" index + 2 (INT vector)
--   "011" 1 (HW interrupt)  "100" 0 (reset)    "101" SP
--   SP address: SP + 1 for pops (sp_ctrl = "01"), SP otherwise.
--
-- wr_select (W_data mux):
--   "00" PC + 1 of the instruction (CALL)
--   "01" PC register + flags (HW interrupt push, forced when hw_push = '1')
--   "10" data = ALU result (PUSH / STD: the ALU passes Rsrc1)
--   "11" PC + 1 of the instruction + flags (INT)
--   A word that carries flags has them in bits 31..29 (C, N, Z) and the
--   PC in bits 11..0; RTI restores both from the same word.
--
-- SP control (sp.vhd): "00" hold "01" +1 "10" -1 "11" 4095
--   reset -> "11", HW push -> "10", INT's 2nd cycle -> "00".
-- ============================================================================
entity mem_stage is
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;

        -- From Hazard_unit
        addr_sel   : in  std_logic_vector(2 downto 0);
        int_cycle2 : in  std_logic;
        hw_push    : in  std_logic;

        -- From EX2_MEM
        alu_result : in  std_logic_vector(31 downto 0);  -- PUSH / STD data
        mem_addr   : in  std_logic_vector(31 downto 0);  -- EX2_MEM.src2: LDD / STD address
        pc_ret     : in  std_logic_vector(11 downto 0);  -- EX2_MEM.pc: PC + 1 (CALL / INT)
        index      : in  std_logic;
        mem_wr_en  : in  std_logic;
        wr_select  : in  std_logic_vector(1 downto 0);
        sp_ctrl    : in  std_logic_vector(1 downto 0);

        pc         : in  std_logic_vector(31 downto 0);  -- PC register (fetch address)
        flags      : in  std_logic_vector(2 downto 0);   -- CCR

        mem_rdata  : out std_logic_vector(31 downto 0);
        sp         : out std_logic_vector(31 downto 0)
    );
end entity mem_stage;

architecture rtl of mem_stage is
    signal sp_src    : std_logic_vector(1 downto 0);
    signal sp_i      : std_logic_vector(31 downto 0);
    signal sp_addr   : std_logic_vector(11 downto 0);
    signal addr      : std_logic_vector(11 downto 0);
    signal wr_sel    : std_logic_vector(1 downto 0);
    signal w_data    : std_logic_vector(31 downto 0);
    signal we        : std_logic;
begin

    -- Stack pointer -----------------------------------------------------------
    sp_src <= "11" when rst = '1'        else
              "10" when hw_push = '1'    else
              "00" when int_cycle2 = '1' else
              sp_ctrl;

    sp_reg : entity work.sp
        port map (
            clk    => clk,
            sp_src => sp_src,
            sp_out => sp_i
        );

    sp_addr <= std_logic_vector(unsigned(sp_i(11 downto 0)) + 1) when sp_ctrl = "01" else
               sp_i(11 downto 0);

    -- Address mux -------------------------------------------------------------
    with addr_sel select
        addr <= mem_addr(11 downto 0)       when "000",
                pc(11 downto 0)             when "001",
                "00000000001" & index       when "010",
                x"001"                      when "011",
                x"000"                      when "100",
                sp_addr                     when "101",
                pc(11 downto 0)             when others;

    -- Write data mux ----------------------------------------------------------
    wr_sel <= "01" when hw_push = '1' else wr_select;

    with wr_sel select
        w_data <= x"00000" & pc_ret                                    when "00",
                  flags & "00000000000000000" & pc(11 downto 0)        when "01",
                  alu_result                                           when "10",
                  flags & "00000000000000000" & pc_ret                 when others;

    we <= (mem_wr_en and not int_cycle2) or hw_push;

    ram : entity work.memory
        port map (
            clk    => clk,
            we     => we,
            addr   => addr,
            w_data => w_data,
            r_data => mem_rdata
        );

    sp <= sp_i;

end architecture rtl;
