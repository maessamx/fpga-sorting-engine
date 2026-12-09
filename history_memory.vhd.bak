library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- History memory: keeps the results of the last DEPTH sort operations.
--
-- How it works (like a stack of plates):
--   * every time "save" = '1', all old results move one place down
--     and the new result goes on top (hist(0)).
--   * if the memory is full, the oldest result falls out of the bottom.
--   * so hist(0) is always the LAST operation, hist(1) the one before it, ...
--
-- Reading:  sel = 1 -> last operation, sel = 2 -> the one before it, ... sel = DEPTH
entity history_memory is
    generic (
        DEPTH : integer := 5
    );
    Port (
        clk   : in  STD_LOGIC;
        save  : in  STD_LOGIC;                 -- 1-clock pulse: store a new result
        in_0  : in  unsigned(2 downto 0);
        in_1  : in  unsigned(2 downto 0);
        in_2  : in  unsigned(2 downto 0);
        in_3  : in  unsigned(2 downto 0);
        sel   : in  integer range 0 to DEPTH;  -- which old operation to read
        out_0 : out unsigned(2 downto 0);
        out_1 : out unsigned(2 downto 0);
        out_2 : out unsigned(2 downto 0);
        out_3 : out unsigned(2 downto 0);
        count : out integer range 0 to DEPTH   -- how many results are stored
    );
end history_memory;

architecture Behavioral of history_memory is
    type entry_type is array (0 to 3) of unsigned(2 downto 0);        -- one operation = 4 numbers
    type hist_type  is array (0 to DEPTH - 1) of entry_type;          -- DEPTH operations

    signal hist : hist_type := (others => (others => (others => '0')));
    signal cnt  : integer range 0 to DEPTH := 0;
begin

    -- write: shift everything down one place, put the new result on top
    process(clk)
    begin
        if rising_edge(clk) then
            if save = '1' then
                for k in DEPTH - 1 downto 1 loop
                    hist(k) <= hist(k - 1);
                end loop;
                hist(0) <= (in_0, in_1, in_2, in_3);

                if cnt < DEPTH then
                    cnt <= cnt + 1;
                end if;
            end if;
        end if;
    end process;

    -- read: sel = 1 -> hist(0), sel = 2 -> hist(1), ...
    process(sel, hist)
        variable idx : integer range 0 to DEPTH - 1;
    begin
        if sel = 0 then
            idx := 0;
        else
            idx := sel - 1;
        end if;
        out_0 <= hist(idx)(0);
        out_1 <= hist(idx)(1);
        out_2 <= hist(idx)(2);
        out_3 <= hist(idx)(3);
    end process;

    count <= cnt;

end Behavioral;
