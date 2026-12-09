library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity sortingengine is
    Port (
        clk      : in  STD_LOGIC;
        btn_0    : in  STD_LOGIC;
        btn_1    : in  STD_LOGIC;
        btn_2    : in  STD_LOGIC;
        btn_3    : in  STD_LOGIC;
        btn_mem  : in  STD_LOGIC := '1';                -- [MEMORY] history button (active-low)
        segments : out STD_LOGIC_VECTOR(6 downto 0);
        T        : out STD_LOGIC_VECTOR(3 downto 0);
		  buz : out STD_LOGIC;
        led      : out STD_LOGIC_VECTOR(3 downto 0)    -- [MEMORY] shows which old operation (active-low)

		-- temp for show  i must comment this when start compile and run on fbga
        --seg_0    : out STD_LOGIC_VECTOR(6 downto 0);
      --  seg_1    : out STD_LOGIC_VECTOR(6 downto 0);
        --seg_2    : out STD_LOGIC_VECTOR(6 downto 0);
        --seg_3    : out STD_LOGIC_VECTOR(6 downto 0)
    );
end sortingengine;

architecture Behavioral of sortingengine is


    constant NUM_COUNT      : integer := 4;
    constant DEBOUNCE_LIMIT : integer := 50000;--500000
    constant MUX_LIMIT      : integer := 5000; --50000
    constant HIST_DEPTH     : integer := 5;   -- [MEMORY] keep last 5 operations

    type mem_type  is array (0 to NUM_COUNT - 1) of unsigned(2 downto 0);
    type disp_type is array (0 to NUM_COUNT - 1) of integer range 0 to 7;

	-- signals btns
    signal btn0_pulse, btn1_pulse, btn2_pulse, btn3_pulse : std_logic;

    signal status      : integer range 0 to NUM_COUNT := 0;
    signal input_reg   : unsigned(2 downto 0)         := (others => '0');
    signal data_mem    : mem_type                     := (others => (others => '0'));
    signal sorted_mem  : mem_type                     := (others => (others => '0'));
    signal display_num : disp_type                    := (others => 0);
	signal buz_trig : std_logic;
    signal sort_en     : std_logic := '0';
    signal sort_done   : std_logic := '0';

    -- [MEMORY] signals
    signal btn0_raw, btn1_raw, btn2_raw, btn3_raw : std_logic;  -- pulses straight from debouncers
    signal btnm_pulse  : std_logic;                             -- memory button pulse
    signal viewing     : std_logic;                             -- '1' while showing an old operation
    signal view_idx    : integer range 0 to HIST_DEPTH := 0;    -- 0 = normal, 1 = last op, 2 = before it ...
    signal hist_count  : integer range 0 to HIST_DEPTH;         -- how many ops are stored
    signal hist_view   : mem_type;                              -- the old operation being shown
    signal sort_done_d : std_logic := '0';                      -- sort_done delayed 1 clock
    signal save_pulse  : std_logic;                             -- '1' for 1 clock when a sort finishes

