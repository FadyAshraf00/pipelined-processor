library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity MEM_WB is
    port (
        clk   : in std_logic;
        flush : in std_logic;
        stall : in std_logic;

        -- Datapath
        ALU_result_in  : in  std_logic_vector(31 downto 0);
        ALU_result_out : out std_logic_vector(31 downto 0);
        mem_data_in    : in  std_logic_vector(31 downto 0);
        mem_data_out   : out std_logic_vector(31 downto 0);
        imm_in         : in  std_logic_vector(31 downto 0);
        imm_out        : out std_logic_vector(31 downto 0);
        wb_addr_in     : in  std_logic_vector(2 downto 0);
        wb_addr_out    : out std_logic_vector(2 downto 0);

        -- WB Control
        reg_wr_en_in  : in  std_logic;
        reg_wr_en_out : out std_logic;
        wb_sel_in     : in  std_logic_vector(1 downto 0);
        wb_sel_out    : out std_logic_vector(1 downto 0);
        output_en_in  : in  std_logic;
        output_en_out : out std_logic
    );
end MEM_WB;

architecture rtl of MEM_WB is
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if flush = '1' then
                ALU_result_out <= (others => '0');
                mem_data_out   <= (others => '0');
                imm_out        <= (others => '0');
                wb_addr_out    <= (others => '0');
                reg_wr_en_out  <= '0';
                wb_sel_out     <= (others => '0');
                output_en_out  <= '0';

            elsif stall = '0' then
                ALU_result_out <= ALU_result_in;
                mem_data_out   <= mem_data_in;
                imm_out        <= imm_in;
                wb_addr_out    <= wb_addr_in;
                reg_wr_en_out  <= reg_wr_en_in;
                wb_sel_out     <= wb_sel_in;
                output_en_out  <= output_en_in;
            end if;
        end if;
    end process;

end rtl;