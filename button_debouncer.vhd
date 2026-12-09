library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity button_debouncer is
    generic (
        DEBOUNCE_MAX : integer := 500
    );
    Port (
        clk       : in  STD_LOGIC;
        btn_in    : in  STD_LOGIC;
        btn_pulse : out STD_LOGIC 
    );
end button_debouncer;

architecture Behavioral of button_debouncer is
    signal sync1, sync2 : std_logic := '1';
    signal btn_stable   : std_logic := '1';
    signal btn_prev     : std_logic := '1';
    signal cnt          : integer range 0 to DEBOUNCE_MAX := 0;
begin

    ---------------------------------------------------
    -- 1) Synchronize button input
    ---------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            sync1 <= btn_in;
            sync2 <= sync1;
        end if;
    end process;

    ---------------------------------------------------
    -- 2) Debounce logic using counter
    ---------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            if sync2 = btn_stable then
                cnt <= 0; -- no change
            else
                if cnt = DEBOUNCE_MAX then
                    btn_stable <= sync2; -- accept new stable value
                    cnt <= 0;
                else
                    cnt <= cnt + 1;
                end if;
            end if;
        end if;
    end process;

    ---------------------------------------------------
    -- 3) Edge detection (falling edge = pressed)
    ---------------------------------------------------
    process(clk)
    begin
        if rising_edge(clk) then
            btn_prev <= btn_stable;

            if (btn_stable = '0' and btn_prev = '1') then
                btn_pulse <= '1';
            else
                btn_pulse <= '0';
            end if;
        end if;
    end process;

end Behavioral;