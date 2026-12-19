library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity ID_EX1 is
    port (
        clk   : in std_logic;
        flush : in std_logic;
        stall : in std_logic;

        -- Datapath
        index_in    : in  std_logic;
        index_out   : out std_logic;
        r_data1_in  : in  std_logic_vector(31 downto 0);
        r_data1_out : out std_logic_vector(31 downto 0);
        r_data2_in  : in  std_logic_vector(31 downto 0);
        r_data2_out : out std_logic_vector(31 downto 0);
        pc_in       : in  std_logic_vector(11 downto 0);
        pc_out      : out std_logic_vector(11 downto 0);
        Addr_1_in   : in  std_logic_vector(2 downto 0);
        Addr_1_out  : out std_logic_vector(2 downto 0);
        Addr_2_in   : in  std_logic_vector(2 downto 0);
        Addr_2_out  : out std_logic_vector(2 downto 0);
        imm_in      : in  std_logic_vector(15 downto 0);
        imm_out     : out std_logic_vector(15 downto 0);
        wb_addr_in  : in  std_logic_vector(2 downto 0);
        wb_addr_out : out std_logic_vector(2 downto 0);

        -- EX1 Control
        op_code_in         : in  std_logic_vector(4 downto 0);
        op_code_out        : out std_logic_vector(4 downto 0);
        inc_in             : in  std_logic;
        inc_out            : out std_logic;
        use_imm_in         : in  std_logic;
        use_imm_out        : out std_logic;
        in_instruction_in  : in  std_logic;
        in_instruction_out : out std_logic;
        ccr_en_in          : in  std_logic_vector(2 downto 0);
        ccr_en_out         : out std_logic_vector(2 downto 0);
        swap_c2_in         : in  std_logic;
        swap_c2_out        : out std_logic;

        -- EX2 Control
        addr_sel_in  : in  std_logic_vector(2 downto 0);
        addr_sel_out : out std_logic_vector(2 downto 0);
        int_in       : in  std_logic;
        int_out      : out std_logic;
        call_in      : in  std_logic;
        call_out     : out std_logic;
        ret_in       : in  std_logic;
        ret_out      : out std_logic;
        rti_in       : in  std_logic;
        rti_out      : out std_logic;
        hlt_in       : in  std_logic;
        hlt_out      : out std_logic;
        is_jmp_in    : in  std_logic;
        is_jmp_out   : out std_logic;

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
        sp_ctrl_in     : in  std_logic_vector(1 downto 0);  -- MEM: SP update
        sp_ctrl_out    : out std_logic_vector(1 downto 0);
        pred_taken_in  : in  std_logic;                     -- dynamic prediction made in decode
        pred_taken_out : out std_logic
    );
end entity ID_EX1;

architecture rtl of ID_EX1 is
begin
    process(clk)
    begin
        if rising_edge(clk) then
            if flush = '1' then
                index_out          <= '0';
                r_data1_out        <= (others => '0');
                r_data2_out        <= (others => '0');
                pc_out             <= (others => '0');
                Addr_1_out         <= (others => '0');
                Addr_2_out         <= (others => '0');
                imm_out            <= (others => '0');
                wb_addr_out        <= (others => '0');
                op_code_out        <= (others => '0');
                inc_out            <= '0';
                use_imm_out        <= '0';
                in_instruction_out <= '0';
                ccr_en_out         <= (others => '0');
                swap_c2_out        <= '0';
                addr_sel_out       <= (others => '0');
                int_out            <= '0';
                call_out           <= '0';
                ret_out            <= '0';
                rti_out            <= '0';
                hlt_out            <= '0';
                is_jmp_out         <= '0';
                mem_read_out       <= '0';
                mem_write_en_out   <= '0';
                wr_select_out      <= (others => '0');
                ccr_src_out        <= '0';
                reg_wr_en_out      <= '0';
                wb_sel_out         <= (others => '0');
                output_en_out      <= '0';
                sp_ctrl_out        <= (others => '0');
                pred_taken_out     <= '0';

            elsif stall = '0' then
                index_out          <= index_in;
                r_data1_out        <= r_data1_in;
                r_data2_out        <= r_data2_in;
                pc_out             <= pc_in;
                Addr_1_out         <= Addr_1_in;
                Addr_2_out         <= Addr_2_in;
                imm_out            <= imm_in;
                wb_addr_out        <= wb_addr_in;
                op_code_out        <= op_code_in;
                inc_out            <= inc_in;
                use_imm_out        <= use_imm_in;
                in_instruction_out <= in_instruction_in;
                ccr_en_out         <= ccr_en_in;
                swap_c2_out        <= swap_c2_in;
                addr_sel_out       <= addr_sel_in;
                int_out            <= int_in;
                call_out           <= call_in;
                ret_out            <= ret_in;
                rti_out            <= rti_in;
                hlt_out            <= hlt_in;
                is_jmp_out         <= is_jmp_in;
                mem_read_out       <= mem_read_in;
                mem_write_en_out   <= mem_write_en_in;
                wr_select_out      <= wr_select_in;
                ccr_src_out        <= ccr_src_in;
                reg_wr_en_out      <= reg_wr_en_in;
                wb_sel_out         <= wb_sel_in;
                output_en_out      <= output_en_in;
                sp_ctrl_out        <= sp_ctrl_in;
                pred_taken_out     <= pred_taken_in;
            end if;
        end if;
    end process;
end architecture rtl;