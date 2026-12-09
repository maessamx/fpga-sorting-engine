library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Testbench for the full sortingengine (top level)
-- Enters 4 numbers with the buttons, waits for the sort,
-- and checks seg_0..seg_3 against the expected sorted values.
entity tb_sortingengine is
end tb_sortingengine;

architecture sim of tb_sortingengine is

    constant CLK_PERIOD : time := 20 ns;  -- 50 MHz

    signal clk      : std_logic := '0';
    signal btn_0    : std_logic := '1';   -- buttons are active-low
    signal btn_1    : std_logic := '1';
    signal btn_2    : std_logic := '1';
    signal btn_3    : std_logic := '1';
    signal btn_mem  : std_logic := '1';   -- [MEMORY]
    signal led      : std_logic_vector(3 downto 0);
    signal segments : std_logic_vector(6 downto 0);
    signal T        : std_logic_vector(3 downto 0);
    signal seg_0, seg_1, seg_2, seg_3 : std_logic_vector(6 downto 0);

    signal sim_done : boolean := false;

    type int_arr is array (0 to 3) of integer range 0 to 7;

    -- same table as seven_seg_decoder (Common-Anode)
    function seg_code(d : integer) return std_logic_vector is
    begin
        case d is
            when 0 => return "1000000";
            when 1 => return "1111001";
            when 2 => return "0100100";
            when 3 => return "0110000";
            when 4 => return "0011001";
            when 5 => return "0010010";
            when 6 => return "0000010";
            when 7 => return "1111000";
            when others => return "1000000";
        end case;
    end function;

begin

    UUT: entity work.sortingengine
        port map (
            clk => clk, btn_0 => btn_0, btn_1 => btn_1, btn_2 => btn_2, btn_3 => btn_3,
            btn_mem => btn_mem, led => led,
            segments => segments, T => T,
            seg_0 => seg_0, seg_1 => seg_1, seg_2 => seg_2, seg_3 => seg_3
        );

    clk_proc: process
    begin
        while not sim_done loop
            clk <= '0'; wait for CLK_PERIOD / 2;
            clk <= '1'; wait for CLK_PERIOD / 2;
        end loop;
        wait;
    end process;

    stim: process
        variable errors : integer := 0;

        -- press one button (active-low) then release it
        procedure press(signal b : out std_logic) is
        begin
            b <= '0';
            wait for 10 * CLK_PERIOD;
            b <= '1';
            wait for 10 * CLK_PERIOD;
        end procedure;

        -- enter one 3-bit value then confirm with btn_3
        procedure enter_value(v : integer) is
        begin
            if (v mod 2) = 1       then press(btn_0); end if;  -- bit 0
            if ((v / 2) mod 2) = 1 then press(btn_1); end if;  -- bit 1
            if ((v / 4) mod 2) = 1 then press(btn_2); end if;  -- bit 2
            press(btn_3);                                      -- confirm
        end procedure;

        procedure check_digit(name : string; actual : std_logic_vector; expected : integer) is
        begin
            if actual = seg_code(expected) then
                report name & " OK  (= " & integer'image(expected) & ")";
            else
                report name & " WRONG, expected " & integer'image(expected) severity error;
                errors := errors + 1;
            end if;
        end procedure;

        -- [MEMORY] check the 4 digits on the display
        procedure check_display(expected : int_arr) is
        begin
            check_digit("seg_0", seg_0, expected(0));
            check_digit("seg_1", seg_1, expected(1));
            check_digit("seg_2", seg_2, expected(2));
            check_digit("seg_3", seg_3, expected(3));
        end procedure;

        -- [MEMORY] LEDs show the viewed operation number (active-low binary)
        procedure check_led(expected : integer) is
        begin
            if led = not std_logic_vector(to_unsigned(expected, 4)) then
                report "led OK  (viewing op " & integer'image(expected) & ")";
            else
                report "led WRONG, expected op " & integer'image(expected) severity error;
                errors := errors + 1;
            end if;
        end procedure;

        procedure run_test(test_no : integer; inp : int_arr; expected : int_arr) is
        begin
            report "===== TEST " & integer'image(test_no) & " : input = "
                & integer'image(inp(0)) & " " & integer'image(inp(1)) & " "
                & integer'image(inp(2)) & " " & integer'image(inp(3));

            for i in 0 to 3 loop
                enter_value(inp(i));
            end loop;

            wait for 50 * CLK_PERIOD;   -- sorting needs ~8 cycles, wait extra

            check_digit("seg_0", seg_0, expected(0));
            check_digit("seg_1", seg_1, expected(1));
            check_digit("seg_2", seg_2, expected(2));
            check_digit("seg_3", seg_3, expected(3));

            press(btn_3);               -- reset system for next test
            wait for 10 * CLK_PERIOD;
        end procedure;

    begin
        wait for 5 * CLK_PERIOD;

        run_test(1, (5, 2, 7, 1), (1, 2, 5, 7));   -- random
        run_test(2, (7, 6, 5, 4), (4, 5, 6, 7));   -- reversed (worst case)
        run_test(3, (3, 0, 3, 0), (0, 0, 3, 3));   -- duplicates
        run_test(4, (0, 1, 2, 3), (0, 1, 2, 3));   -- already sorted

        --------------------------------------------------------------
        -- [MEMORY] tests
        --------------------------------------------------------------
        run_test(5, (6, 3, 0, 4), (0, 3, 4, 6));   -- memory now full (5 ops)
        run_test(6, (2, 7, 1, 1), (1, 1, 2, 7));   -- 6th op -> oldest (test 1) is dropped

        -- memory now holds (newest first):
        --   op 1 = test 6 : 1 1 2 7
        --   op 2 = test 5 : 0 3 4 6
        --   op 3 = test 4 : 0 1 2 3
        --   op 4 = test 3 : 0 0 3 3
        --   op 5 = test 2 : 4 5 6 7

        report "===== MEMORY TEST : browse the last 5 operations";

        press(btn_mem);  check_led(1); check_display((1, 1, 2, 7));
        press(btn_mem);  check_led(2); check_display((0, 3, 4, 6));
        press(btn_mem);  check_led(3); check_display((0, 1, 2, 3));
        press(btn_mem);  check_led(4); check_display((0, 0, 3, 3));
        press(btn_mem);  check_led(5); check_display((4, 5, 6, 7));
        press(btn_mem);  check_led(0); check_display((0, 0, 0, 0));  -- back to normal

        report "===== MEMORY TEST : normal buttons are ignored while viewing";

        press(btn_mem);  check_led(1);       -- enter memory mode
        press(btn_0);                        -- should be ignored
        press(btn_3);                        -- should be ignored
        check_display((1, 1, 2, 7));         -- still showing op 1
        for k in 1 to 5 loop                 -- 1 -> 2 -> 3 -> 4 -> 5 -> normal
            press(btn_mem);
        end loop;
        check_led(0);
        check_display((0, 0, 0, 0));         -- input was not changed

        report "===== MEMORY TEST : system still works after using memory";
        run_test(7, (7, 0, 5, 2), (0, 2, 5, 7));
        press(btn_mem);  check_led(1); check_display((0, 2, 5, 7));  -- newest = test 7
        press(btn_mem);  check_led(2); check_display((1, 1, 2, 7));  -- then test 6

        if errors = 0 then
            report "******** ALL TESTS PASSED ********";
        else
            report "******** " & integer'image(errors) & " CHECK(S) FAILED ********" severity error;
        end if;

        sim_done <= true;
        wait;
    end process;

end sim;
