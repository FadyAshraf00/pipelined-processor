library ieee;
use ieee.std_logic_1164.all;

-- ============================================================================
-- Write-back stage
--
-- WB_Select mux: "00" memory data (POP, LDD)  "01" imm (LDM)  "10" ALU result
-- OUT.PORT is a register loaded with WB_Data when output_en = '1' (OUT).
-- The register file write itself is in the decode stage.
-- ============================================================================
entity wb_stage is
    port (
        clk        : in  std_logic;
        rst        : in  std_logic;

        -- From MEM_WB
        alu_result : in  std_logic_vector(31 downto 0);
        mem_data   : in  std_logic_vector(31 downto 0);
        imm        : in  std_logic_vector(31 downto 0);
        wb_sel     : in  std_logic_vector(1 downto 0);
        output_en  : in  std_logic;

        wb_data    : out std_logic_vector(31 downto 0);  -- to reg file and forwarding
        out_port   : out std_logic_vector(31 downto 0)
    );
end entity wb_stage;

architecture rtl of wb_stage is
    signal wb_data_i : std_logic_vector(31 downto 0);
begin

    with wb_sel select
        wb_data_i <= mem_data   when "00",
                     imm        when "01",
                     alu_result when others;

    process(clk, rst)
    begin
        if rst = '1' then
            out_port <= (others => '0');
        elsif rising_edge(clk) then
            if output_en = '1' then
                out_port <= wb_data_i;
            end if;
        end if;
    end process;

    wb_data <= wb_data_i;

end architecture rtl;
