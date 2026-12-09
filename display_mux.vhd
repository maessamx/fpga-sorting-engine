library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- 4-digit time-multiplexed display driver (Common-Anode, active-low T)
-- Each digit is ON for MUX_MAX clock cycles, then moves to the next one.
entity display_mux is
    generic (
        MUX_MAX : integer := 5000  -- 1 ms per digit at 50 MHz
    );
    Port (
        clk      : in  STD_LOGIC;
        d0       : in  integer range 0 to 9;
        d1       : in  integer range 0 to 9;
        d2       : in  integer range 0 to 9;
        d3       : in  integer range 0 to 9;
        segments : out STD_LOGIC_VECTOR(6 downto 0);
        T        : out STD_LOGIC_VECTOR(3 downto 0)
    );
end display_mux;

architecture Behavioral of display_mux is
    signal cnt       : integer range 0 to MUX_MAX := 0;
    signal sel       : integer range 0 to 3       := 0;
    signal cur_digit : integer range 0 to 9       := 0;
begin

    -- refresh counter + digit selector
    process(clk)
    begin
        if rising_edge(clk) then
            if cnt = MUX_MAX - 1 then
                cnt <= 0;
                if sel = 3 then
                    sel <= 0;
                else
                    sel <= sel + 1;
                end if;
            else
                cnt <= cnt + 1;
            end if;
        end if;
    end process;

    -- choose which digit value goes to the shared decoder + enable its anode
    process(sel, d0, d1, d2, d3)
    begin
        case sel is
            when 0      => cur_digit <= d0; T <= "1110";
            when 1      => cur_digit <= d1; T <= "1101";
            when 2      => cur_digit <= d2; T <= "1011";
            when others => cur_digit <= d3; T <= "0111";
        end case;
    end process;

    U_DEC: entity work.seven_seg_decoder
        port map ( digit => cur_digit, segments => segments );

end Behavioral;
