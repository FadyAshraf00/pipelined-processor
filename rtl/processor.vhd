library ieee;
use ieee.std_logic_1164.all;

-- ============================================================================
-- Processor top level: 6-stage pipeline
--   IF -> IF_ID -> ID -> ID_EX1 -> EX1 -> EX1_EX2 -> EX2 -> EX2_MEM -> MEM
--   -> MEM_WB -> WB
--
-- DYNAMIC_PREDICTION
--   false : static not-taken prediction (the version used for ranking).
--           Dynamic_predictor is not built; its outputs are '0'.
--   true  : 2-bit dynamic prediction (Dynamic_predictor); predicted-taken
--           jumps redirect fetch from decode.
-- ============================================================================
entity processor is
    generic (
        DYNAMIC_PREDICTION : boolean := false
    );
    port (
        clk       : in  std_logic;
        reset     : in  std_logic;                      -- RESET.IN
        interrupt : in  std_logic;                      -- INTR.IN
        in_port   : in  std_logic_vector(31 downto 0);  -- IN.PORT
        out_port  : out std_logic_vector(31 downto 0)   -- OUT.PORT
    );
end entity processor;

architecture rtl of processor is

    -- Hazard unit -------------------------------------------------------------
    signal pc_src                                   : std_logic_vector(2 downto 0);
    signal addr_sel                                 : std_logic_vector(2 downto 0);
    signal if_id_stall, id_ex1_stall, ex1_ex2_stall : std_logic;
    signal ex2_mem_stall, mem_wb_stall              : std_logic;
    signal if_id_flush, id_ex1_flush, ex1_ex2_flush : std_logic;
    signal ex2_mem_flush, mem_wb_flush              : std_logic;
    signal int_cycle2, hw_push                      : std_logic;
    signal mem_op                                   : std_logic;

    -- Branch prediction -------------------------------------------------------
    signal predict_taken_dec : std_logic;
    signal mispredict_ex2    : std_logic;

    -- Forwarding unit ---------------------------------------------------------
    signal rsrc1_sel      : std_logic_vector(2 downto 0);
    signal rsrc2_sel      : std_logic_vector(1 downto 0);
    signal load_use       : std_logic;
    signal mem_to_reg_ex1 : std_logic;
    signal mem_to_reg_ex2 : std_logic;

    -- IF ----------------------------------------------------------------------
    signal pc, pc_plus1, if_instruction : std_logic_vector(31 downto 0);

    -- IF_ID -------------------------------------------------------------------
    signal ifid_pc, ifid_inst : std_logic_vector(31 downto 0);

    -- ID ----------------------------------------------------------------------
    signal id_index                      : std_logic;
    signal id_r_data1, id_r_data2        : std_logic_vector(31 downto 0);
    signal id_addr1, id_addr2, id_wb_addr: std_logic_vector(2 downto 0);
    signal id_haz_addr2                  : std_logic_vector(2 downto 0);
    signal id_imm                        : std_logic_vector(15 downto 0);
    signal id_op_code                    : std_logic_vector(4 downto 0);
    signal id_hlt, id_rti, id_ret, id_int, id_call : std_logic;
    signal id_sp_ctrl                    : std_logic_vector(1 downto 0);
    signal id_addr_sel                   : std_logic_vector(2 downto 0);
    signal id_wr_select                  : std_logic_vector(1 downto 0);
    signal id_mem_wr_en, id_reg_wr_en    : std_logic;
    signal id_swap, id_swap_2            : std_logic;
    signal id_ccr_en                     : std_logic_vector(2 downto 0);
    signal id_jmp_type                   : std_logic_vector(1 downto 0);
    signal id_is_jmp                     : std_logic;
    signal id_wb_sel                     : std_logic_vector(1 downto 0);
    signal id_output_en, id_inc, id_use_imm, id_mem_read, id_in_en, id_ccr_src : std_logic;
    signal id_uncond_addr                : std_logic_vector(14 downto 0);
    signal id_jmp_uncond                 : std_logic;

    -- ID_EX1 ------------------------------------------------------------------
    signal e1_index                     : std_logic;
    signal e1_r_data1, e1_r_data2       : std_logic_vector(31 downto 0);
    signal e1_pc                        : std_logic_vector(11 downto 0);
    signal e1_addr1, e1_addr2, e1_wb_addr : std_logic_vector(2 downto 0);
    signal e1_imm                       : std_logic_vector(15 downto 0);
    signal e1_op_code                   : std_logic_vector(4 downto 0);
    signal e1_inc, e1_use_imm, e1_in, e1_swap_c2 : std_logic;
    signal e1_ccr_en                    : std_logic_vector(2 downto 0);
    signal e1_addr_sel                  : std_logic_vector(2 downto 0);
    signal e1_int, e1_call, e1_ret, e1_rti, e1_hlt, e1_is_jmp : std_logic;
    signal e1_mem_read, e1_mem_wr_en    : std_logic;
    signal e1_wr_select                 : std_logic_vector(1 downto 0);
    signal e1_ccr_src, e1_reg_wr_en     : std_logic;
    signal e1_wb_sel                    : std_logic_vector(1 downto 0);
    signal e1_output_en                 : std_logic;
    signal e1_sp_ctrl                   : std_logic_vector(1 downto 0);
    signal e1_pred_taken                : std_logic;

    -- EX1 ---------------------------------------------------------------------
    signal ex1_alu_result, ex1_src1, ex1_src2, ex1_imm : std_logic_vector(31 downto 0);
    signal ex1_ccr, ex1_flags            : std_logic_vector(2 downto 0);
    signal ex1_jmp_type                  : std_logic_vector(1 downto 0);

    -- EX1_EX2 -----------------------------------------------------------------
    signal e2_alu_result, e2_r_data1, e2_imm, e2_src2 : std_logic_vector(31 downto 0);
    signal e2_index                      : std_logic;
    signal e2_ccr                        : std_logic_vector(2 downto 0);
    signal e2_wb_addr, e2_addr2          : std_logic_vector(2 downto 0);
    signal e2_pc                         : std_logic_vector(11 downto 0);
    signal e2_addr_sel                   : std_logic_vector(2 downto 0);
    signal e2_int, e2_call, e2_ret, e2_rti, e2_hlt, e2_is_jmp : std_logic;
    signal e2_mem_read, e2_mem_wr_en     : std_logic;
    signal e2_wr_select                  : std_logic_vector(1 downto 0);
    signal e2_ccr_src, e2_reg_wr_en      : std_logic;
    signal e2_wb_sel                     : std_logic_vector(1 downto 0);
    signal e2_output_en                  : std_logic;
    signal e2_sp_ctrl, e2_jmp_type       : std_logic_vector(1 downto 0);
    signal e2_pred_taken                 : std_logic;

    -- EX2 ---------------------------------------------------------------------
    signal jmp_taken                     : std_logic;
    signal branch_addr, ex2_mem_addr     : std_logic_vector(31 downto 0);
    signal clr_flags                     : std_logic_vector(2 downto 0);
    signal e2_jmp_uncond                 : std_logic;

    -- EX2_MEM -----------------------------------------------------------------
    signal m_src2, m_alu_result, m_imm   : std_logic_vector(31 downto 0);
    signal m_pc                          : std_logic_vector(11 downto 0);
    signal m_wb_addr                     : std_logic_vector(2 downto 0);
    signal m_index                       : std_logic;
    signal m_mem_read, m_mem_wr_en       : std_logic;
    signal m_wr_select                   : std_logic_vector(1 downto 0);
    signal m_ccr_src, m_reg_wr_en        : std_logic;
    signal m_wb_sel                      : std_logic_vector(1 downto 0);
    signal m_output_en                   : std_logic;
    signal m_sp_ctrl                     : std_logic_vector(1 downto 0);

    -- MEM ---------------------------------------------------------------------
    signal mem_rdata, sp                 : std_logic_vector(31 downto 0);

    -- MEM_WB ------------------------------------------------------------------
    signal w_alu_result, w_mem_data, w_imm : std_logic_vector(31 downto 0);
    signal w_wb_addr                     : std_logic_vector(2 downto 0);
    signal w_reg_wr_en                   : std_logic;
    signal w_wb_sel                      : std_logic_vector(1 downto 0);
    signal w_output_en                   : std_logic;

    -- WB ----------------------------------------------------------------------
    signal wb_data                       : std_logic_vector(31 downto 0);

