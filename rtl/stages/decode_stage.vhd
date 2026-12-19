library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- ============================================================================
-- Decode stage
--
-- Control unit, register file and the SWAP logic.
--
-- SWAP Rdst, Rsrc stays 2 cycles in decode and is issued as two MOVs.
-- The Swap_2 FF says which one is issued:
--   Swap_2 = 0 : MOV Rdst <- Rsrc   (Addr1 = inst[23:21], wb_addr = inst[26:24])
--   Swap_2 = 1 : MOV Rsrc <- Rdst   (Addr1 = inst[26:24], wb_addr = inst[23:21])
-- Swap_2 <= Swap and not Swap_2. It holds during a load-use stall and is
-- cleared when the decode instruction is killed (kill = EX1_EX2 flush,
-- i.e. reset / wrong path / HLT).
--
-- Register file writes on the falling edge and reads combinationally, so
-- a value written by WB in this cycle is read here in the same cycle.
-- ============================================================================
entity decode_stage is
    port (
        clk         : in  std_logic;
        rst         : in  std_logic;
        instruction : in  std_logic_vector(31 downto 0);  -- IF_ID
        load_use    : in  std_logic;                      -- decode held (Forwarding_unit hazard)
        kill        : in  std_logic;                      -- decode instruction killed

        -- Write back (from WB)
        wb_we       : in  std_logic;
        wb_addr_in  : in  std_logic_vector(2 downto 0);
        wb_data     : in  std_logic_vector(31 downto 0);

        -- Datapath to ID_EX1
        index       : out std_logic;
        r_data1     : out std_logic_vector(31 downto 0);
        r_data2     : out std_logic_vector(31 downto 0);
        addr1       : out std_logic_vector(2 downto 0);   -- also DEC_Rsrc1
        addr2       : out std_logic_vector(2 downto 0);   -- also DEC_Rsrc2
        imm         : out std_logic_vector(15 downto 0);
        wb_addr     : out std_logic_vector(2 downto 0);
        op_code     : out std_logic_vector(4 downto 0);

        -- Control signals
        hlt         : out std_logic;
        rti         : out std_logic;
        ret         : out std_logic;
        int         : out std_logic;
        call        : out std_logic;
        sp_ctrl     : out std_logic_vector(1 downto 0);
        addr_select : out std_logic_vector(2 downto 0);
        wr_select   : out std_logic_vector(1 downto 0);
        mem_wr_en   : out std_logic;
        reg_wr_en   : out std_logic;
        swap        : out std_logic;
        ccr_en      : out std_logic_vector(2 downto 0);
        jmp_type    : out std_logic_vector(1 downto 0);
        is_jmp      : out std_logic;
        wb_sel      : out std_logic_vector(1 downto 0);
        output_en   : out std_logic;
        inc         : out std_logic;
        use_imm     : out std_logic;
        mem_read    : out std_logic;
        in_en       : out std_logic;
        ccr_src     : out std_logic;

        swap_2      : out std_logic;                      -- Swap_2 FF
        uncond_addr : out std_logic_vector(14 downto 0)   -- predicted jump target (to PC)
    );
end entity decode_stage;

architecture rtl of decode_stage is
    signal swap_i   : std_logic;
    signal swap_2_q : std_logic;
    signal addr1_i  : std_logic_vector(2 downto 0);
begin

    -- Control unit (INT's 2nd cycle is handled by Hazard_unit in MEM)
    cu : entity work.control_unit
        port map (
            opcode          => instruction(31 downto 27),
            interrupt_cycle => '0',
            HLT             => hlt,
            RTI             => rti,
            RET             => ret,
            INT             => int,
            CALL            => call,
            sp_ctrl         => sp_ctrl,
            addr_select     => addr_select,
            wr_select       => wr_select,
            mem_wr_en       => mem_wr_en,
            reg_wr_en       => reg_wr_en,
            swap            => swap_i,
            ccr_en          => ccr_en,
            jmp_type        => jmp_type,
            is_jmp          => is_jmp,
            wb_sel          => wb_sel,
            output_en       => output_en,
            inc             => inc,
            use_imm         => use_imm,
            mem_read        => mem_read,
            in_en           => in_en,
            CCR_src         => ccr_src
        );

    -- Swap_2 FF
    process(clk, rst)
    begin
        if rst = '1' then
            swap_2_q <= '0';
        elsif rising_edge(clk) then
            if kill = '1' then
                swap_2_q <= '0';
            elsif load_use = '0' then
                swap_2_q <= swap_i and not swap_2_q;
            end if;
        end if;
    end process;

    -- Address muxes (select = Swap_2)
    addr1_i <= instruction(23 downto 21) when swap_2_q = '0' else instruction(26 downto 24);
    wb_addr <= instruction(26 downto 24) when swap_2_q = '0' else instruction(23 downto 21);

    rf : entity work.reg_file
        port map (
            clk     => clk,
            rst     => rst,
            we      => wb_we,
            w_addr  => wb_addr_in,
            w_data  => wb_data,
            r_addr1 => addr1_i,
            r_addr2 => instruction(20 downto 18),
            r_data1 => r_data1,
            r_data2 => r_data2
        );

    addr1       <= addr1_i;
    addr2       <= instruction(20 downto 18);
    index       <= instruction(16);
    imm         <= instruction(15 downto 0);
    op_code     <= instruction(31 downto 27);
    swap        <= swap_i;
    swap_2      <= swap_2_q;
    uncond_addr <= instruction(14 downto 0);

end architecture rtl;
