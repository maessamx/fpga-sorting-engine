library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity seven_seg_decoder is
    Port (
        digit    : in  integer range 0 to 9;
        segments : out STD_LOGIC_VECTOR(6 downto 0)
    );
end seven_seg_decoder;

architecture Behavioral of seven_seg_decoder is
begin
    process(digit)
    begin
        case digit is
            when 0 => segments <= "1000000";
            when 1 => segments <= "1111001";
            when 2 => segments <= "0100100";
            when 3 => segments <= "0110000";
            when 4 => segments <= "0011001";
            when 5 => segments <= "0010010";
            when 6 => segments <= "0000010";
            when 7 => segments <= "1111000";
            when 8 => segments <= "0000000";
            when 9 => segments <= "0010000";
            when others => segments <= "1000000";
        end case;
    end process;

end Behavioral;