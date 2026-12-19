library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

-- ============================================================================
-- Global 2-bit dynamic branch predictor
--
-- One saturating counter shared by every conditional branch:
--   00, 01 -> predict not taken      10, 11 -> predict taken
-- JMP (unconditional) is always predicted taken and does not train the counter.
--
-- The prediction is made while the branch is in decode. Its bit
-- (predict_taken_dec) must travel with the branch through ID_EX1 and EX1_EX2
-- and come back as pred_taken_ex2, because the counter may change before
-- the branch reaches EX2.
--
-- Only used when Hazard_unit's DYNAMIC_PREDICTION generic is true. In the
-- static build leave it out (or tie its outputs to '0').
-- ============================================================================
entity Dynamic_predictor is
    port (
        clk   : in std_logic;
        reset : in std_logic;

        -- Decode stage
        is_jmp_dec        : in  std_logic;  -- JZ / JN / JC / JMP in decode
        jmp_uncond_dec    : in  std_logic;  -- JMP in decode
        predict_taken_dec : out std_logic;  -- to Hazard_unit and ID_EX1

        -- EX2 stage
        is_jmp_ex2     : in  std_logic;     -- JZ / JN / JC / JMP in EX2
        jmp_uncond_ex2 : in  std_logic;     -- JMP in EX2
        pred_taken_ex2 : in  std_logic;     -- prediction made for this branch
        jmp_taken      : in  std_logic;     -- real outcome
        mispredict_ex2 : out std_logic      -- to Hazard_unit
    );
end entity Dynamic_predictor;

architecture rtl of Dynamic_predictor is
    signal counter : unsigned(1 downto 0);
begin

    predict_taken_dec <= is_jmp_dec and (jmp_uncond_dec or counter(1));

    mispredict_ex2 <= is_jmp_ex2 and (pred_taken_ex2 xor jmp_taken);

    process(clk, reset)
    begin
        if reset = '1' then
            counter <= "01";                       -- weakly not taken
        elsif rising_edge(clk) then
            if is_jmp_ex2 = '1' and jmp_uncond_ex2 = '0' then
                if jmp_taken = '1' then
                    if counter /= "11" then
                        counter <= counter + 1;
                    end if;
                else
                    if counter /= "00" then
                        counter <= counter - 1;
                    end if;
                end if;
            end if;
        end if;
    end process;

end architecture rtl;
