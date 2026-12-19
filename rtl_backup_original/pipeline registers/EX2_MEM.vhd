library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity EX2_MEM is
    port (
        clk   : in std_logic;
        flush : in std_logic;
        stall : in std_logic;
        src2_in  : in std_logic_vector(31 downto 0);
        src2_out : out std_logic_vector(31 downto 0);
        pc_in    : in std_logic_vector(11 downto 0);
        pc_out   : out std_logic_vector(11 downto 0);
        wb_addr_in  : in std_logic_vector(2 downto 0);
        wb_addr_out : out std_logic_vector(2 downto 0);
        index_in    : in  std_logic;
        index_out   : out std_logic;
        ALU_result_in  : in std_logic_vector(31 downto 0);
        ALU_result_out : out std_logic_vector(31 downto 0);
        imm_in  : in std_logic_vector(31 downto 0);
        imm_out : out std_logic_vector(31 downto 0);
        -- MEM Control
        mem_read_in      : in  std_logic;
        mem_read_out     : out std_logic;
        mem_write_en_in  : in  std_logic;
        mem_write_en_out : out std_logic;
        wr_select_in     : in  std_logic_vector(1 downto 0);
        wr_select_out    : out std_logic_vector(1 downto 0);
        ccr_src_in       : in  std_logic;
        ccr_src_out      : out std_logic;

        -- WB Control
        reg_wr_en_in  : in  std_logic;
        reg_wr_en_out : out std_logic;
        wb_sel_in     : in  std_logic_vector(1 downto 0);
        wb_sel_out    : out std_logic_vector(1 downto 0);
        output_en_in  : in  std_logic;
        output_en_out : out std_logic;

        -- Added for the stages
        sp_ctrl_in    : in  std_logic_vector(1 downto 0);   -- MEM: SP update
        sp_ctrl_out   : out std_logic_vector(1 downto 0)
    );
end EX2_MEM;

architecture rtl of EX2_MEM is
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if flush = '1' then
                src2_out         <= (others => '0');
                pc_out           <= (others => '0');
                wb_addr_out      <= (others => '0');
                index_out        <= '0';
                ALU_result_out   <= (others => '0');
                imm_out          <= (others => '0');
                mem_read_out     <= '0';
                mem_write_en_out <= '0';
                wr_select_out    <= (others => '0');
                ccr_src_out      <= '0';
                reg_wr_en_out    <= '0';
                wb_sel_out       <= (others => '0');
                output_en_out    <= '0';
                sp_ctrl_out      <= (others => '0');

            elsif stall = '0' then
                src2_out         <= src2_in;
                pc_out           <= pc_in;
                wb_addr_out      <= wb_addr_in;
                index_out        <= index_in;
                ALU_result_out   <= ALU_result_in;
                imm_out          <= imm_in;
                mem_read_out     <= mem_read_in;
                mem_write_en_out <= mem_write_en_in;
                wr_select_out    <= wr_select_in;
                ccr_src_out      <= ccr_src_in;
                reg_wr_en_out    <= reg_wr_en_in;
                wb_sel_out       <= wb_sel_in;
                output_en_out    <= output_en_in;
                sp_ctrl_out      <= sp_ctrl_in;
            end if;
        end if;
    end process;

end rtl;