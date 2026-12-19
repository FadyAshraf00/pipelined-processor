library ieee;
use ieee.std_logic_1164.all;

-- ============================================================================
-- Hazard detection unit
--
-- Timing assumed: the memory is read and written in the MEM stage
-- (address and data in the same cycle). While the MEM stage uses the
-- memory, the fetch stage cannot read an instruction.
--
-- pc_src encoding (pc.vhd):
--   "000" PC + 1          "001" branch_addr (EX2)    "010" uncond_addr (predicted target, decode)
--   "011" mem_data        "1xx" hold PC
--
-- addr_sel encoding (memory address mux):
--   "000" ALU result (LDD/STD)   "001" PC (fetch)   "010" index + 2 (INT vector)
--   "011" constant 1 (HW int)    "100" constant 0 (reset)   "101" SP
--
-- Hazards handled
--   * Structural (memory): MEM-stage access has priority; fetch waits
--     (PC held, bubble into IF_ID).
--   * SWAP: stays 2 cycles in decode. The decode-stage FF (Swap_2) says
--     which MOV is issued; the hazard unit only stalls fetch in the 1st cycle.
--   * Load-use / pop-use: load_use keeps the instruction in decode, bubble into EX1.
--   * Taken branch / CALL / RET / RTI / INT / HLT in EX2: younger
--     (wrong-path) instructions in IF_ID, ID_EX1 and EX1_EX2 are flushed.
--   * INT: stays 2 cycles in MEM. Cycle 1 pushes PC (addr_sel from the
--     instruction), cycle 2 reads M[index+2] into PC (int_cycle2 = '1').
--   * HW interrupt: fetch stops, the instructions already in the pipeline
--     finish, then one cycle pushes PC (hw_push = '1') and the next one loads
--     PC from M[1].
--   * HLT: PC frozen and bubbles injected until reset.
--   * Reset: every pipeline register flushed, PC <= M[0].
--   * Branch prediction: static not-taken, or (DYNAMIC_PREDICTION = true) the
--     result of the separate Dynamic_predictor block.
-- ============================================================================
entity Hazard_unit is
    generic (
        -- false: static not-taken prediction (ranking build)
        -- true : use predict_taken_dec / mispredict_ex2 from Dynamic_predictor
        DYNAMIC_PREDICTION : boolean := false
    );
    port (
        clk   : in std_logic;
        reset : in std_logic;
        HW_int: in std_logic;
        jmp_taken: in std_logic;                        -- EX2: branch/JMP taken
        addr_sel_in : in std_logic_vector(2 downto 0);  -- EX2 (EX1_EX2.addr_sel_out)
        int_ex2      : in std_logic;                    -- EX2
        call_ex2     : in std_logic;                    -- EX2
        swap_dec     : in std_logic;                    -- decode
        load_use     : in std_logic;                    -- forwarding unit
        mem_op       : in std_logic;                    -- EX2_MEM.mem_read or EX2_MEM.mem_wr_en
        ret          : in std_logic;                    -- EX2
        rti          : in std_logic;                    -- EX2
        hlt          : in std_logic;                    -- EX2
        pc_src       : out std_logic_vector(2 downto 0);
        addr_sel_out : out std_logic_vector(2 downto 0);
        IF_ID_stall  : out std_logic;
        ID_EX1_stall  : out std_logic;
        EX1_EX2_stall  : out std_logic;
        EX2_MEM_stall  : out std_logic;
        MEM_WB_stall  : out std_logic;
        IF_ID_fulsh  : out std_logic;
        ID_EX1_fulsh  : out std_logic;
        EX1_EX2_fulsh  : out std_logic;
        EX2_MEM_fulsh  : out std_logic;
        MEM_WB_fulsh  : out std_logic;

        -- Added ports ---------------------------------------------------
        -- From Dynamic_predictor (tie to '0' when DYNAMIC_PREDICTION = false)
        predict_taken_dec : in  std_logic;  -- branch in decode predicted taken
        mispredict_ex2    : in  std_logic;  -- branch in EX2 was mispredicted
        -- From the decode-stage SWAP FF
        swap2_dec         : in  std_logic;  -- '1': decode is issuing the 2nd MOV of SWAP
        -- To the datapath
        int_cycle2        : out std_logic;  -- '1': INT's 2nd MEM cycle (block mem write and SP change)
        hw_push           : out std_logic   -- '1': HW interrupt push cycle (mem write PC at SP, SP--, save flags)
    );