begin
	-- button debouncerr
    U_DB0: entity work.button_debouncer generic map ( DEBOUNCE_MAX => DEBOUNCE_LIMIT ) port map ( clk => clk, btn_in => btn_0, btn_pulse => btn0_raw );
    U_DB1: entity work.button_debouncer generic map ( DEBOUNCE_MAX => DEBOUNCE_LIMIT ) port map ( clk => clk, btn_in => btn_1, btn_pulse => btn1_raw );
    U_DB2: entity work.button_debouncer generic map ( DEBOUNCE_MAX => DEBOUNCE_LIMIT ) port map ( clk => clk, btn_in => btn_2, btn_pulse => btn2_raw );
    U_DB3: entity work.button_debouncer generic map ( DEBOUNCE_MAX => DEBOUNCE_LIMIT ) port map ( clk => clk, btn_in => btn_3, btn_pulse => btn3_raw );
    U_DBM: entity work.button_debouncer generic map ( DEBOUNCE_MAX => DEBOUNCE_LIMIT ) port map ( clk => clk, btn_in => btn_mem, btn_pulse => btnm_pulse ); -- [MEMORY]

    -- [MEMORY] while viewing an old operation, the normal buttons are ignored
    viewing    <= '1' when view_idx /= 0 else '0';
    btn0_pulse <= btn0_raw and not viewing;
    btn1_pulse <= btn1_raw and not viewing;
    btn2_pulse <= btn2_raw and not viewing;
    btn3_pulse <= btn3_raw and not viewing;

    process(clk)
        variable next_input : unsigned(2 downto 0);
    begin
        if rising_edge(clk) then
            if status < NUM_COUNT then
                next_input := input_reg;
                if btn0_pulse = '1' then next_input(0) := not next_input(0); end if; -- for b1
                if btn1_pulse = '1' then next_input(1) := not next_input(1); end if;
                if btn2_pulse = '1' then next_input(2) := not next_input(2); end if;

                if btn3_pulse = '1' then
                    data_mem(status) <= next_input;
                    input_reg        <= (others => '0');
                    status           <= status + 1;
                else
                    input_reg <= next_input;
                end if;

            else
                if sort_done = '1' and btn3_pulse = '1' then
                    data_mem  <= (others => (others => '0'));
                    input_reg <= (others => '0');
                    status    <= 0;
                end if;
            end if;
        end if;
    end process;


    process(status, sort_done, input_reg, data_mem, sorted_mem, view_idx, hist_view)
    begin
	 -- default value to block Latches
        sort_en <= '0';

        if status = NUM_COUNT then
            sort_en <= '1';

            for i in 0 to NUM_COUNT - 1 loop
                if sort_done = '1' then
                    display_num(i) <= to_integer(sorted_mem(i));
                else
                    display_num(i) <= to_integer(data_mem(i));
                end if;
            end loop;

        else
            for i in 0 to NUM_COUNT - 1 loop
                if i = status then
                    display_num(i) <= to_integer(input_reg);
                else
                    display_num(i) <= to_integer(data_mem(i));
                end if;
            end loop;
        end if;

        -- [MEMORY] when viewing history, show the old operation instead
        if view_idx /= 0 then
            for i in 0 to NUM_COUNT - 1 loop
                display_num(i) <= to_integer(hist_view(i));
            end loop;
        end if;
    end process;

    --bubble_sorter
    U_BUBBLE: entity work.bubble_sorter
        port map (
            clk   => clk,
            en    => sort_en,
            in_0  => data_mem(0),
            in_1  => data_mem(1),
            in_2  => data_mem(2),
            in_3  => data_mem(3),
            out_0 => sorted_mem(0),
            out_1 => sorted_mem(1),
            out_2 => sorted_mem(2),
            out_3 => sorted_mem(3),
            done  => sort_done
        );

    ---------------------------------------------------------------
    -- [MEMORY] history of the last 5 operations
    ---------------------------------------------------------------

    -- 1) detect the moment a sort finishes (sort_done goes 0 -> 1)
    process(clk)
    begin
        if rising_edge(clk) then
            sort_done_d <= sort_done;
        end if;
    end process;
    save_pulse <= sort_done and not sort_done_d;

    -- 2) memory button: normal -> op 1 -> op 2 -> ... -> last stored op -> normal
    process(clk)
    begin
        if rising_edge(clk) then
            if btnm_pulse = '1' then
                if view_idx < hist_count then
                    view_idx <= view_idx + 1;
                else
                    view_idx <= 0;
                end if;
            end if;
        end if;
    end process;

    -- 3) the memory itself
    U_HIST: entity work.history_memory
        generic map ( DEPTH => HIST_DEPTH )
        port map (
            clk   => clk,
            save  => save_pulse,
            in_0  => sorted_mem(0),
            in_1  => sorted_mem(1),
            in_2  => sorted_mem(2),
            in_3  => sorted_mem(3),
            sel   => view_idx,
            out_0 => hist_view(0),
            out_1 => hist_view(1),
            out_2 => hist_view(2),
            out_3 => hist_view(3),
            count => hist_count
        );

    -- 4) LEDs show the number of the operation being viewed (binary, active-low)
    led <= not std_logic_vector(to_unsigned(view_idx, 4));

    -- 7 segement dispaly
    U_DISP: entity work.display_mux
        generic map ( MUX_MAX => MUX_LIMIT )
        port map (
            clk      => clk,
            d0       => display_num(0),
            d1       => display_num(1),
            d2       => display_num(2),
            d3       => display_num(3),
            segments => segments,
            T        => T
        );
		  -- buzzer 
    -- =============================================================
    -- [BUZZER ADDITION 1 BEGIN] Preserve the original buzzer wiring.
    -- This false generate keeps its lines unchanged but does not
    -- build the old 1 ms beep or its memory-button trigger.
    -- =============================================================
    G_ORIGINAL_BUZZER_DISABLED: if false generate
    -- ================= [BUZZER ADDITION 1 END] ====================
-- Buzzer triggers on Submit or Reset
BUZ_trig <= btn3_pulse or btnm_pulse;

U_BUZZER: entity work.buzzer
    generic map(
        DEBOUNCE_MAX => DEBOUNCE_LIMIT,
        HALF_PERIOD  => MUX_LIMIT
    )
    port map(
        clk     => clk,
        rst     => '0',
        trigger => BUZ_trig,
        buzzer  => buz
    );
    -- =============================================================
    -- [BUZZER ADDITION 2 BEGIN] End preserved wiring; add S4 beep.
    -- S4 = btn_3, PIN_91. Existing buz output = PIN_110.
    -- btn3_pulse is already debounced and ignored in history mode.
    -- At the board's 50 MHz clock:
    --   3,000,000 clocks = 60 ms, 12,500 clocks/half-cycle = 2 kHz.
    -- Holding S4 gives one beep; releasing and pressing gives another.
    -- =============================================================
    end generate G_ORIGINAL_BUZZER_DISABLED;

    BUZ_trig <= btn3_pulse;

    U_S4_SHORT_BEEP: entity work.buzzer
        generic map (
            DEBOUNCE_MAX => 3000000,
            HALF_PERIOD  => 12500
        )
        port map (
            clk     => clk,
            rst     => '0',
            trigger => BUZ_trig,
            buzzer  => buz
        );
    -- ================= [BUZZER ADDITION 2 END] ====================
	-- i must comment this
    --U_DBG0: entity work.seven_seg_decoder port map ( digit => display_num(0), segments => seg_0 );
   -- U_DBG1: entity work.seven_seg_decoder port map ( digit => display_num(1), segments => seg_1 );
    --U_DBG2: entity work.seven_seg_decoder port map ( digit => display_num(2), segments => seg_2 );
    --U_DBG3: entity work.seven_seg_decoder port map ( digit => display_num(3), segments => seg_3 );

end Behavioral;
