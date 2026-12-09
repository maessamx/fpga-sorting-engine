library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity bubble_sorter is
    Port (
        clk   : in  STD_LOGIC;
        en    : in  STD_LOGIC; -- work when status =4 only afteer entered lal numbers 
        in_0  : in  unsigned(2 downto 0);
        in_1  : in  unsigned(2 downto 0);
        in_2  : in  unsigned(2 downto 0);
        in_3  : in  unsigned(2 downto 0);
        out_0 : out unsigned(2 downto 0);
        out_1 : out unsigned(2 downto 0);
        out_2 : out unsigned(2 downto 0);
        out_3 : out unsigned(2 downto 0);
        done  : out STD_LOGIC
    );
end bubble_sorter;

architecture Behavioral of bubble_sorter is
    type arr_type is array (0 to 3) of unsigned(2 downto 0);
    signal arr     : arr_type := (others => (others => '0'));
    signal started : std_logic := '0';
    signal running : std_logic := '0';
    signal pass    : integer range 0 to 2 := 0;
    signal idx     : integer range 0 to 2 := 0;
begin

    process(clk)
    begin
        if rising_edge(clk) then
            if en = '0' then
                started <= '0';
                running <= '0';
                done    <= '0';
                pass    <= 0;
                idx     <= 0;

            elsif started = '0' then
                arr(0)  <= in_0;
                arr(1)  <= in_1;
                arr(2)  <= in_2;
                arr(3)  <= in_3;
                started <= '1';
                running <= '1';
                done    <= '0';
                pass    <= 0;
                idx     <= 0;

            elsif running = '1' then
                if arr(idx) > arr(idx + 1) then
                    arr(idx)     <= arr(idx + 1);
                    arr(idx + 1) <= arr(idx);
                end if;

                if idx < (2 - pass) then
                    idx <= idx + 1;
                elsif pass < 2 then
                    pass <= pass + 1;
                    idx  <= 0;
                else
                    running <= '0';
                    done    <= '1';
                end if;
            end if;
        end if;
    end process;

    out_0 <= arr(0);
    out_1 <= arr(1);
    out_2 <= arr(2);
    out_3 <= arr(3);

end Behavioral;