end entity Hazard_unit;

architecture rtl of Hazard_unit is

    constant PC_NEXT    : std_logic_vector(2 downto 0) := "000";
    constant PC_BRANCH  : std_logic_vector(2 downto 0) := "001";
    constant PC_PREDICT : std_logic_vector(2 downto 0) := "010";
    constant PC_MEM     : std_logic_vector(2 downto 0) := "011";
    constant PC_HOLD    : std_logic_vector(2 downto 0) := "100";

    constant ADDR_PC    : std_logic_vector(2 downto 0) := "001";
    constant ADDR_INT   : std_logic_vector(2 downto 0) := "010";
    constant ADDR_ONE   : std_logic_vector(2 downto 0) := "011";
    constant ADDR_ZERO  : std_logic_vector(2 downto 0) := "100";
    constant ADDR_SP    : std_logic_vector(2 downto 0) := "101";

    -- State -----------------------------------------------------------------
    signal addr_sel_mem : std_logic_vector(2 downto 0);  -- addr_sel of the MEM-stage instruction
    signal ret_mem      : std_logic;  -- RET/RTI in MEM
    signal int_mem      : std_logic;  -- INT in MEM
    signal int_cnt      : std_logic;  -- INT one-bit counter: 0 = push, 1 = load vector
    signal halted       : std_logic;
    signal hw_int_d     : std_logic;  -- HW_int delayed (edge detect)
    signal hw_pending   : std_logic;  -- HW interrupt waiting for the pipeline to drain
    signal hw_load      : std_logic;  -- HW interrupt: PC <= M[1] this cycle
    -- one valid bit per pipeline register (instruction or bubble), used to
    -- know when the pipeline has drained for the HW interrupt
    signal v_id, v_ex1, v_ex2, v_mem : std_logic;

    -- Combinational ---------------------------------------------------------
    signal int_c1, int_c2   : std_logic;
    signal br_redirect      : std_logic;
    signal ex2_redirect     : std_logic;
    signal ex2_kill         : std_logic;
    signal pc_from_mem      : std_logic;
    signal drained          : std_logic;
    signal hw_push_i        : std_logic;
    signal fetch_stop       : std_logic;
    signal dec_stall        : std_logic;
    signal predict_redirect : std_logic;

    signal if_id_flush_i, id_ex1_flush_i, ex1_ex2_flush_i, ex2_mem_flush_i, mem_wb_flush_i : std_logic;
    signal if_id_stall_i, ex2_mem_stall_i : std_logic;

