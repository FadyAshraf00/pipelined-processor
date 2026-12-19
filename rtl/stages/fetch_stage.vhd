library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- ============================================================================
-- Fetch stage
--
-- Holds the PC. The instruction is read from the shared memory (in the
-- memory stage) at address PC, on the falling edge, so it is ready for
-- IF_ID at the next rising edge.
--
-- pc_src (from Hazard_unit, see pc.vhd):
--   "000" PC + 1   "001" branch_addr (EX2)   "010" uncond_addr (decode)
--   "011" mem_data "1xx" hold
-- ============================================================================
entity fetch_stage is
    port (
        clk         : in  std_logic;
        pc_src      : in  std_logic_vector(2 downto 0);
        mem_rdata   : in  std_logic_vector(31 downto 0);  -- memory read data (instruction / new PC)
        branch_addr : in  std_logic_vector(31 downto 0);  -- from EX2
        uncond_addr : in  std_logic_vector(14 downto 0);  -- predicted target, from decode

        pc          : out std_logic_vector(31 downto 0);  -- current PC (fetch address)
        pc_plus1    : out std_logic_vector(31 downto 0);  -- to IF_ID (return address for CALL / INT)
        instruction : out std_logic_vector(31 downto 0)   -- to IF_ID
    );
end entity fetch_stage;

architecture rtl of fetch_stage is
    signal pc_i        : std_logic_vector(31 downto 0);
    signal pc_mem_data : std_logic_vector(31 downto 0);
begin

    -- A word read back into the PC (RET / RTI / INT vector / reset / HW int)
    -- may carry the saved flags in bits 31..29 (see mem_stage), so only the
    -- 12 address bits are used.
    pc_mem_data <= x"00000" & mem_rdata(11 downto 0);

    pc_reg : entity work.pc
        port map (
            clk         => clk,
            pc_src      => pc_src,
            mem_data    => pc_mem_data,
            branch_addr => branch_addr,
            uncond_addr => uncond_addr,
            pc_out      => pc_i
        );

    pc          <= pc_i;
    pc_plus1    <= x"00000" & std_logic_vector(unsigned(pc_i(11 downto 0)) + 1);
    instruction <= mem_rdata;

end architecture rtl;