begin

    -- =========================================================================
    -- Hazard detection, forwarding and branch prediction
    -- =========================================================================
    mem_op <= m_mem_read or m_mem_wr_en;

    hazard : entity work.Hazard_unit
        generic map (DYNAMIC_PREDICTION => DYNAMIC_PREDICTION)
        port map (
            clk               => clk,
            reset             => reset,
            HW_int            => interrupt,
            jmp_taken         => jmp_taken,
            addr_sel_in       => e2_addr_sel,
            int_ex2           => e2_int,
            call_ex2          => e2_call,
            swap_dec          => id_swap,
            load_use          => load_use,
            mem_op            => mem_op,
            ret               => e2_ret,
            rti               => e2_rti,
            hlt               => e2_hlt,
            pc_src            => pc_src,
            addr_sel_out      => addr_sel,
            IF_ID_stall       => if_id_stall,
            ID_EX1_stall      => id_ex1_stall,
            EX1_EX2_stall     => ex1_ex2_stall,
            EX2_MEM_stall     => ex2_mem_stall,
            MEM_WB_stall      => mem_wb_stall,
            IF_ID_fulsh       => if_id_flush,
            ID_EX1_fulsh      => id_ex1_flush,
            EX1_EX2_fulsh     => ex1_ex2_flush,
            EX2_MEM_fulsh     => ex2_mem_flush,
            MEM_WB_fulsh      => mem_wb_flush,
            predict_taken_dec => predict_taken_dec,
            mispredict_ex2    => mispredict_ex2,
            swap2_dec         => id_swap_2,
            int_cycle2        => int_cycle2,
            hw_push           => hw_push
        );

    mem_to_reg_ex1 <= e1_mem_read and e1_reg_wr_en;   -- POP / LDD in EX1
    mem_to_reg_ex2 <= e2_mem_read and e2_reg_wr_en;   -- POP / LDD in EX2

    -- Load-use check for SWAP: while SWAP's first move is in decode, also
    -- check Rdst (read by its second move) on the unused second-source input.
    -- The stall then comes before the SWAP, so its two moves stay back to
    -- back and the forwarding unit's swap-cycle-2 rule (skip EX2) holds.
    id_haz_addr2 <= ifid_inst(26 downto 24) when (id_swap = '1' and id_swap_2 = '0')
                    else id_addr2;

    forwarding : entity work.forwarding_unit
        port map (
            EX1_Rsrc1       => e1_addr1,
            DEC_Rsrc1       => id_addr1,
            EX1_Rsrc2       => e1_addr2,
            DEC_Rsrc2       => id_haz_addr2,
            Rdst_addr_EX1   => e1_wb_addr,
            Rdst_addr_EX2   => e2_wb_addr,
            Rdst_addr_MEM   => m_wb_addr,
            Rdst_addr_WB    => w_wb_addr,
            mem_to_reg_EX1  => mem_to_reg_ex1,
            mem_to_reg_EX2  => mem_to_reg_ex2,
            EX2_write_reg   => e2_reg_wr_en,
            MEM_write_reg   => m_reg_wr_en,
            WB_write_reg    => w_reg_wr_en,
            Swap_Cycle2     => e1_swap_c2,
            in_signal       => e1_in,
            Rsrc1_selector  => rsrc1_sel,
            Rsrc2_selector  => rsrc2_sel,
            Hazard_detected => load_use
        );

    id_jmp_uncond <= '1' when id_jmp_type = "00" else '0';
    e2_jmp_uncond <= '1' when e2_jmp_type = "00" else '0';

    dynamic_bp : if DYNAMIC_PREDICTION generate
        predictor : entity work.Dynamic_predictor
            port map (
                clk               => clk,
                reset             => reset,
                is_jmp_dec        => id_is_jmp,
                jmp_uncond_dec    => id_jmp_uncond,
                predict_taken_dec => predict_taken_dec,
                is_jmp_ex2        => e2_is_jmp,
                jmp_uncond_ex2    => e2_jmp_uncond,
                pred_taken_ex2    => e2_pred_taken,
                jmp_taken         => jmp_taken,
                mispredict_ex2    => mispredict_ex2
            );
    end generate;

    static_bp : if not DYNAMIC_PREDICTION generate
        predict_taken_dec <= '0';
        mispredict_ex2    <= '0';
    end generate;

    -- =========================================================================
    -- IF
    -- =========================================================================
    fetch : entity work.fetch_stage
        port map (
            clk         => clk,
            pc_src      => pc_src,
            mem_rdata   => mem_rdata,
            branch_addr => branch_addr,
            uncond_addr => id_uncond_addr,
            pc          => pc,
            pc_plus1    => pc_plus1,
            instruction => if_instruction
        );

    if_id_reg : entity work.IF_ID
        port map (
            clk             => clk,
            flush           => if_id_flush,
            stall           => if_id_stall,
            pc_in           => pc_plus1,
            pc_out          => ifid_pc,
            instruction_in  => if_instruction,
            instruction_out => ifid_inst
        );

    -- =========================================================================
    -- ID
    -- =========================================================================
    decode : entity work.decode_stage
        port map (
            clk         => clk,
            rst         => reset,
            instruction => ifid_inst,
            load_use    => load_use,
            kill        => ex1_ex2_flush,   -- reset / wrong path / HLT (not load-use)
            wb_we       => w_reg_wr_en,
            wb_addr_in  => w_wb_addr,
            wb_data     => wb_data,
            index       => id_index,
            r_data1     => id_r_data1,
            r_data2     => id_r_data2,
            addr1       => id_addr1,
            addr2       => id_addr2,
            imm         => id_imm,
            wb_addr     => id_wb_addr,
            op_code     => id_op_code,
            hlt         => id_hlt,
            rti         => id_rti,
            ret         => id_ret,
            int         => id_int,
            call        => id_call,
            sp_ctrl     => id_sp_ctrl,
            addr_select => id_addr_sel,
            wr_select   => id_wr_select,
            mem_wr_en   => id_mem_wr_en,
            reg_wr_en   => id_reg_wr_en,
            swap        => id_swap,
            ccr_en      => id_ccr_en,
            jmp_type    => id_jmp_type,
            is_jmp      => id_is_jmp,
            wb_sel      => id_wb_sel,
            output_en   => id_output_en,
            inc         => id_inc,
            use_imm     => id_use_imm,
            mem_read    => id_mem_read,
            in_en       => id_in_en,
            ccr_src     => id_ccr_src,
            swap_2      => id_swap_2,
            uncond_addr => id_uncond_addr
        );

    id_ex1_reg : entity work.ID_EX1
        port map (
            clk                => clk,
            flush              => id_ex1_flush,
            stall              => id_ex1_stall,
            index_in           => id_index,
            index_out          => e1_index,
            r_data1_in         => id_r_data1,
            r_data1_out        => e1_r_data1,
            r_data2_in         => id_r_data2,
            r_data2_out        => e1_r_data2,
            pc_in              => ifid_pc(11 downto 0),
            pc_out             => e1_pc,
            Addr_1_in          => id_addr1,
            Addr_1_out         => e1_addr1,
            Addr_2_in          => id_addr2,
            Addr_2_out         => e1_addr2,
            imm_in             => id_imm,
            imm_out            => e1_imm,
            wb_addr_in         => id_wb_addr,
            wb_addr_out        => e1_wb_addr,
            op_code_in         => id_op_code,
            op_code_out        => e1_op_code,
            inc_in             => id_inc,
            inc_out            => e1_inc,
            use_imm_in         => id_use_imm,
            use_imm_out        => e1_use_imm,
            in_instruction_in  => id_in_en,
            in_instruction_out => e1_in,
            ccr_en_in          => id_ccr_en,
            ccr_en_out         => e1_ccr_en,
            swap_c2_in         => id_swap_2,
            swap_c2_out        => e1_swap_c2,
            addr_sel_in        => id_addr_sel,
            addr_sel_out       => e1_addr_sel,
            int_in             => id_int,
            int_out            => e1_int,
            call_in            => id_call,
            call_out           => e1_call,
            ret_in             => id_ret,
            ret_out            => e1_ret,
            rti_in             => id_rti,
            rti_out            => e1_rti,
            hlt_in             => id_hlt,
            hlt_out            => e1_hlt,
            is_jmp_in          => id_is_jmp,
            is_jmp_out         => e1_is_jmp,
            mem_read_in        => id_mem_read,
            mem_read_out       => e1_mem_read,
            mem_write_en_in    => id_mem_wr_en,
            mem_write_en_out   => e1_mem_wr_en,
            wr_select_in       => id_wr_select,
            wr_select_out      => e1_wr_select,
            ccr_src_in         => id_ccr_src,
            ccr_src_out        => e1_ccr_src,
            reg_wr_en_in       => id_reg_wr_en,
            reg_wr_en_out      => e1_reg_wr_en,
            wb_sel_in          => id_wb_sel,
            wb_sel_out         => e1_wb_sel,
            output_en_in       => id_output_en,
            output_en_out      => e1_output_en,
            sp_ctrl_in         => id_sp_ctrl,
            sp_ctrl_out        => e1_sp_ctrl,
            pred_taken_in      => predict_taken_dec,
            pred_taken_out     => e1_pred_taken
        );

    -- =========================================================================
    -- EX1
    -- =========================================================================
    ex1 : entity work.ex1_stage
        port map (
            clk            => clk,
            rst            => reset,
            r_data1        => e1_r_data1,
            r_data2        => e1_r_data2,
            imm            => e1_imm,
            op_code        => e1_op_code,
            inc            => e1_inc,
            use_imm        => e1_use_imm,
            ccr_en         => e1_ccr_en,
            rsrc1_sel      => rsrc1_sel,
            rsrc2_sel      => rsrc2_sel,
            fwd_ex2        => e2_alu_result,
            fwd_mem        => m_alu_result,
            fwd_wb         => wb_data,
            in_port        => in_port,
            kill           => ex1_ex2_flush,
            clr_flags      => clr_flags,
            ccr_src_mem    => m_ccr_src,
            reserved_flags => mem_rdata(31 downto 29),
            alu_result     => ex1_alu_result,
            src1           => ex1_src1,
            src2           => ex1_src2,
            imm_ext        => ex1_imm,
            ccr_out        => ex1_ccr,
            jmp_type       => ex1_jmp_type,
            flags          => ex1_flags
        );

    ex1_ex2_reg : entity work.EX1_EX2
        port map (
            clk              => clk,
            flush            => ex1_ex2_flush,
            stall            => ex1_ex2_stall,
            ALU_result_in    => ex1_alu_result,
            ALU_result_out   => e2_alu_result,
            index_in         => e1_index,
            index_out        => e2_index,
            r_data1_in       => ex1_src1,
            r_data1_out      => e2_r_data1,
            ccr_in           => ex1_ccr,
            ccr_out          => e2_ccr,
            imm_in           => ex1_imm,
            imm_out          => e2_imm,
            src2_in          => ex1_src2,
            src2_out         => e2_src2,
            wb_addr_in       => e1_wb_addr,
            wb_addr_out      => e2_wb_addr,
            pc_in            => e1_pc,
            pc_out           => e2_pc,
            addr2_in         => e1_addr2,
            addr2_out        => e2_addr2,
            addr_sel_in      => e1_addr_sel,
            addr_sel_out     => e2_addr_sel,
            int_in           => e1_int,
            int_out          => e2_int,
            call_in          => e1_call,
            call_out         => e2_call,
            ret_in           => e1_ret,
            ret_out          => e2_ret,
            rti_in           => e1_rti,
            rti_out          => e2_rti,
            hlt_in           => e1_hlt,
            hlt_out          => e2_hlt,
            is_jmp_in        => e1_is_jmp,
            is_jmp_out       => e2_is_jmp,
            mem_read_in      => e1_mem_read,
            mem_read_out     => e2_mem_read,
            mem_write_en_in  => e1_mem_wr_en,
            mem_write_en_out => e2_mem_wr_en,
            wr_select_in     => e1_wr_select,
            wr_select_out    => e2_wr_select,
            ccr_src_in       => e1_ccr_src,
            ccr_src_out      => e2_ccr_src,
            reg_wr_en_in     => e1_reg_wr_en,
            reg_wr_en_out    => e2_reg_wr_en,
            wb_sel_in        => e1_wb_sel,
            wb_sel_out       => e2_wb_sel,
            output_en_in     => e1_output_en,
            output_en_out    => e2_output_en,
            sp_ctrl_in       => e1_sp_ctrl,
            sp_ctrl_out      => e2_sp_ctrl,
            jmp_type_in      => ex1_jmp_type,
            jmp_type_out     => e2_jmp_type,
            pred_taken_in    => e1_pred_taken,
            pred_taken_out   => e2_pred_taken
        );

    -- =========================================================================
    -- EX2
    -- =========================================================================
    ex2 : entity work.ex2_stage
        generic map (DYNAMIC_PREDICTION => DYNAMIC_PREDICTION)
        port map (
            src2        => e2_src2,
            imm         => e2_imm,
            ccr         => e2_ccr,
            pc          => e2_pc,
            is_jmp      => e2_is_jmp,
            jmp_type    => e2_jmp_type,
            pred_taken  => e2_pred_taken,
            jmp_taken   => jmp_taken,
            branch_addr => branch_addr,
            mem_addr    => ex2_mem_addr,
            clr_flags   => clr_flags
        );

    ex2_mem_reg : entity work.EX2_MEM
        port map (
            clk              => clk,
            flush            => ex2_mem_flush,
            stall            => ex2_mem_stall,
            src2_in          => ex2_mem_addr,      -- LDD / STD address
            src2_out         => m_src2,
            pc_in            => e2_pc,
            pc_out           => m_pc,
            wb_addr_in       => e2_wb_addr,
            wb_addr_out      => m_wb_addr,
            index_in         => e2_index,
            index_out        => m_index,
            ALU_result_in    => e2_alu_result,
            ALU_result_out   => m_alu_result,
            imm_in           => e2_imm,
            imm_out          => m_imm,
            mem_read_in      => e2_mem_read,
            mem_read_out     => m_mem_read,
            mem_write_en_in  => e2_mem_wr_en,
            mem_write_en_out => m_mem_wr_en,
            wr_select_in     => e2_wr_select,
            wr_select_out    => m_wr_select,
            ccr_src_in       => e2_ccr_src,
            ccr_src_out      => m_ccr_src,
            reg_wr_en_in     => e2_reg_wr_en,
            reg_wr_en_out    => m_reg_wr_en,
            wb_sel_in        => e2_wb_sel,
            wb_sel_out       => m_wb_sel,
            output_en_in     => e2_output_en,
            output_en_out    => m_output_en,
            sp_ctrl_in       => e2_sp_ctrl,
            sp_ctrl_out      => m_sp_ctrl
        );

    -- =========================================================================
    -- MEM
    -- =========================================================================
    mem : entity work.mem_stage
        port map (
            clk        => clk,
            rst        => reset,
            addr_sel   => addr_sel,
            int_cycle2 => int_cycle2,
            hw_push    => hw_push,
            alu_result => m_alu_result,
            mem_addr   => m_src2,
            pc_ret     => m_pc,
            index      => m_index,
            mem_wr_en  => m_mem_wr_en,
            wr_select  => m_wr_select,
            sp_ctrl    => m_sp_ctrl,
            pc         => pc,
            flags      => ex1_flags,
            mem_rdata  => mem_rdata,
            sp         => sp
        );

    mem_wb_reg : entity work.MEM_WB
        port map (
            clk            => clk,
            flush          => mem_wb_flush,
            stall          => mem_wb_stall,
            ALU_result_in  => m_alu_result,
            ALU_result_out => w_alu_result,
            mem_data_in    => mem_rdata,
            mem_data_out   => w_mem_data,
            imm_in         => m_imm,
            imm_out        => w_imm,
            wb_addr_in     => m_wb_addr,
            wb_addr_out    => w_wb_addr,
            reg_wr_en_in   => m_reg_wr_en,
            reg_wr_en_out  => w_reg_wr_en,
            wb_sel_in      => m_wb_sel,
            wb_sel_out     => w_wb_sel,
            output_en_in   => m_output_en,
            output_en_out  => w_output_en
        );

    -- =========================================================================
    -- WB
    -- =========================================================================
    wb : entity work.wb_stage
        port map (
            clk        => clk,
            rst        => reset,
            alu_result => w_alu_result,
            mem_data   => w_mem_data,
            imm        => w_imm,
            wb_sel     => w_wb_sel,
            output_en  => w_output_en,
            wb_data    => wb_data,
            out_port   => out_port
        );

end architecture rtl;