begin

    -- INT in MEM: cycle 1 pushes PC, cycle 2 reads the vector
    int_c1 <= int_mem and not int_cnt;
    int_c2 <= int_mem and int_cnt;

    -- Branch resolved in EX2: static -> every taken branch redirects,
    -- dynamic -> only a mispredicted one does
    br_redirect  <= mispredict_ex2 when DYNAMIC_PREDICTION else jmp_taken;
    ex2_redirect <= br_redirect or call_ex2;                  -- PC <= branch_addr
    -- Instructions younger than these (in IF_ID, ID_EX1, EX1_EX2) are wrong path
    ex2_kill     <= ex2_redirect or int_ex2 or ret or rti or hlt;

    -- PC loaded from the data read in MEM this cycle
    pc_from_mem <= ret_mem or int_c2 or hw_load;

    -- HW interrupt: push once the pipeline holds no instruction
    drained   <= not (v_id or v_ex1 or v_ex2 or v_mem);
    hw_push_i <= hw_pending and drained and not halted and not hw_load;

    -- No instruction can be fetched this cycle (memory busy) or fetching is stopped
    fetch_stop <= mem_op or hw_pending or hw_load or halted;

    -- Decode keeps its instruction: load-use, or the 1st cycle of SWAP
    dec_stall <= load_use or (swap_dec and not swap2_dec);

    -- Dynamic prediction: taken branch leaving decode redirects fetch
    predict_redirect <= predict_taken_dec and not dec_stall and not ex2_kill and not halted
                        when DYNAMIC_PREDICTION else '0';

    -- PC source ---------------------------------------------------------------
    pc_src <= PC_MEM     when reset = '1'        else
              PC_MEM     when pc_from_mem = '1'  else
              PC_BRANCH  when ex2_redirect = '1' else
              PC_HOLD    when (ex2_kill or halted) = '1' else
              PC_PREDICT when predict_redirect = '1' else
              PC_HOLD    when (fetch_stop or dec_stall) = '1' else
              PC_NEXT;

    -- Memory address select ---------------------------------------------------
    addr_sel_out <= ADDR_ZERO    when reset = '1'     else
                    ADDR_ONE     when hw_load = '1'   else
                    ADDR_SP      when hw_push_i = '1' else
                    ADDR_INT     when int_c2 = '1'    else
                    addr_sel_mem when mem_op = '1'    else
                    ADDR_PC;

    -- Flushes -----------------------------------------------------------------
    if_id_flush_i   <= reset or ex2_kill or predict_redirect or
                       ((fetch_stop or hw_push_i) and not dec_stall);
    id_ex1_flush_i  <= reset or ex2_kill or halted or load_use;
    ex1_ex2_flush_i <= reset or ex2_kill or halted;
    ex2_mem_flush_i <= reset;
    mem_wb_flush_i  <= reset or int_c1;   -- INT stays in MEM: bubble into WB

    -- Stalls (flush has priority inside the pipeline registers) -----------
    if_id_stall_i   <= dec_stall;
    ex2_mem_stall_i <= int_c1;            -- INT stays in MEM for its 2nd cycle
    -- ID_EX1 and EX1_EX2 never need a stall: when INT is held in MEM they
    -- only hold bubbles (INT flushed them when it was in EX2).

    IF_ID_fulsh   <= if_id_flush_i;
    ID_EX1_fulsh  <= id_ex1_flush_i;
    EX1_EX2_fulsh <= ex1_ex2_flush_i;
    EX2_MEM_fulsh <= ex2_mem_flush_i;
    MEM_WB_fulsh  <= mem_wb_flush_i;

    IF_ID_stall   <= if_id_stall_i;
    ID_EX1_stall  <= '0';
    EX1_EX2_stall <= '0';
    EX2_MEM_stall <= ex2_mem_stall_i;
    MEM_WB_stall  <= '0';

    int_cycle2 <= int_c2;
    hw_push    <= hw_push_i;

    -- State -------------------------------------------------------------------
    process(clk, reset)
    begin
        if reset = '1' then
            addr_sel_mem <= ADDR_PC;
            ret_mem      <= '0';
            int_mem      <= '0';
            int_cnt      <= '0';
            halted       <= '0';
            hw_int_d     <= '0';
            hw_pending   <= '0';
            hw_load      <= '0';
            v_id         <= '0';
            v_ex1        <= '0';
            v_ex2        <= '0';
            v_mem        <= '0';
        elsif rising_edge(clk) then
            -- Copy of the EX2 info that moves into MEM with EX2_MEM
            if ex2_mem_stall_i = '0' then
                addr_sel_mem <= addr_sel_in;
                ret_mem      <= ret or rti;
                int_mem      <= int_ex2;
            end if;

            -- INT one-bit counter (counts the 2 MEM cycles)
            if int_mem = '1' then
                int_cnt <= not int_cnt;
            else
                int_cnt <= '0';
            end if;

            -- HLT: frozen until reset
            if hlt = '1' then
                halted <= '1';
            end if;

            -- HW interrupt: pending -> push cycle -> load cycle
            hw_int_d <= HW_int;
            if hw_push_i = '1' then
                hw_pending <= '0';
            end if;
            if HW_int = '1' and hw_int_d = '0' then
                hw_pending <= '1';
            end if;
            hw_load <= hw_push_i;

            -- Valid bits follow the pipeline registers
            if if_id_flush_i = '1' then
                v_id <= '0';
            elsif if_id_stall_i = '0' then
                v_id <= '1';
            end if;

            if id_ex1_flush_i = '1' then
                v_ex1 <= '0';
            else
                v_ex1 <= v_id;
            end if;

            if ex1_ex2_flush_i = '1' then
                v_ex2 <= '0';
            else
                v_ex2 <= v_ex1;
            end if;

            if ex2_mem_flush_i = '1' then
                v_mem <= '0';
            elsif ex2_mem_stall_i = '0' then
                v_mem <= v_ex2;
            end if;
        end if;
    end process;

end architecture rtl;
