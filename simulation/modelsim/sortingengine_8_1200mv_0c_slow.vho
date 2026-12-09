-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- VENDOR "Altera"
-- PROGRAM "Quartus II 64-Bit"
-- VERSION "Version 13.1.0 Build 162 10/23/2013 SJ Web Edition"

-- DATE "12/02/2026 15:53:18"

-- 
-- Device: Altera EP4CE6E22C8 Package TQFP144
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY CYCLONEIVE;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE CYCLONEIVE.CYCLONEIVE_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	sortingengine IS
    PORT (
	clk : IN std_logic;
	btn_0 : IN std_logic;
	btn_1 : IN std_logic;
	btn_2 : IN std_logic;
	btn_3 : IN std_logic;
	btn_mem : IN std_logic;
	segments : OUT std_logic_vector(6 DOWNTO 0);
	T : OUT std_logic_vector(3 DOWNTO 0);
	led : OUT std_logic_vector(3 DOWNTO 0)
	);
END sortingengine;

-- Design Ports Information
-- segments[0]	=>  Location: PIN_128,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segments[1]	=>  Location: PIN_121,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segments[2]	=>  Location: PIN_125,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segments[3]	=>  Location: PIN_129,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segments[4]	=>  Location: PIN_132,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segments[5]	=>  Location: PIN_126,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- segments[6]	=>  Location: PIN_124,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- T[0]	=>  Location: PIN_133,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- T[1]	=>  Location: PIN_135,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- T[2]	=>  Location: PIN_136,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- T[3]	=>  Location: PIN_137,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led[0]	=>  Location: PIN_87,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led[1]	=>  Location: PIN_86,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led[2]	=>  Location: PIN_85,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- led[3]	=>  Location: PIN_84,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- clk	=>  Location: PIN_23,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- btn_3	=>  Location: PIN_91,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- btn_0	=>  Location: PIN_88,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- btn_mem	=>  Location: PIN_25,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- btn_2	=>  Location: PIN_90,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- btn_1	=>  Location: PIN_89,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF sortingengine IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_clk : std_logic;
SIGNAL ww_btn_0 : std_logic;
SIGNAL ww_btn_1 : std_logic;
SIGNAL ww_btn_2 : std_logic;
SIGNAL ww_btn_3 : std_logic;
SIGNAL ww_btn_mem : std_logic;
SIGNAL ww_segments : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_T : std_logic_vector(3 DOWNTO 0);
SIGNAL ww_led : std_logic_vector(3 DOWNTO 0);
SIGNAL \clk~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \segments[0]~output_o\ : std_logic;
SIGNAL \segments[1]~output_o\ : std_logic;
SIGNAL \segments[2]~output_o\ : std_logic;
SIGNAL \segments[3]~output_o\ : std_logic;
SIGNAL \segments[4]~output_o\ : std_logic;
SIGNAL \segments[5]~output_o\ : std_logic;
SIGNAL \segments[6]~output_o\ : std_logic;
SIGNAL \T[0]~output_o\ : std_logic;
SIGNAL \T[1]~output_o\ : std_logic;
SIGNAL \T[2]~output_o\ : std_logic;
SIGNAL \T[3]~output_o\ : std_logic;
SIGNAL \led[0]~output_o\ : std_logic;
SIGNAL \led[1]~output_o\ : std_logic;
SIGNAL \led[2]~output_o\ : std_logic;
SIGNAL \led[3]~output_o\ : std_logic;
SIGNAL \clk~input_o\ : std_logic;
SIGNAL \clk~inputclkctrl_outclk\ : std_logic;
SIGNAL \btn_1~input_o\ : std_logic;
SIGNAL \U_DB1|sync1~0_combout\ : std_logic;
SIGNAL \U_DB1|sync1~q\ : std_logic;
SIGNAL \U_DB1|sync2~feeder_combout\ : std_logic;
SIGNAL \U_DB1|sync2~q\ : std_logic;
SIGNAL \U_DB1|cnt[0]~16_combout\ : std_logic;
SIGNAL \U_DB1|cnt[0]~18_combout\ : std_logic;
SIGNAL \U_DB1|cnt[0]~17\ : std_logic;
SIGNAL \U_DB1|cnt[1]~19_combout\ : std_logic;
SIGNAL \U_DB1|cnt[1]~20\ : std_logic;
SIGNAL \U_DB1|cnt[2]~21_combout\ : std_logic;
SIGNAL \U_DB1|cnt[2]~22\ : std_logic;
SIGNAL \U_DB1|cnt[3]~23_combout\ : std_logic;
SIGNAL \U_DB1|cnt[3]~24\ : std_logic;
SIGNAL \U_DB1|cnt[4]~25_combout\ : std_logic;
SIGNAL \U_DB1|cnt[4]~26\ : std_logic;
SIGNAL \U_DB1|cnt[5]~27_combout\ : std_logic;
SIGNAL \U_DB1|cnt[5]~28\ : std_logic;
SIGNAL \U_DB1|cnt[6]~29_combout\ : std_logic;
SIGNAL \U_DB1|cnt[6]~30\ : std_logic;
SIGNAL \U_DB1|cnt[7]~31_combout\ : std_logic;
SIGNAL \U_DB1|cnt[7]~32\ : std_logic;
SIGNAL \U_DB1|cnt[8]~33_combout\ : std_logic;
SIGNAL \U_DB1|cnt[8]~34\ : std_logic;
SIGNAL \U_DB1|cnt[9]~35_combout\ : std_logic;
SIGNAL \U_DB1|cnt[9]~36\ : std_logic;
SIGNAL \U_DB1|cnt[10]~37_combout\ : std_logic;
SIGNAL \U_DB1|cnt[10]~38\ : std_logic;
SIGNAL \U_DB1|cnt[11]~39_combout\ : std_logic;
SIGNAL \U_DB1|cnt[11]~40\ : std_logic;
SIGNAL \U_DB1|cnt[12]~41_combout\ : std_logic;
SIGNAL \U_DB1|cnt[12]~42\ : std_logic;
SIGNAL \U_DB1|cnt[13]~43_combout\ : std_logic;
SIGNAL \U_DB1|cnt[13]~44\ : std_logic;
SIGNAL \U_DB1|cnt[14]~45_combout\ : std_logic;
SIGNAL \U_DB1|cnt[14]~46\ : std_logic;
SIGNAL \U_DB1|cnt[15]~47_combout\ : std_logic;
SIGNAL \U_DB1|Equal0~3_combout\ : std_logic;
SIGNAL \U_DB1|Equal0~2_combout\ : std_logic;
SIGNAL \U_DB1|Equal0~1_combout\ : std_logic;
SIGNAL \U_DB1|Equal0~0_combout\ : std_logic;
SIGNAL \U_DB1|Equal0~4_combout\ : std_logic;
SIGNAL \U_DB1|btn_stable~0_combout\ : std_logic;
SIGNAL \U_DB1|btn_stable~q\ : std_logic;
SIGNAL \U_DB1|btn_prev~q\ : std_logic;
SIGNAL \U_DB1|process_2~0_combout\ : std_logic;
SIGNAL \U_DB1|btn_pulse~feeder_combout\ : std_logic;
SIGNAL \U_DB1|btn_pulse~q\ : std_logic;
SIGNAL \btn_3~input_o\ : std_logic;
SIGNAL \U_DB3|sync1~0_combout\ : std_logic;
SIGNAL \U_DB3|sync1~q\ : std_logic;
SIGNAL \U_DB3|sync2~feeder_combout\ : std_logic;
SIGNAL \U_DB3|sync2~q\ : std_logic;
SIGNAL \U_DB3|cnt[0]~16_combout\ : std_logic;
SIGNAL \U_DB3|cnt[12]~18_combout\ : std_logic;
SIGNAL \U_DB3|cnt[0]~17\ : std_logic;
SIGNAL \U_DB3|cnt[1]~19_combout\ : std_logic;
SIGNAL \U_DB3|cnt[1]~20\ : std_logic;
SIGNAL \U_DB3|cnt[2]~21_combout\ : std_logic;
SIGNAL \U_DB3|cnt[2]~22\ : std_logic;
SIGNAL \U_DB3|cnt[3]~23_combout\ : std_logic;
SIGNAL \U_DB3|Equal0~0_combout\ : std_logic;
SIGNAL \U_DB3|cnt[3]~24\ : std_logic;
SIGNAL \U_DB3|cnt[4]~25_combout\ : std_logic;
SIGNAL \U_DB3|cnt[4]~26\ : std_logic;
SIGNAL \U_DB3|cnt[5]~27_combout\ : std_logic;
SIGNAL \U_DB3|cnt[5]~28\ : std_logic;
SIGNAL \U_DB3|cnt[6]~29_combout\ : std_logic;
SIGNAL \U_DB3|cnt[6]~30\ : std_logic;
SIGNAL \U_DB3|cnt[7]~31_combout\ : std_logic;
SIGNAL \U_DB3|cnt[7]~32\ : std_logic;
SIGNAL \U_DB3|cnt[8]~33_combout\ : std_logic;
SIGNAL \U_DB3|cnt[8]~34\ : std_logic;
SIGNAL \U_DB3|cnt[9]~35_combout\ : std_logic;
SIGNAL \U_DB3|cnt[9]~36\ : std_logic;
SIGNAL \U_DB3|cnt[10]~37_combout\ : std_logic;
SIGNAL \U_DB3|cnt[10]~38\ : std_logic;
SIGNAL \U_DB3|cnt[11]~39_combout\ : std_logic;
SIGNAL \U_DB3|cnt[11]~40\ : std_logic;
SIGNAL \U_DB3|cnt[12]~41_combout\ : std_logic;
SIGNAL \U_DB3|cnt[12]~42\ : std_logic;
SIGNAL \U_DB3|cnt[13]~43_combout\ : std_logic;
SIGNAL \U_DB3|cnt[13]~44\ : std_logic;
SIGNAL \U_DB3|cnt[14]~45_combout\ : std_logic;
SIGNAL \U_DB3|cnt[14]~46\ : std_logic;
SIGNAL \U_DB3|cnt[15]~47_combout\ : std_logic;
SIGNAL \U_DB3|Equal0~3_combout\ : std_logic;
SIGNAL \U_DB3|Equal0~2_combout\ : std_logic;
SIGNAL \U_DB3|Equal0~1_combout\ : std_logic;
SIGNAL \U_DB3|Equal0~4_combout\ : std_logic;
SIGNAL \U_DB3|btn_stable~0_combout\ : std_logic;
SIGNAL \U_DB3|btn_stable~q\ : std_logic;
SIGNAL \U_DB3|btn_prev~q\ : std_logic;
SIGNAL \U_DB3|process_2~0_combout\ : std_logic;
SIGNAL \U_DB3|btn_pulse~q\ : std_logic;
SIGNAL \U_HIST|cnt[2]~0_combout\ : std_logic;
SIGNAL \LessThan1~1_combout\ : std_logic;
SIGNAL \view_idx~0_combout\ : std_logic;
SIGNAL \btn_mem~input_o\ : std_logic;
SIGNAL \U_DBM|sync1~0_combout\ : std_logic;
SIGNAL \U_DBM|sync1~q\ : std_logic;
SIGNAL \U_DBM|sync2~feeder_combout\ : std_logic;
SIGNAL \U_DBM|sync2~q\ : std_logic;
SIGNAL \U_DBM|cnt[0]~16_combout\ : std_logic;
SIGNAL \U_DBM|cnt[4]~18_combout\ : std_logic;
SIGNAL \U_DBM|cnt[0]~17\ : std_logic;
SIGNAL \U_DBM|cnt[1]~19_combout\ : std_logic;
SIGNAL \U_DBM|cnt[1]~20\ : std_logic;
SIGNAL \U_DBM|cnt[2]~21_combout\ : std_logic;
SIGNAL \U_DBM|cnt[2]~22\ : std_logic;
SIGNAL \U_DBM|cnt[3]~23_combout\ : std_logic;
SIGNAL \U_DBM|cnt[3]~24\ : std_logic;
SIGNAL \U_DBM|cnt[4]~25_combout\ : std_logic;
SIGNAL \U_DBM|cnt[4]~26\ : std_logic;
SIGNAL \U_DBM|cnt[5]~27_combout\ : std_logic;
SIGNAL \U_DBM|cnt[5]~28\ : std_logic;
SIGNAL \U_DBM|cnt[6]~29_combout\ : std_logic;
SIGNAL \U_DBM|cnt[6]~30\ : std_logic;
SIGNAL \U_DBM|cnt[7]~31_combout\ : std_logic;
SIGNAL \U_DBM|cnt[7]~32\ : std_logic;
SIGNAL \U_DBM|cnt[8]~33_combout\ : std_logic;
SIGNAL \U_DBM|cnt[8]~34\ : std_logic;
SIGNAL \U_DBM|cnt[9]~35_combout\ : std_logic;
SIGNAL \U_DBM|cnt[9]~36\ : std_logic;
SIGNAL \U_DBM|cnt[10]~37_combout\ : std_logic;
SIGNAL \U_DBM|cnt[10]~38\ : std_logic;
SIGNAL \U_DBM|cnt[11]~39_combout\ : std_logic;
SIGNAL \U_DBM|Equal0~2_combout\ : std_logic;
SIGNAL \U_DBM|cnt[11]~40\ : std_logic;
SIGNAL \U_DBM|cnt[12]~41_combout\ : std_logic;
SIGNAL \U_DBM|cnt[12]~42\ : std_logic;
SIGNAL \U_DBM|cnt[13]~43_combout\ : std_logic;
SIGNAL \U_DBM|cnt[13]~44\ : std_logic;
SIGNAL \U_DBM|cnt[14]~45_combout\ : std_logic;
SIGNAL \U_DBM|cnt[14]~46\ : std_logic;
SIGNAL \U_DBM|cnt[15]~47_combout\ : std_logic;
SIGNAL \U_DBM|Equal0~3_combout\ : std_logic;
SIGNAL \U_DBM|Equal0~1_combout\ : std_logic;
SIGNAL \U_DBM|Equal0~0_combout\ : std_logic;
SIGNAL \U_DBM|Equal0~4_combout\ : std_logic;
SIGNAL \U_DBM|btn_stable~0_combout\ : std_logic;
SIGNAL \U_DBM|btn_stable~q\ : std_logic;
SIGNAL \U_DBM|btn_prev~feeder_combout\ : std_logic;
SIGNAL \U_DBM|btn_prev~q\ : std_logic;
SIGNAL \U_DBM|process_2~0_combout\ : std_logic;
SIGNAL \U_DBM|btn_pulse~q\ : std_logic;
SIGNAL \btn3_pulse~combout\ : std_logic;
SIGNAL \status[0]~0_combout\ : std_logic;
SIGNAL \Equal2~0_combout\ : std_logic;
SIGNAL \Add0~0_combout\ : std_logic;
SIGNAL \status[2]~1_combout\ : std_logic;
SIGNAL \input_reg[1]~2_combout\ : std_logic;
SIGNAL \status[2]~2_combout\ : std_logic;
SIGNAL \Equal2~2_combout\ : std_logic;
SIGNAL \U_BUBBLE|started~q\ : std_logic;
SIGNAL \U_BUBBLE|idx[1]~4_combout\ : std_logic;
SIGNAL \U_BUBBLE|running~3_combout\ : std_logic;
SIGNAL \U_BUBBLE|running~q\ : std_logic;
SIGNAL \U_BUBBLE|running~2_combout\ : std_logic;
SIGNAL \U_BUBBLE|idx[1]~5_combout\ : std_logic;
SIGNAL \U_BUBBLE|idx~6_combout\ : std_logic;
SIGNAL \U_BUBBLE|idx[1]~8_combout\ : std_logic;
SIGNAL \U_BUBBLE|idx~7_combout\ : std_logic;
SIGNAL \U_BUBBLE|LessThan1~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|pass~2_combout\ : std_logic;
SIGNAL \U_BUBBLE|pass~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|pass~1_combout\ : std_logic;
SIGNAL \U_BUBBLE|done~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|done~feeder_combout\ : std_logic;
SIGNAL \U_BUBBLE|done~q\ : std_logic;
SIGNAL \sort_done_d~q\ : std_logic;
SIGNAL \save_pulse~combout\ : std_logic;
SIGNAL \U_HIST|cnt[1]~1_combout\ : std_logic;
SIGNAL \U_HIST|cnt[0]~2_combout\ : std_logic;
SIGNAL \LessThan1~0_combout\ : std_logic;
SIGNAL \view_idx~2_combout\ : std_logic;
SIGNAL \view_idx~1_combout\ : std_logic;
SIGNAL \Equal0~0_combout\ : std_logic;
SIGNAL \input_reg~0_combout\ : std_logic;
SIGNAL \input_reg~4_combout\ : std_logic;
SIGNAL \U_DISP|Add1~0_combout\ : std_logic;
SIGNAL \U_DISP|Add1~1\ : std_logic;
SIGNAL \U_DISP|Add1~2_combout\ : std_logic;
SIGNAL \U_DISP|Add1~3\ : std_logic;
SIGNAL \U_DISP|Add1~4_combout\ : std_logic;
SIGNAL \U_DISP|Add1~5\ : std_logic;
SIGNAL \U_DISP|Add1~6_combout\ : std_logic;
SIGNAL \U_DISP|cnt~0_combout\ : std_logic;
SIGNAL \U_DISP|Add1~7\ : std_logic;
SIGNAL \U_DISP|Add1~8_combout\ : std_logic;
SIGNAL \U_DISP|Add1~9\ : std_logic;
SIGNAL \U_DISP|Add1~10_combout\ : std_logic;
SIGNAL \U_DISP|Add1~11\ : std_logic;
SIGNAL \U_DISP|Add1~12_combout\ : std_logic;
SIGNAL \U_DISP|Add1~13\ : std_logic;
SIGNAL \U_DISP|Add1~14_combout\ : std_logic;
SIGNAL \U_DISP|cnt~1_combout\ : std_logic;
SIGNAL \U_DISP|Add1~15\ : std_logic;
SIGNAL \U_DISP|Add1~16_combout\ : std_logic;
SIGNAL \U_DISP|cnt~3_combout\ : std_logic;
SIGNAL \U_DISP|Add1~17\ : std_logic;
SIGNAL \U_DISP|Add1~18_combout\ : std_logic;
SIGNAL \U_DISP|cnt~4_combout\ : std_logic;
SIGNAL \U_DISP|Add1~19\ : std_logic;
SIGNAL \U_DISP|Add1~20_combout\ : std_logic;
SIGNAL \U_DISP|Add1~21\ : std_logic;
SIGNAL \U_DISP|Add1~22_combout\ : std_logic;
SIGNAL \U_DISP|Add1~23\ : std_logic;
SIGNAL \U_DISP|Add1~24_combout\ : std_logic;
SIGNAL \U_DISP|cnt~2_combout\ : std_logic;
SIGNAL \U_DISP|Equal0~0_combout\ : std_logic;
SIGNAL \U_DISP|Equal0~1_combout\ : std_logic;
SIGNAL \U_DISP|Equal0~2_combout\ : std_logic;
SIGNAL \U_DISP|Equal0~3_combout\ : std_logic;
SIGNAL \U_DISP|sel[0]~1_combout\ : std_logic;
SIGNAL \Equal2~1_combout\ : std_logic;
SIGNAL \U_DISP|sel[1]~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~5_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~6_combout\ : std_logic;
SIGNAL \data_mem~7_combout\ : std_logic;
SIGNAL \data_mem[2][0]~1_combout\ : std_logic;
SIGNAL \data_mem[3][0]~5_combout\ : std_logic;
SIGNAL \data_mem[3][1]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr~18_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[3][0]~9_combout\ : std_logic;
SIGNAL \btn_2~input_o\ : std_logic;
SIGNAL \U_DB2|sync1~0_combout\ : std_logic;
SIGNAL \U_DB2|sync1~q\ : std_logic;
SIGNAL \U_DB2|sync2~feeder_combout\ : std_logic;
SIGNAL \U_DB2|sync2~q\ : std_logic;
SIGNAL \U_DB2|cnt[0]~16_combout\ : std_logic;
SIGNAL \U_DB2|cnt[11]~18_combout\ : std_logic;
SIGNAL \U_DB2|cnt[0]~17\ : std_logic;
SIGNAL \U_DB2|cnt[1]~19_combout\ : std_logic;
SIGNAL \U_DB2|cnt[1]~20\ : std_logic;
SIGNAL \U_DB2|cnt[2]~21_combout\ : std_logic;
SIGNAL \U_DB2|cnt[2]~22\ : std_logic;
SIGNAL \U_DB2|cnt[3]~23_combout\ : std_logic;
SIGNAL \U_DB2|Equal0~0_combout\ : std_logic;
SIGNAL \U_DB2|cnt[3]~24\ : std_logic;
SIGNAL \U_DB2|cnt[4]~25_combout\ : std_logic;
SIGNAL \U_DB2|cnt[4]~26\ : std_logic;
SIGNAL \U_DB2|cnt[5]~27_combout\ : std_logic;
SIGNAL \U_DB2|cnt[5]~28\ : std_logic;
SIGNAL \U_DB2|cnt[6]~29_combout\ : std_logic;
SIGNAL \U_DB2|cnt[6]~30\ : std_logic;
SIGNAL \U_DB2|cnt[7]~31_combout\ : std_logic;
SIGNAL \U_DB2|Equal0~1_combout\ : std_logic;
SIGNAL \U_DB2|cnt[7]~32\ : std_logic;
SIGNAL \U_DB2|cnt[8]~33_combout\ : std_logic;
SIGNAL \U_DB2|cnt[8]~34\ : std_logic;
SIGNAL \U_DB2|cnt[9]~35_combout\ : std_logic;
SIGNAL \U_DB2|cnt[9]~36\ : std_logic;
SIGNAL \U_DB2|cnt[10]~37_combout\ : std_logic;
SIGNAL \U_DB2|cnt[10]~38\ : std_logic;
SIGNAL \U_DB2|cnt[11]~39_combout\ : std_logic;
SIGNAL \U_DB2|Equal0~2_combout\ : std_logic;
SIGNAL \U_DB2|cnt[11]~40\ : std_logic;
SIGNAL \U_DB2|cnt[12]~41_combout\ : std_logic;
SIGNAL \U_DB2|cnt[12]~42\ : std_logic;
SIGNAL \U_DB2|cnt[13]~43_combout\ : std_logic;
SIGNAL \U_DB2|cnt[13]~44\ : std_logic;
SIGNAL \U_DB2|cnt[14]~45_combout\ : std_logic;
SIGNAL \U_DB2|cnt[14]~46\ : std_logic;
SIGNAL \U_DB2|cnt[15]~47_combout\ : std_logic;
SIGNAL \U_DB2|Equal0~3_combout\ : std_logic;
SIGNAL \U_DB2|Equal0~4_combout\ : std_logic;
SIGNAL \U_DB2|btn_stable~0_combout\ : std_logic;
SIGNAL \U_DB2|btn_stable~q\ : std_logic;
SIGNAL \U_DB2|btn_prev~feeder_combout\ : std_logic;
SIGNAL \U_DB2|btn_prev~q\ : std_logic;
SIGNAL \U_DB2|process_2~0_combout\ : std_logic;
SIGNAL \U_DB2|btn_pulse~q\ : std_logic;
SIGNAL \input_reg~3_combout\ : std_logic;
SIGNAL \data_mem~6_combout\ : std_logic;
SIGNAL \data_mem[3][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr~14_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[3][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|Add0~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr~11_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[1][2]~feeder_combout\ : std_logic;
SIGNAL \data_mem[1][2]~feeder_combout\ : std_logic;
SIGNAL \data_mem[1][0]~3_combout\ : std_logic;
SIGNAL \data_mem[1][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[1][0]~5_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[1][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr~13_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][2]~feeder_combout\ : std_logic;
SIGNAL \data_mem[0][2]~feeder_combout\ : std_logic;
SIGNAL \data_mem[0][1]~4_combout\ : std_logic;
SIGNAL \data_mem[0][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][0]~7_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|Mux4~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|Mux4~1_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr~12_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[2][2]~feeder_combout\ : std_logic;
SIGNAL \data_mem[2][0]~2_combout\ : std_logic;
SIGNAL \data_mem[2][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[2][0]~3_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[2][2]~q\ : std_logic;
SIGNAL \U_BUBBLE|Mux5~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|Mux5~1_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr~15_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[2][1]~feeder_combout\ : std_logic;
SIGNAL \data_mem[2][1]~feeder_combout\ : std_logic;
SIGNAL \data_mem[2][1]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[2][1]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr~16_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[1][1]~feeder_combout\ : std_logic;
SIGNAL \data_mem[1][1]~feeder_combout\ : std_logic;
SIGNAL \data_mem[1][1]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[1][1]~q\ : std_logic;
SIGNAL \U_BUBBLE|Mux2~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|Mux2~1_combout\ : std_logic;
SIGNAL \btn_0~input_o\ : std_logic;
SIGNAL \U_DB0|sync1~0_combout\ : std_logic;
SIGNAL \U_DB0|sync1~q\ : std_logic;
SIGNAL \U_DB0|sync2~feeder_combout\ : std_logic;
SIGNAL \U_DB0|sync2~q\ : std_logic;
SIGNAL \U_DB0|cnt[0]~16_combout\ : std_logic;
SIGNAL \U_DB0|cnt[14]~18_combout\ : std_logic;
SIGNAL \U_DB0|cnt[0]~17\ : std_logic;
SIGNAL \U_DB0|cnt[1]~19_combout\ : std_logic;
SIGNAL \U_DB0|cnt[1]~20\ : std_logic;
SIGNAL \U_DB0|cnt[2]~21_combout\ : std_logic;
SIGNAL \U_DB0|cnt[2]~22\ : std_logic;
SIGNAL \U_DB0|cnt[3]~23_combout\ : std_logic;
SIGNAL \U_DB0|Equal0~0_combout\ : std_logic;
SIGNAL \U_DB0|cnt[3]~24\ : std_logic;
SIGNAL \U_DB0|cnt[4]~25_combout\ : std_logic;
SIGNAL \U_DB0|cnt[4]~26\ : std_logic;
SIGNAL \U_DB0|cnt[5]~27_combout\ : std_logic;
SIGNAL \U_DB0|cnt[5]~28\ : std_logic;
SIGNAL \U_DB0|cnt[6]~29_combout\ : std_logic;
SIGNAL \U_DB0|cnt[6]~30\ : std_logic;
SIGNAL \U_DB0|cnt[7]~31_combout\ : std_logic;
SIGNAL \U_DB0|cnt[7]~32\ : std_logic;
SIGNAL \U_DB0|cnt[8]~33_combout\ : std_logic;
SIGNAL \U_DB0|cnt[8]~34\ : std_logic;
SIGNAL \U_DB0|cnt[9]~35_combout\ : std_logic;
SIGNAL \U_DB0|cnt[9]~36\ : std_logic;
SIGNAL \U_DB0|cnt[10]~37_combout\ : std_logic;
SIGNAL \U_DB0|cnt[10]~38\ : std_logic;
SIGNAL \U_DB0|cnt[11]~39_combout\ : std_logic;
SIGNAL \U_DB0|cnt[11]~40\ : std_logic;
SIGNAL \U_DB0|cnt[12]~41_combout\ : std_logic;
SIGNAL \U_DB0|cnt[12]~42\ : std_logic;
SIGNAL \U_DB0|cnt[13]~43_combout\ : std_logic;
SIGNAL \U_DB0|cnt[13]~44\ : std_logic;
SIGNAL \U_DB0|cnt[14]~45_combout\ : std_logic;
SIGNAL \U_DB0|cnt[14]~46\ : std_logic;
SIGNAL \U_DB0|cnt[15]~47_combout\ : std_logic;
SIGNAL \U_DB0|Equal0~3_combout\ : std_logic;
SIGNAL \U_DB0|Equal0~2_combout\ : std_logic;
SIGNAL \U_DB0|Equal0~1_combout\ : std_logic;
SIGNAL \U_DB0|Equal0~4_combout\ : std_logic;
SIGNAL \U_DB0|btn_stable~0_combout\ : std_logic;
SIGNAL \U_DB0|btn_stable~q\ : std_logic;
SIGNAL \U_DB0|btn_prev~feeder_combout\ : std_logic;
SIGNAL \U_DB0|btn_prev~q\ : std_logic;
SIGNAL \U_DB0|process_2~0_combout\ : std_logic;
SIGNAL \U_DB0|btn_pulse~q\ : std_logic;
SIGNAL \input_reg~1_combout\ : std_logic;
SIGNAL \data_mem~0_combout\ : std_logic;
SIGNAL \data_mem[3][0]~feeder_combout\ : std_logic;
SIGNAL \data_mem[3][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr~8_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[3][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr~6_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][0]~feeder_combout\ : std_logic;
SIGNAL \data_mem[0][0]~feeder_combout\ : std_logic;
SIGNAL \data_mem[0][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr~4_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[1][0]~feeder_combout\ : std_logic;
SIGNAL \data_mem[1][0]~feeder_combout\ : std_logic;
SIGNAL \data_mem[1][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[1][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|Mux3~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|Mux3~1_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[2][0]~feeder_combout\ : std_logic;
SIGNAL \data_mem[2][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[2][0]~q\ : std_logic;
SIGNAL \U_BUBBLE|Mux1~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|Mux1~1_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][0]~1_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][0]~2_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[3][0]~10_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[3][1]~q\ : std_logic;
SIGNAL \U_BUBBLE|Mux0~0_combout\ : std_logic;
SIGNAL \U_BUBBLE|Mux0~1_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr~17_combout\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][1]~feeder_combout\ : std_logic;
SIGNAL \data_mem[0][1]~feeder_combout\ : std_logic;
SIGNAL \data_mem[0][1]~q\ : std_logic;
SIGNAL \U_BUBBLE|arr[0][1]~q\ : std_logic;
SIGNAL \U_DISP|Mux2~1_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~3_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~4_combout\ : std_logic;
SIGNAL \U_HIST|idx[1]~0_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][0][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][0][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][0][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][0][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][0][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][0][1]~q\ : std_logic;
SIGNAL \U_HIST|idx[0]~1_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~15_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~16_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~17_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][0][1]~q\ : std_logic;
SIGNAL \U_DISP|Mux2~18_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~2_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][1][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][1][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][1][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][1][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][1][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][1][1]~q\ : std_logic;
SIGNAL \U_DISP|Mux2~11_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~12_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~13_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][1][1]~q\ : std_logic;
SIGNAL \U_DISP|Mux2~14_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~19_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][3][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][3][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][3][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][3][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][3][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][3][1]~q\ : std_logic;
SIGNAL \U_DISP|Mux2~20_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~21_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~22_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][3][1]~q\ : std_logic;
SIGNAL \U_DISP|Mux2~23_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][2][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][2][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][2][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][2][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][2][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][2][1]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[3][2][1]~q\ : std_logic;
SIGNAL \U_HIST|hist[4][2][1]~q\ : std_logic;
SIGNAL \U_DISP|Mux2~7_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~8_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~9_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~10_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~24_combout\ : std_logic;
SIGNAL \U_DISP|Mux2~25_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][1][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][1][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][1][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][1][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][1][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][1][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][1][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[3][1][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[4][1][0]~q\ : std_logic;
SIGNAL \U_DISP|Mux3~4_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~5_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~6_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~7_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][0][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][0][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][0][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][0][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][0][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][0][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[4][0][0]~q\ : std_logic;
SIGNAL \U_DISP|Mux3~8_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~9_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~10_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~11_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~12_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][3][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][3][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][3][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][3][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][3][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][3][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[3][3][0]~q\ : std_logic;
SIGNAL \U_DISP|Mux3~13_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~14_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~15_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][3][0]~q\ : std_logic;
SIGNAL \U_DISP|Mux3~16_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][2][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][2][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][2][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][2][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][2][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][2][0]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][2][0]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[3][2][0]~q\ : std_logic;
SIGNAL \U_DISP|Mux3~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~1_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~2_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][2][0]~q\ : std_logic;
SIGNAL \U_DISP|Mux3~3_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~17_combout\ : std_logic;
SIGNAL \U_DISP|Mux3~18_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][1][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][1][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][1][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][1][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][1][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][1][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][1][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[3][1][2]~q\ : std_logic;
SIGNAL \U_DISP|Mux1~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~1_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~2_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][1][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][1][2]~q\ : std_logic;
SIGNAL \U_DISP|Mux1~3_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][2][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][2][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][2][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][2][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][2][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][2][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][2][2]~q\ : std_logic;
SIGNAL \U_DISP|Mux1~4_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~5_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~6_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][2][2]~q\ : std_logic;
SIGNAL \U_DISP|Mux1~7_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][0][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][0][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][0][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][0][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][0][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][0][2]~q\ : std_logic;
SIGNAL \U_DISP|Mux1~8_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~9_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~10_combout\ : std_logic;
SIGNAL \U_HIST|hist[4][0][2]~q\ : std_logic;
SIGNAL \U_DISP|Mux1~11_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~12_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][3][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[0][3][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[1][3][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[1][3][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[2][3][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[2][3][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[3][3][2]~feeder_combout\ : std_logic;
SIGNAL \U_HIST|hist[3][3][2]~q\ : std_logic;
SIGNAL \U_HIST|hist[4][3][2]~q\ : std_logic;
SIGNAL \U_DISP|Mux1~13_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~14_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~15_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~16_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~17_combout\ : std_logic;
SIGNAL \U_DISP|Mux1~18_combout\ : std_logic;
SIGNAL \U_DISP|U_DEC|Mux6~0_combout\ : std_logic;
SIGNAL \U_DISP|U_DEC|Mux5~0_combout\ : std_logic;
SIGNAL \U_DISP|U_DEC|Mux4~0_combout\ : std_logic;
SIGNAL \U_DISP|U_DEC|Mux3~0_combout\ : std_logic;
SIGNAL \U_DISP|U_DEC|Mux2~0_combout\ : std_logic;
SIGNAL \U_DISP|U_DEC|Mux1~0_combout\ : std_logic;
SIGNAL \U_DISP|U_DEC|Mux0~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux7~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux6~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux5~0_combout\ : std_logic;
SIGNAL \U_DISP|Mux4~0_combout\ : std_logic;
SIGNAL view_idx : std_logic_vector(2 DOWNTO 0);
SIGNAL \U_DBM|cnt\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_DB0|cnt\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_BUBBLE|idx\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_BUBBLE|pass\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_DB1|cnt\ : std_logic_vector(15 DOWNTO 0);
SIGNAL input_reg : std_logic_vector(2 DOWNTO 0);
SIGNAL status : std_logic_vector(2 DOWNTO 0);
SIGNAL \U_DB3|cnt\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_DB2|cnt\ : std_logic_vector(15 DOWNTO 0);
SIGNAL \U_HIST|cnt\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \U_DISP|sel\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \U_DISP|cnt\ : std_logic_vector(12 DOWNTO 0);
SIGNAL \U_BUBBLE|ALT_INV_started~q\ : std_logic;
SIGNAL \ALT_INV_input_reg[1]~2_combout\ : std_logic;
SIGNAL ALT_INV_view_idx : std_logic_vector(2 DOWNTO 0);

BEGIN

ww_clk <= clk;
ww_btn_0 <= btn_0;
ww_btn_1 <= btn_1;
ww_btn_2 <= btn_2;
ww_btn_3 <= btn_3;
ww_btn_mem <= btn_mem;
segments <= ww_segments;
T <= ww_T;
led <= ww_led;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\clk~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \clk~input_o\);
\U_BUBBLE|ALT_INV_started~q\ <= NOT \U_BUBBLE|started~q\;
\ALT_INV_input_reg[1]~2_combout\ <= NOT \input_reg[1]~2_combout\;
ALT_INV_view_idx(0) <= NOT view_idx(0);
ALT_INV_view_idx(1) <= NOT view_idx(1);
ALT_INV_view_idx(2) <= NOT view_idx(2);

-- Location: IOOBUF_X16_Y24_N16
\segments[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|U_DEC|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \segments[0]~output_o\);

-- Location: IOOBUF_X23_Y24_N16
\segments[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|U_DEC|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \segments[1]~output_o\);

-- Location: IOOBUF_X18_Y24_N23
\segments[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|U_DEC|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \segments[2]~output_o\);

-- Location: IOOBUF_X16_Y24_N23
\segments[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|U_DEC|Mux3~0_combout\,
	devoe => ww_devoe,
	o => \segments[3]~output_o\);

-- Location: IOOBUF_X13_Y24_N16
\segments[4]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|U_DEC|Mux2~0_combout\,
	devoe => ww_devoe,
	o => \segments[4]~output_o\);

-- Location: IOOBUF_X16_Y24_N2
\segments[5]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|U_DEC|Mux1~0_combout\,
	devoe => ww_devoe,
	o => \segments[5]~output_o\);

-- Location: IOOBUF_X18_Y24_N16
\segments[6]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|U_DEC|Mux0~0_combout\,
	devoe => ww_devoe,
	o => \segments[6]~output_o\);

-- Location: IOOBUF_X13_Y24_N23
\T[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|Mux7~0_combout\,
	devoe => ww_devoe,
	o => \T[0]~output_o\);

-- Location: IOOBUF_X11_Y24_N16
\T[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|Mux6~0_combout\,
	devoe => ww_devoe,
	o => \T[1]~output_o\);

-- Location: IOOBUF_X9_Y24_N9
\T[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|Mux5~0_combout\,
	devoe => ww_devoe,
	o => \T[2]~output_o\);

-- Location: IOOBUF_X7_Y24_N2
\T[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \U_DISP|Mux4~0_combout\,
	devoe => ww_devoe,
	o => \T[3]~output_o\);

-- Location: IOOBUF_X34_Y10_N9
\led[0]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_view_idx(0),
	devoe => ww_devoe,
	o => \led[0]~output_o\);

-- Location: IOOBUF_X34_Y9_N2
\led[1]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_view_idx(1),
	devoe => ww_devoe,
	o => \led[1]~output_o\);

-- Location: IOOBUF_X34_Y9_N9
\led[2]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_view_idx(2),
	devoe => ww_devoe,
	o => \led[2]~output_o\);

-- Location: IOOBUF_X34_Y9_N16
\led[3]~output\ : cycloneive_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \led[3]~output_o\);

-- Location: IOIBUF_X0_Y11_N8
\clk~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_clk,
	o => \clk~input_o\);

-- Location: CLKCTRL_G2
\clk~inputclkctrl\ : cycloneive_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \clk~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \clk~inputclkctrl_outclk\);

-- Location: IOIBUF_X34_Y12_N15
\btn_1~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_btn_1,
	o => \btn_1~input_o\);

-- Location: LCCOMB_X26_Y12_N10
\U_DB1|sync1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|sync1~0_combout\ = !\btn_1~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \btn_1~input_o\,
	combout => \U_DB1|sync1~0_combout\);

-- Location: FF_X26_Y12_N11
\U_DB1|sync1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|sync1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|sync1~q\);

-- Location: LCCOMB_X26_Y12_N26
\U_DB1|sync2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|sync2~feeder_combout\ = \U_DB1|sync1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_DB1|sync1~q\,
	combout => \U_DB1|sync2~feeder_combout\);

-- Location: FF_X26_Y12_N27
\U_DB1|sync2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|sync2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|sync2~q\);

-- Location: LCCOMB_X25_Y12_N0
\U_DB1|cnt[0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[0]~16_combout\ = \U_DB1|cnt\(0) $ (VCC)
-- \U_DB1|cnt[0]~17\ = CARRY(\U_DB1|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(0),
	datad => VCC,
	combout => \U_DB1|cnt[0]~16_combout\,
	cout => \U_DB1|cnt[0]~17\);

-- Location: LCCOMB_X26_Y12_N12
\U_DB1|cnt[0]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[0]~18_combout\ = (\U_DB1|btn_stable~q\ $ (!\U_DB1|sync2~q\)) # (!\U_DB1|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|btn_stable~q\,
	datac => \U_DB1|sync2~q\,
	datad => \U_DB1|Equal0~4_combout\,
	combout => \U_DB1|cnt[0]~18_combout\);

-- Location: FF_X25_Y12_N1
\U_DB1|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[0]~16_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(0));

-- Location: LCCOMB_X25_Y12_N2
\U_DB1|cnt[1]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[1]~19_combout\ = (\U_DB1|cnt\(1) & (!\U_DB1|cnt[0]~17\)) # (!\U_DB1|cnt\(1) & ((\U_DB1|cnt[0]~17\) # (GND)))
-- \U_DB1|cnt[1]~20\ = CARRY((!\U_DB1|cnt[0]~17\) # (!\U_DB1|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(1),
	datad => VCC,
	cin => \U_DB1|cnt[0]~17\,
	combout => \U_DB1|cnt[1]~19_combout\,
	cout => \U_DB1|cnt[1]~20\);

-- Location: FF_X25_Y12_N3
\U_DB1|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[1]~19_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(1));

-- Location: LCCOMB_X25_Y12_N4
\U_DB1|cnt[2]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[2]~21_combout\ = (\U_DB1|cnt\(2) & (\U_DB1|cnt[1]~20\ $ (GND))) # (!\U_DB1|cnt\(2) & (!\U_DB1|cnt[1]~20\ & VCC))
-- \U_DB1|cnt[2]~22\ = CARRY((\U_DB1|cnt\(2) & !\U_DB1|cnt[1]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(2),
	datad => VCC,
	cin => \U_DB1|cnt[1]~20\,
	combout => \U_DB1|cnt[2]~21_combout\,
	cout => \U_DB1|cnt[2]~22\);

-- Location: FF_X25_Y12_N5
\U_DB1|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[2]~21_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(2));

-- Location: LCCOMB_X25_Y12_N6
\U_DB1|cnt[3]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[3]~23_combout\ = (\U_DB1|cnt\(3) & (!\U_DB1|cnt[2]~22\)) # (!\U_DB1|cnt\(3) & ((\U_DB1|cnt[2]~22\) # (GND)))
-- \U_DB1|cnt[3]~24\ = CARRY((!\U_DB1|cnt[2]~22\) # (!\U_DB1|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(3),
	datad => VCC,
	cin => \U_DB1|cnt[2]~22\,
	combout => \U_DB1|cnt[3]~23_combout\,
	cout => \U_DB1|cnt[3]~24\);

-- Location: FF_X25_Y12_N7
\U_DB1|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[3]~23_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(3));

-- Location: LCCOMB_X25_Y12_N8
\U_DB1|cnt[4]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[4]~25_combout\ = (\U_DB1|cnt\(4) & (\U_DB1|cnt[3]~24\ $ (GND))) # (!\U_DB1|cnt\(4) & (!\U_DB1|cnt[3]~24\ & VCC))
-- \U_DB1|cnt[4]~26\ = CARRY((\U_DB1|cnt\(4) & !\U_DB1|cnt[3]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(4),
	datad => VCC,
	cin => \U_DB1|cnt[3]~24\,
	combout => \U_DB1|cnt[4]~25_combout\,
	cout => \U_DB1|cnt[4]~26\);

-- Location: FF_X25_Y12_N9
\U_DB1|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[4]~25_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(4));

-- Location: LCCOMB_X25_Y12_N10
\U_DB1|cnt[5]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[5]~27_combout\ = (\U_DB1|cnt\(5) & (!\U_DB1|cnt[4]~26\)) # (!\U_DB1|cnt\(5) & ((\U_DB1|cnt[4]~26\) # (GND)))
-- \U_DB1|cnt[5]~28\ = CARRY((!\U_DB1|cnt[4]~26\) # (!\U_DB1|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(5),
	datad => VCC,
	cin => \U_DB1|cnt[4]~26\,
	combout => \U_DB1|cnt[5]~27_combout\,
	cout => \U_DB1|cnt[5]~28\);

-- Location: FF_X25_Y12_N11
\U_DB1|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[5]~27_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(5));

-- Location: LCCOMB_X25_Y12_N12
\U_DB1|cnt[6]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[6]~29_combout\ = (\U_DB1|cnt\(6) & (\U_DB1|cnt[5]~28\ $ (GND))) # (!\U_DB1|cnt\(6) & (!\U_DB1|cnt[5]~28\ & VCC))
-- \U_DB1|cnt[6]~30\ = CARRY((\U_DB1|cnt\(6) & !\U_DB1|cnt[5]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(6),
	datad => VCC,
	cin => \U_DB1|cnt[5]~28\,
	combout => \U_DB1|cnt[6]~29_combout\,
	cout => \U_DB1|cnt[6]~30\);

-- Location: FF_X25_Y12_N13
\U_DB1|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[6]~29_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(6));

-- Location: LCCOMB_X25_Y12_N14
\U_DB1|cnt[7]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[7]~31_combout\ = (\U_DB1|cnt\(7) & (!\U_DB1|cnt[6]~30\)) # (!\U_DB1|cnt\(7) & ((\U_DB1|cnt[6]~30\) # (GND)))
-- \U_DB1|cnt[7]~32\ = CARRY((!\U_DB1|cnt[6]~30\) # (!\U_DB1|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(7),
	datad => VCC,
	cin => \U_DB1|cnt[6]~30\,
	combout => \U_DB1|cnt[7]~31_combout\,
	cout => \U_DB1|cnt[7]~32\);

-- Location: FF_X25_Y12_N15
\U_DB1|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[7]~31_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(7));

-- Location: LCCOMB_X25_Y12_N16
\U_DB1|cnt[8]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[8]~33_combout\ = (\U_DB1|cnt\(8) & (\U_DB1|cnt[7]~32\ $ (GND))) # (!\U_DB1|cnt\(8) & (!\U_DB1|cnt[7]~32\ & VCC))
-- \U_DB1|cnt[8]~34\ = CARRY((\U_DB1|cnt\(8) & !\U_DB1|cnt[7]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(8),
	datad => VCC,
	cin => \U_DB1|cnt[7]~32\,
	combout => \U_DB1|cnt[8]~33_combout\,
	cout => \U_DB1|cnt[8]~34\);

-- Location: FF_X25_Y12_N17
\U_DB1|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[8]~33_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(8));

-- Location: LCCOMB_X25_Y12_N18
\U_DB1|cnt[9]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[9]~35_combout\ = (\U_DB1|cnt\(9) & (!\U_DB1|cnt[8]~34\)) # (!\U_DB1|cnt\(9) & ((\U_DB1|cnt[8]~34\) # (GND)))
-- \U_DB1|cnt[9]~36\ = CARRY((!\U_DB1|cnt[8]~34\) # (!\U_DB1|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(9),
	datad => VCC,
	cin => \U_DB1|cnt[8]~34\,
	combout => \U_DB1|cnt[9]~35_combout\,
	cout => \U_DB1|cnt[9]~36\);

-- Location: FF_X25_Y12_N19
\U_DB1|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[9]~35_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(9));

-- Location: LCCOMB_X25_Y12_N20
\U_DB1|cnt[10]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[10]~37_combout\ = (\U_DB1|cnt\(10) & (\U_DB1|cnt[9]~36\ $ (GND))) # (!\U_DB1|cnt\(10) & (!\U_DB1|cnt[9]~36\ & VCC))
-- \U_DB1|cnt[10]~38\ = CARRY((\U_DB1|cnt\(10) & !\U_DB1|cnt[9]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(10),
	datad => VCC,
	cin => \U_DB1|cnt[9]~36\,
	combout => \U_DB1|cnt[10]~37_combout\,
	cout => \U_DB1|cnt[10]~38\);

-- Location: FF_X25_Y12_N21
\U_DB1|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[10]~37_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(10));

-- Location: LCCOMB_X25_Y12_N22
\U_DB1|cnt[11]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[11]~39_combout\ = (\U_DB1|cnt\(11) & (!\U_DB1|cnt[10]~38\)) # (!\U_DB1|cnt\(11) & ((\U_DB1|cnt[10]~38\) # (GND)))
-- \U_DB1|cnt[11]~40\ = CARRY((!\U_DB1|cnt[10]~38\) # (!\U_DB1|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(11),
	datad => VCC,
	cin => \U_DB1|cnt[10]~38\,
	combout => \U_DB1|cnt[11]~39_combout\,
	cout => \U_DB1|cnt[11]~40\);

-- Location: FF_X25_Y12_N23
\U_DB1|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[11]~39_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(11));

-- Location: LCCOMB_X25_Y12_N24
\U_DB1|cnt[12]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[12]~41_combout\ = (\U_DB1|cnt\(12) & (\U_DB1|cnt[11]~40\ $ (GND))) # (!\U_DB1|cnt\(12) & (!\U_DB1|cnt[11]~40\ & VCC))
-- \U_DB1|cnt[12]~42\ = CARRY((\U_DB1|cnt\(12) & !\U_DB1|cnt[11]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(12),
	datad => VCC,
	cin => \U_DB1|cnt[11]~40\,
	combout => \U_DB1|cnt[12]~41_combout\,
	cout => \U_DB1|cnt[12]~42\);

-- Location: FF_X25_Y12_N25
\U_DB1|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[12]~41_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(12));

-- Location: LCCOMB_X25_Y12_N26
\U_DB1|cnt[13]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[13]~43_combout\ = (\U_DB1|cnt\(13) & (!\U_DB1|cnt[12]~42\)) # (!\U_DB1|cnt\(13) & ((\U_DB1|cnt[12]~42\) # (GND)))
-- \U_DB1|cnt[13]~44\ = CARRY((!\U_DB1|cnt[12]~42\) # (!\U_DB1|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(13),
	datad => VCC,
	cin => \U_DB1|cnt[12]~42\,
	combout => \U_DB1|cnt[13]~43_combout\,
	cout => \U_DB1|cnt[13]~44\);

-- Location: FF_X25_Y12_N27
\U_DB1|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[13]~43_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(13));

-- Location: LCCOMB_X25_Y12_N28
\U_DB1|cnt[14]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[14]~45_combout\ = (\U_DB1|cnt\(14) & (\U_DB1|cnt[13]~44\ $ (GND))) # (!\U_DB1|cnt\(14) & (!\U_DB1|cnt[13]~44\ & VCC))
-- \U_DB1|cnt[14]~46\ = CARRY((\U_DB1|cnt\(14) & !\U_DB1|cnt[13]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|cnt\(14),
	datad => VCC,
	cin => \U_DB1|cnt[13]~44\,
	combout => \U_DB1|cnt[14]~45_combout\,
	cout => \U_DB1|cnt[14]~46\);

-- Location: FF_X25_Y12_N29
\U_DB1|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[14]~45_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(14));

-- Location: LCCOMB_X25_Y12_N30
\U_DB1|cnt[15]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|cnt[15]~47_combout\ = \U_DB1|cnt\(15) $ (\U_DB1|cnt[14]~46\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(15),
	cin => \U_DB1|cnt[14]~46\,
	combout => \U_DB1|cnt[15]~47_combout\);

-- Location: FF_X25_Y12_N31
\U_DB1|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|cnt[15]~47_combout\,
	sclr => \U_DB1|cnt[0]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|cnt\(15));

-- Location: LCCOMB_X26_Y12_N22
\U_DB1|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|Equal0~3_combout\ = (\U_DB1|cnt\(13)) # (((\U_DB1|cnt\(12)) # (!\U_DB1|cnt\(15))) # (!\U_DB1|cnt\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(13),
	datab => \U_DB1|cnt\(14),
	datac => \U_DB1|cnt\(12),
	datad => \U_DB1|cnt\(15),
	combout => \U_DB1|Equal0~3_combout\);

-- Location: LCCOMB_X26_Y12_N20
\U_DB1|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|Equal0~2_combout\ = ((\U_DB1|cnt\(10)) # ((\U_DB1|cnt\(11)) # (!\U_DB1|cnt\(9)))) # (!\U_DB1|cnt\(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(8),
	datab => \U_DB1|cnt\(10),
	datac => \U_DB1|cnt\(11),
	datad => \U_DB1|cnt\(9),
	combout => \U_DB1|Equal0~2_combout\);

-- Location: LCCOMB_X26_Y12_N30
\U_DB1|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|Equal0~1_combout\ = (\U_DB1|cnt\(5)) # ((\U_DB1|cnt\(7)) # ((!\U_DB1|cnt\(6)) # (!\U_DB1|cnt\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(5),
	datab => \U_DB1|cnt\(7),
	datac => \U_DB1|cnt\(4),
	datad => \U_DB1|cnt\(6),
	combout => \U_DB1|Equal0~1_combout\);

-- Location: LCCOMB_X26_Y12_N0
\U_DB1|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|Equal0~0_combout\ = (\U_DB1|cnt\(0)) # ((\U_DB1|cnt\(3)) # ((\U_DB1|cnt\(2)) # (\U_DB1|cnt\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|cnt\(0),
	datab => \U_DB1|cnt\(3),
	datac => \U_DB1|cnt\(2),
	datad => \U_DB1|cnt\(1),
	combout => \U_DB1|Equal0~0_combout\);

-- Location: LCCOMB_X26_Y12_N24
\U_DB1|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|Equal0~4_combout\ = (\U_DB1|Equal0~3_combout\) # ((\U_DB1|Equal0~2_combout\) # ((\U_DB1|Equal0~1_combout\) # (\U_DB1|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|Equal0~3_combout\,
	datab => \U_DB1|Equal0~2_combout\,
	datac => \U_DB1|Equal0~1_combout\,
	datad => \U_DB1|Equal0~0_combout\,
	combout => \U_DB1|Equal0~4_combout\);

-- Location: LCCOMB_X26_Y12_N4
\U_DB1|btn_stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|btn_stable~0_combout\ = (\U_DB1|Equal0~4_combout\ & ((\U_DB1|btn_stable~q\))) # (!\U_DB1|Equal0~4_combout\ & (\U_DB1|sync2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|sync2~q\,
	datac => \U_DB1|btn_stable~q\,
	datad => \U_DB1|Equal0~4_combout\,
	combout => \U_DB1|btn_stable~0_combout\);

-- Location: FF_X26_Y12_N5
\U_DB1|btn_stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|btn_stable~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|btn_stable~q\);

-- Location: FF_X26_Y12_N7
\U_DB1|btn_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_DB1|btn_stable~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|btn_prev~q\);

-- Location: LCCOMB_X26_Y12_N6
\U_DB1|process_2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|process_2~0_combout\ = (\U_DB1|btn_stable~q\ & !\U_DB1|btn_prev~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB1|btn_stable~q\,
	datac => \U_DB1|btn_prev~q\,
	combout => \U_DB1|process_2~0_combout\);

-- Location: LCCOMB_X22_Y12_N16
\U_DB1|btn_pulse~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB1|btn_pulse~feeder_combout\ = \U_DB1|process_2~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_DB1|process_2~0_combout\,
	combout => \U_DB1|btn_pulse~feeder_combout\);

-- Location: FF_X22_Y12_N17
\U_DB1|btn_pulse\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB1|btn_pulse~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB1|btn_pulse~q\);

-- Location: IOIBUF_X34_Y12_N1
\btn_3~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_btn_3,
	o => \btn_3~input_o\);

-- Location: LCCOMB_X30_Y12_N2
\U_DB3|sync1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|sync1~0_combout\ = !\btn_3~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \btn_3~input_o\,
	combout => \U_DB3|sync1~0_combout\);

-- Location: FF_X30_Y12_N3
\U_DB3|sync1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|sync1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|sync1~q\);

-- Location: LCCOMB_X30_Y12_N4
\U_DB3|sync2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|sync2~feeder_combout\ = \U_DB3|sync1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_DB3|sync1~q\,
	combout => \U_DB3|sync2~feeder_combout\);

-- Location: FF_X30_Y12_N5
\U_DB3|sync2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|sync2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|sync2~q\);

-- Location: LCCOMB_X28_Y12_N0
\U_DB3|cnt[0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[0]~16_combout\ = \U_DB3|cnt\(0) $ (VCC)
-- \U_DB3|cnt[0]~17\ = CARRY(\U_DB3|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(0),
	datad => VCC,
	combout => \U_DB3|cnt[0]~16_combout\,
	cout => \U_DB3|cnt[0]~17\);

-- Location: LCCOMB_X29_Y12_N12
\U_DB3|cnt[12]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[12]~18_combout\ = (\U_DB3|sync2~q\ $ (!\U_DB3|btn_stable~q\)) # (!\U_DB3|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|sync2~q\,
	datac => \U_DB3|btn_stable~q\,
	datad => \U_DB3|Equal0~4_combout\,
	combout => \U_DB3|cnt[12]~18_combout\);

-- Location: FF_X28_Y12_N1
\U_DB3|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[0]~16_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(0));

-- Location: LCCOMB_X28_Y12_N2
\U_DB3|cnt[1]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[1]~19_combout\ = (\U_DB3|cnt\(1) & (!\U_DB3|cnt[0]~17\)) # (!\U_DB3|cnt\(1) & ((\U_DB3|cnt[0]~17\) # (GND)))
-- \U_DB3|cnt[1]~20\ = CARRY((!\U_DB3|cnt[0]~17\) # (!\U_DB3|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(1),
	datad => VCC,
	cin => \U_DB3|cnt[0]~17\,
	combout => \U_DB3|cnt[1]~19_combout\,
	cout => \U_DB3|cnt[1]~20\);

-- Location: FF_X28_Y12_N3
\U_DB3|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[1]~19_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(1));

-- Location: LCCOMB_X28_Y12_N4
\U_DB3|cnt[2]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[2]~21_combout\ = (\U_DB3|cnt\(2) & (\U_DB3|cnt[1]~20\ $ (GND))) # (!\U_DB3|cnt\(2) & (!\U_DB3|cnt[1]~20\ & VCC))
-- \U_DB3|cnt[2]~22\ = CARRY((\U_DB3|cnt\(2) & !\U_DB3|cnt[1]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(2),
	datad => VCC,
	cin => \U_DB3|cnt[1]~20\,
	combout => \U_DB3|cnt[2]~21_combout\,
	cout => \U_DB3|cnt[2]~22\);

-- Location: FF_X28_Y12_N5
\U_DB3|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[2]~21_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(2));

-- Location: LCCOMB_X28_Y12_N6
\U_DB3|cnt[3]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[3]~23_combout\ = (\U_DB3|cnt\(3) & (!\U_DB3|cnt[2]~22\)) # (!\U_DB3|cnt\(3) & ((\U_DB3|cnt[2]~22\) # (GND)))
-- \U_DB3|cnt[3]~24\ = CARRY((!\U_DB3|cnt[2]~22\) # (!\U_DB3|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(3),
	datad => VCC,
	cin => \U_DB3|cnt[2]~22\,
	combout => \U_DB3|cnt[3]~23_combout\,
	cout => \U_DB3|cnt[3]~24\);

-- Location: FF_X28_Y12_N7
\U_DB3|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[3]~23_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(3));

-- Location: LCCOMB_X29_Y12_N10
\U_DB3|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|Equal0~0_combout\ = (\U_DB3|cnt\(0)) # ((\U_DB3|cnt\(3)) # ((\U_DB3|cnt\(2)) # (\U_DB3|cnt\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(0),
	datab => \U_DB3|cnt\(3),
	datac => \U_DB3|cnt\(2),
	datad => \U_DB3|cnt\(1),
	combout => \U_DB3|Equal0~0_combout\);

-- Location: LCCOMB_X28_Y12_N8
\U_DB3|cnt[4]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[4]~25_combout\ = (\U_DB3|cnt\(4) & (\U_DB3|cnt[3]~24\ $ (GND))) # (!\U_DB3|cnt\(4) & (!\U_DB3|cnt[3]~24\ & VCC))
-- \U_DB3|cnt[4]~26\ = CARRY((\U_DB3|cnt\(4) & !\U_DB3|cnt[3]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(4),
	datad => VCC,
	cin => \U_DB3|cnt[3]~24\,
	combout => \U_DB3|cnt[4]~25_combout\,
	cout => \U_DB3|cnt[4]~26\);

-- Location: FF_X28_Y12_N9
\U_DB3|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[4]~25_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(4));

-- Location: LCCOMB_X28_Y12_N10
\U_DB3|cnt[5]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[5]~27_combout\ = (\U_DB3|cnt\(5) & (!\U_DB3|cnt[4]~26\)) # (!\U_DB3|cnt\(5) & ((\U_DB3|cnt[4]~26\) # (GND)))
-- \U_DB3|cnt[5]~28\ = CARRY((!\U_DB3|cnt[4]~26\) # (!\U_DB3|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(5),
	datad => VCC,
	cin => \U_DB3|cnt[4]~26\,
	combout => \U_DB3|cnt[5]~27_combout\,
	cout => \U_DB3|cnt[5]~28\);

-- Location: FF_X28_Y12_N11
\U_DB3|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[5]~27_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(5));

-- Location: LCCOMB_X28_Y12_N12
\U_DB3|cnt[6]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[6]~29_combout\ = (\U_DB3|cnt\(6) & (\U_DB3|cnt[5]~28\ $ (GND))) # (!\U_DB3|cnt\(6) & (!\U_DB3|cnt[5]~28\ & VCC))
-- \U_DB3|cnt[6]~30\ = CARRY((\U_DB3|cnt\(6) & !\U_DB3|cnt[5]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(6),
	datad => VCC,
	cin => \U_DB3|cnt[5]~28\,
	combout => \U_DB3|cnt[6]~29_combout\,
	cout => \U_DB3|cnt[6]~30\);

-- Location: FF_X28_Y12_N13
\U_DB3|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[6]~29_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(6));

-- Location: LCCOMB_X28_Y12_N14
\U_DB3|cnt[7]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[7]~31_combout\ = (\U_DB3|cnt\(7) & (!\U_DB3|cnt[6]~30\)) # (!\U_DB3|cnt\(7) & ((\U_DB3|cnt[6]~30\) # (GND)))
-- \U_DB3|cnt[7]~32\ = CARRY((!\U_DB3|cnt[6]~30\) # (!\U_DB3|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(7),
	datad => VCC,
	cin => \U_DB3|cnt[6]~30\,
	combout => \U_DB3|cnt[7]~31_combout\,
	cout => \U_DB3|cnt[7]~32\);

-- Location: FF_X28_Y12_N15
\U_DB3|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[7]~31_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(7));

-- Location: LCCOMB_X28_Y12_N16
\U_DB3|cnt[8]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[8]~33_combout\ = (\U_DB3|cnt\(8) & (\U_DB3|cnt[7]~32\ $ (GND))) # (!\U_DB3|cnt\(8) & (!\U_DB3|cnt[7]~32\ & VCC))
-- \U_DB3|cnt[8]~34\ = CARRY((\U_DB3|cnt\(8) & !\U_DB3|cnt[7]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(8),
	datad => VCC,
	cin => \U_DB3|cnt[7]~32\,
	combout => \U_DB3|cnt[8]~33_combout\,
	cout => \U_DB3|cnt[8]~34\);

-- Location: FF_X28_Y12_N17
\U_DB3|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[8]~33_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(8));

-- Location: LCCOMB_X28_Y12_N18
\U_DB3|cnt[9]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[9]~35_combout\ = (\U_DB3|cnt\(9) & (!\U_DB3|cnt[8]~34\)) # (!\U_DB3|cnt\(9) & ((\U_DB3|cnt[8]~34\) # (GND)))
-- \U_DB3|cnt[9]~36\ = CARRY((!\U_DB3|cnt[8]~34\) # (!\U_DB3|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(9),
	datad => VCC,
	cin => \U_DB3|cnt[8]~34\,
	combout => \U_DB3|cnt[9]~35_combout\,
	cout => \U_DB3|cnt[9]~36\);

-- Location: FF_X28_Y12_N19
\U_DB3|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[9]~35_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(9));

-- Location: LCCOMB_X28_Y12_N20
\U_DB3|cnt[10]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[10]~37_combout\ = (\U_DB3|cnt\(10) & (\U_DB3|cnt[9]~36\ $ (GND))) # (!\U_DB3|cnt\(10) & (!\U_DB3|cnt[9]~36\ & VCC))
-- \U_DB3|cnt[10]~38\ = CARRY((\U_DB3|cnt\(10) & !\U_DB3|cnt[9]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(10),
	datad => VCC,
	cin => \U_DB3|cnt[9]~36\,
	combout => \U_DB3|cnt[10]~37_combout\,
	cout => \U_DB3|cnt[10]~38\);

-- Location: FF_X28_Y12_N21
\U_DB3|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[10]~37_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(10));

-- Location: LCCOMB_X28_Y12_N22
\U_DB3|cnt[11]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[11]~39_combout\ = (\U_DB3|cnt\(11) & (!\U_DB3|cnt[10]~38\)) # (!\U_DB3|cnt\(11) & ((\U_DB3|cnt[10]~38\) # (GND)))
-- \U_DB3|cnt[11]~40\ = CARRY((!\U_DB3|cnt[10]~38\) # (!\U_DB3|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(11),
	datad => VCC,
	cin => \U_DB3|cnt[10]~38\,
	combout => \U_DB3|cnt[11]~39_combout\,
	cout => \U_DB3|cnt[11]~40\);

-- Location: FF_X28_Y12_N23
\U_DB3|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[11]~39_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(11));

-- Location: LCCOMB_X28_Y12_N24
\U_DB3|cnt[12]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[12]~41_combout\ = (\U_DB3|cnt\(12) & (\U_DB3|cnt[11]~40\ $ (GND))) # (!\U_DB3|cnt\(12) & (!\U_DB3|cnt[11]~40\ & VCC))
-- \U_DB3|cnt[12]~42\ = CARRY((\U_DB3|cnt\(12) & !\U_DB3|cnt[11]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(12),
	datad => VCC,
	cin => \U_DB3|cnt[11]~40\,
	combout => \U_DB3|cnt[12]~41_combout\,
	cout => \U_DB3|cnt[12]~42\);

-- Location: FF_X28_Y12_N25
\U_DB3|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[12]~41_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(12));

-- Location: LCCOMB_X28_Y12_N26
\U_DB3|cnt[13]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[13]~43_combout\ = (\U_DB3|cnt\(13) & (!\U_DB3|cnt[12]~42\)) # (!\U_DB3|cnt\(13) & ((\U_DB3|cnt[12]~42\) # (GND)))
-- \U_DB3|cnt[13]~44\ = CARRY((!\U_DB3|cnt[12]~42\) # (!\U_DB3|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(13),
	datad => VCC,
	cin => \U_DB3|cnt[12]~42\,
	combout => \U_DB3|cnt[13]~43_combout\,
	cout => \U_DB3|cnt[13]~44\);

-- Location: FF_X28_Y12_N27
\U_DB3|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[13]~43_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(13));

-- Location: LCCOMB_X28_Y12_N28
\U_DB3|cnt[14]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[14]~45_combout\ = (\U_DB3|cnt\(14) & (\U_DB3|cnt[13]~44\ $ (GND))) # (!\U_DB3|cnt\(14) & (!\U_DB3|cnt[13]~44\ & VCC))
-- \U_DB3|cnt[14]~46\ = CARRY((\U_DB3|cnt\(14) & !\U_DB3|cnt[13]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB3|cnt\(14),
	datad => VCC,
	cin => \U_DB3|cnt[13]~44\,
	combout => \U_DB3|cnt[14]~45_combout\,
	cout => \U_DB3|cnt[14]~46\);

-- Location: FF_X28_Y12_N29
\U_DB3|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[14]~45_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(14));

-- Location: LCCOMB_X28_Y12_N30
\U_DB3|cnt[15]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|cnt[15]~47_combout\ = \U_DB3|cnt\(15) $ (\U_DB3|cnt[14]~46\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(15),
	cin => \U_DB3|cnt[14]~46\,
	combout => \U_DB3|cnt[15]~47_combout\);

-- Location: FF_X28_Y12_N31
\U_DB3|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|cnt[15]~47_combout\,
	sclr => \U_DB3|cnt[12]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|cnt\(15));

-- Location: LCCOMB_X29_Y12_N4
\U_DB3|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|Equal0~3_combout\ = (\U_DB3|cnt\(13)) # (((\U_DB3|cnt\(12)) # (!\U_DB3|cnt\(15))) # (!\U_DB3|cnt\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(13),
	datab => \U_DB3|cnt\(14),
	datac => \U_DB3|cnt\(15),
	datad => \U_DB3|cnt\(12),
	combout => \U_DB3|Equal0~3_combout\);

-- Location: LCCOMB_X29_Y12_N26
\U_DB3|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|Equal0~2_combout\ = ((\U_DB3|cnt\(11)) # ((\U_DB3|cnt\(10)) # (!\U_DB3|cnt\(9)))) # (!\U_DB3|cnt\(8))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(8),
	datab => \U_DB3|cnt\(11),
	datac => \U_DB3|cnt\(9),
	datad => \U_DB3|cnt\(10),
	combout => \U_DB3|Equal0~2_combout\);

-- Location: LCCOMB_X29_Y12_N0
\U_DB3|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|Equal0~1_combout\ = (\U_DB3|cnt\(5)) # (((\U_DB3|cnt\(7)) # (!\U_DB3|cnt\(4))) # (!\U_DB3|cnt\(6)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|cnt\(5),
	datab => \U_DB3|cnt\(6),
	datac => \U_DB3|cnt\(4),
	datad => \U_DB3|cnt\(7),
	combout => \U_DB3|Equal0~1_combout\);

-- Location: LCCOMB_X29_Y12_N2
\U_DB3|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|Equal0~4_combout\ = (\U_DB3|Equal0~0_combout\) # ((\U_DB3|Equal0~3_combout\) # ((\U_DB3|Equal0~2_combout\) # (\U_DB3|Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|Equal0~0_combout\,
	datab => \U_DB3|Equal0~3_combout\,
	datac => \U_DB3|Equal0~2_combout\,
	datad => \U_DB3|Equal0~1_combout\,
	combout => \U_DB3|Equal0~4_combout\);

-- Location: LCCOMB_X29_Y12_N8
\U_DB3|btn_stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|btn_stable~0_combout\ = (\U_DB3|Equal0~4_combout\ & ((\U_DB3|btn_stable~q\))) # (!\U_DB3|Equal0~4_combout\ & (\U_DB3|sync2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB3|sync2~q\,
	datac => \U_DB3|btn_stable~q\,
	datad => \U_DB3|Equal0~4_combout\,
	combout => \U_DB3|btn_stable~0_combout\);

-- Location: FF_X29_Y12_N9
\U_DB3|btn_stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|btn_stable~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|btn_stable~q\);

-- Location: FF_X21_Y14_N29
\U_DB3|btn_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_DB3|btn_stable~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|btn_prev~q\);

-- Location: LCCOMB_X21_Y14_N30
\U_DB3|process_2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB3|process_2~0_combout\ = (\U_DB3|btn_stable~q\ & !\U_DB3|btn_prev~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DB3|btn_stable~q\,
	datad => \U_DB3|btn_prev~q\,
	combout => \U_DB3|process_2~0_combout\);

-- Location: FF_X21_Y14_N31
\U_DB3|btn_pulse\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB3|process_2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB3|btn_pulse~q\);

-- Location: LCCOMB_X21_Y14_N8
\U_HIST|cnt[2]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|cnt[2]~0_combout\ = (\U_HIST|cnt\(2)) # ((\U_HIST|cnt\(1) & (\U_HIST|cnt\(0) & \save_pulse~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|cnt\(1),
	datab => \U_HIST|cnt\(0),
	datac => \U_HIST|cnt\(2),
	datad => \save_pulse~combout\,
	combout => \U_HIST|cnt[2]~0_combout\);

-- Location: FF_X21_Y14_N9
\U_HIST|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|cnt[2]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|cnt\(2));

-- Location: LCCOMB_X21_Y14_N0
\LessThan1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan1~1_combout\ = (\U_HIST|cnt\(2) & ((\LessThan1~0_combout\) # (!view_idx(2)))) # (!\U_HIST|cnt\(2) & (\LessThan1~0_combout\ & !view_idx(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_HIST|cnt\(2),
	datac => \LessThan1~0_combout\,
	datad => view_idx(2),
	combout => \LessThan1~1_combout\);

-- Location: LCCOMB_X21_Y14_N16
\view_idx~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \view_idx~0_combout\ = (\LessThan1~1_combout\ & (view_idx(2) $ (((view_idx(1) & view_idx(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100100011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => view_idx(1),
	datab => \LessThan1~1_combout\,
	datac => view_idx(2),
	datad => view_idx(0),
	combout => \view_idx~0_combout\);

-- Location: IOIBUF_X0_Y11_N22
\btn_mem~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_btn_mem,
	o => \btn_mem~input_o\);

-- Location: LCCOMB_X12_Y12_N24
\U_DBM|sync1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|sync1~0_combout\ = !\btn_mem~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \btn_mem~input_o\,
	combout => \U_DBM|sync1~0_combout\);

-- Location: FF_X12_Y12_N25
\U_DBM|sync1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|sync1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|sync1~q\);

-- Location: LCCOMB_X13_Y12_N12
\U_DBM|sync2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|sync2~feeder_combout\ = \U_DBM|sync1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_DBM|sync1~q\,
	combout => \U_DBM|sync2~feeder_combout\);

-- Location: FF_X13_Y12_N13
\U_DBM|sync2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|sync2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|sync2~q\);

-- Location: LCCOMB_X14_Y12_N0
\U_DBM|cnt[0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[0]~16_combout\ = \U_DBM|cnt\(0) $ (VCC)
-- \U_DBM|cnt[0]~17\ = CARRY(\U_DBM|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(0),
	datad => VCC,
	combout => \U_DBM|cnt[0]~16_combout\,
	cout => \U_DBM|cnt[0]~17\);

-- Location: LCCOMB_X13_Y12_N6
\U_DBM|cnt[4]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[4]~18_combout\ = (\U_DBM|sync2~q\ $ (!\U_DBM|btn_stable~q\)) # (!\U_DBM|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|sync2~q\,
	datac => \U_DBM|btn_stable~q\,
	datad => \U_DBM|Equal0~4_combout\,
	combout => \U_DBM|cnt[4]~18_combout\);

-- Location: FF_X14_Y12_N1
\U_DBM|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[0]~16_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(0));

-- Location: LCCOMB_X14_Y12_N2
\U_DBM|cnt[1]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[1]~19_combout\ = (\U_DBM|cnt\(1) & (!\U_DBM|cnt[0]~17\)) # (!\U_DBM|cnt\(1) & ((\U_DBM|cnt[0]~17\) # (GND)))
-- \U_DBM|cnt[1]~20\ = CARRY((!\U_DBM|cnt[0]~17\) # (!\U_DBM|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(1),
	datad => VCC,
	cin => \U_DBM|cnt[0]~17\,
	combout => \U_DBM|cnt[1]~19_combout\,
	cout => \U_DBM|cnt[1]~20\);

-- Location: FF_X14_Y12_N3
\U_DBM|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[1]~19_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(1));

-- Location: LCCOMB_X14_Y12_N4
\U_DBM|cnt[2]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[2]~21_combout\ = (\U_DBM|cnt\(2) & (\U_DBM|cnt[1]~20\ $ (GND))) # (!\U_DBM|cnt\(2) & (!\U_DBM|cnt[1]~20\ & VCC))
-- \U_DBM|cnt[2]~22\ = CARRY((\U_DBM|cnt\(2) & !\U_DBM|cnt[1]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(2),
	datad => VCC,
	cin => \U_DBM|cnt[1]~20\,
	combout => \U_DBM|cnt[2]~21_combout\,
	cout => \U_DBM|cnt[2]~22\);

-- Location: FF_X14_Y12_N5
\U_DBM|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[2]~21_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(2));

-- Location: LCCOMB_X14_Y12_N6
\U_DBM|cnt[3]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[3]~23_combout\ = (\U_DBM|cnt\(3) & (!\U_DBM|cnt[2]~22\)) # (!\U_DBM|cnt\(3) & ((\U_DBM|cnt[2]~22\) # (GND)))
-- \U_DBM|cnt[3]~24\ = CARRY((!\U_DBM|cnt[2]~22\) # (!\U_DBM|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(3),
	datad => VCC,
	cin => \U_DBM|cnt[2]~22\,
	combout => \U_DBM|cnt[3]~23_combout\,
	cout => \U_DBM|cnt[3]~24\);

-- Location: FF_X14_Y12_N7
\U_DBM|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[3]~23_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(3));

-- Location: LCCOMB_X14_Y12_N8
\U_DBM|cnt[4]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[4]~25_combout\ = (\U_DBM|cnt\(4) & (\U_DBM|cnt[3]~24\ $ (GND))) # (!\U_DBM|cnt\(4) & (!\U_DBM|cnt[3]~24\ & VCC))
-- \U_DBM|cnt[4]~26\ = CARRY((\U_DBM|cnt\(4) & !\U_DBM|cnt[3]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(4),
	datad => VCC,
	cin => \U_DBM|cnt[3]~24\,
	combout => \U_DBM|cnt[4]~25_combout\,
	cout => \U_DBM|cnt[4]~26\);

-- Location: FF_X14_Y12_N9
\U_DBM|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[4]~25_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(4));

-- Location: LCCOMB_X14_Y12_N10
\U_DBM|cnt[5]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[5]~27_combout\ = (\U_DBM|cnt\(5) & (!\U_DBM|cnt[4]~26\)) # (!\U_DBM|cnt\(5) & ((\U_DBM|cnt[4]~26\) # (GND)))
-- \U_DBM|cnt[5]~28\ = CARRY((!\U_DBM|cnt[4]~26\) # (!\U_DBM|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(5),
	datad => VCC,
	cin => \U_DBM|cnt[4]~26\,
	combout => \U_DBM|cnt[5]~27_combout\,
	cout => \U_DBM|cnt[5]~28\);

-- Location: FF_X14_Y12_N11
\U_DBM|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[5]~27_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(5));

-- Location: LCCOMB_X14_Y12_N12
\U_DBM|cnt[6]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[6]~29_combout\ = (\U_DBM|cnt\(6) & (\U_DBM|cnt[5]~28\ $ (GND))) # (!\U_DBM|cnt\(6) & (!\U_DBM|cnt[5]~28\ & VCC))
-- \U_DBM|cnt[6]~30\ = CARRY((\U_DBM|cnt\(6) & !\U_DBM|cnt[5]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(6),
	datad => VCC,
	cin => \U_DBM|cnt[5]~28\,
	combout => \U_DBM|cnt[6]~29_combout\,
	cout => \U_DBM|cnt[6]~30\);

-- Location: FF_X14_Y12_N13
\U_DBM|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[6]~29_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(6));

-- Location: LCCOMB_X14_Y12_N14
\U_DBM|cnt[7]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[7]~31_combout\ = (\U_DBM|cnt\(7) & (!\U_DBM|cnt[6]~30\)) # (!\U_DBM|cnt\(7) & ((\U_DBM|cnt[6]~30\) # (GND)))
-- \U_DBM|cnt[7]~32\ = CARRY((!\U_DBM|cnt[6]~30\) # (!\U_DBM|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(7),
	datad => VCC,
	cin => \U_DBM|cnt[6]~30\,
	combout => \U_DBM|cnt[7]~31_combout\,
	cout => \U_DBM|cnt[7]~32\);

-- Location: FF_X14_Y12_N15
\U_DBM|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[7]~31_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(7));

-- Location: LCCOMB_X14_Y12_N16
\U_DBM|cnt[8]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[8]~33_combout\ = (\U_DBM|cnt\(8) & (\U_DBM|cnt[7]~32\ $ (GND))) # (!\U_DBM|cnt\(8) & (!\U_DBM|cnt[7]~32\ & VCC))
-- \U_DBM|cnt[8]~34\ = CARRY((\U_DBM|cnt\(8) & !\U_DBM|cnt[7]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(8),
	datad => VCC,
	cin => \U_DBM|cnt[7]~32\,
	combout => \U_DBM|cnt[8]~33_combout\,
	cout => \U_DBM|cnt[8]~34\);

-- Location: FF_X14_Y12_N17
\U_DBM|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[8]~33_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(8));

-- Location: LCCOMB_X14_Y12_N18
\U_DBM|cnt[9]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[9]~35_combout\ = (\U_DBM|cnt\(9) & (!\U_DBM|cnt[8]~34\)) # (!\U_DBM|cnt\(9) & ((\U_DBM|cnt[8]~34\) # (GND)))
-- \U_DBM|cnt[9]~36\ = CARRY((!\U_DBM|cnt[8]~34\) # (!\U_DBM|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(9),
	datad => VCC,
	cin => \U_DBM|cnt[8]~34\,
	combout => \U_DBM|cnt[9]~35_combout\,
	cout => \U_DBM|cnt[9]~36\);

-- Location: FF_X14_Y12_N19
\U_DBM|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[9]~35_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(9));

-- Location: LCCOMB_X14_Y12_N20
\U_DBM|cnt[10]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[10]~37_combout\ = (\U_DBM|cnt\(10) & (\U_DBM|cnt[9]~36\ $ (GND))) # (!\U_DBM|cnt\(10) & (!\U_DBM|cnt[9]~36\ & VCC))
-- \U_DBM|cnt[10]~38\ = CARRY((\U_DBM|cnt\(10) & !\U_DBM|cnt[9]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(10),
	datad => VCC,
	cin => \U_DBM|cnt[9]~36\,
	combout => \U_DBM|cnt[10]~37_combout\,
	cout => \U_DBM|cnt[10]~38\);

-- Location: FF_X14_Y12_N21
\U_DBM|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[10]~37_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(10));

-- Location: LCCOMB_X14_Y12_N22
\U_DBM|cnt[11]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[11]~39_combout\ = (\U_DBM|cnt\(11) & (!\U_DBM|cnt[10]~38\)) # (!\U_DBM|cnt\(11) & ((\U_DBM|cnt[10]~38\) # (GND)))
-- \U_DBM|cnt[11]~40\ = CARRY((!\U_DBM|cnt[10]~38\) # (!\U_DBM|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(11),
	datad => VCC,
	cin => \U_DBM|cnt[10]~38\,
	combout => \U_DBM|cnt[11]~39_combout\,
	cout => \U_DBM|cnt[11]~40\);

-- Location: FF_X14_Y12_N23
\U_DBM|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[11]~39_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(11));

-- Location: LCCOMB_X13_Y12_N10
\U_DBM|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|Equal0~2_combout\ = (\U_DBM|cnt\(10)) # (((\U_DBM|cnt\(11)) # (!\U_DBM|cnt\(9))) # (!\U_DBM|cnt\(8)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(10),
	datab => \U_DBM|cnt\(8),
	datac => \U_DBM|cnt\(9),
	datad => \U_DBM|cnt\(11),
	combout => \U_DBM|Equal0~2_combout\);

-- Location: LCCOMB_X14_Y12_N24
\U_DBM|cnt[12]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[12]~41_combout\ = (\U_DBM|cnt\(12) & (\U_DBM|cnt[11]~40\ $ (GND))) # (!\U_DBM|cnt\(12) & (!\U_DBM|cnt[11]~40\ & VCC))
-- \U_DBM|cnt[12]~42\ = CARRY((\U_DBM|cnt\(12) & !\U_DBM|cnt[11]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(12),
	datad => VCC,
	cin => \U_DBM|cnt[11]~40\,
	combout => \U_DBM|cnt[12]~41_combout\,
	cout => \U_DBM|cnt[12]~42\);

-- Location: FF_X14_Y12_N25
\U_DBM|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[12]~41_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(12));

-- Location: LCCOMB_X14_Y12_N26
\U_DBM|cnt[13]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[13]~43_combout\ = (\U_DBM|cnt\(13) & (!\U_DBM|cnt[12]~42\)) # (!\U_DBM|cnt\(13) & ((\U_DBM|cnt[12]~42\) # (GND)))
-- \U_DBM|cnt[13]~44\ = CARRY((!\U_DBM|cnt[12]~42\) # (!\U_DBM|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(13),
	datad => VCC,
	cin => \U_DBM|cnt[12]~42\,
	combout => \U_DBM|cnt[13]~43_combout\,
	cout => \U_DBM|cnt[13]~44\);

-- Location: FF_X14_Y12_N27
\U_DBM|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[13]~43_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(13));

-- Location: LCCOMB_X14_Y12_N28
\U_DBM|cnt[14]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[14]~45_combout\ = (\U_DBM|cnt\(14) & (\U_DBM|cnt[13]~44\ $ (GND))) # (!\U_DBM|cnt\(14) & (!\U_DBM|cnt[13]~44\ & VCC))
-- \U_DBM|cnt[14]~46\ = CARRY((\U_DBM|cnt\(14) & !\U_DBM|cnt[13]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DBM|cnt\(14),
	datad => VCC,
	cin => \U_DBM|cnt[13]~44\,
	combout => \U_DBM|cnt[14]~45_combout\,
	cout => \U_DBM|cnt[14]~46\);

-- Location: FF_X14_Y12_N29
\U_DBM|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[14]~45_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(14));

-- Location: LCCOMB_X14_Y12_N30
\U_DBM|cnt[15]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|cnt[15]~47_combout\ = \U_DBM|cnt\(15) $ (\U_DBM|cnt[14]~46\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(15),
	cin => \U_DBM|cnt[14]~46\,
	combout => \U_DBM|cnt[15]~47_combout\);

-- Location: FF_X14_Y12_N31
\U_DBM|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|cnt[15]~47_combout\,
	sclr => \U_DBM|cnt[4]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|cnt\(15));

-- Location: LCCOMB_X13_Y12_N20
\U_DBM|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|Equal0~3_combout\ = (\U_DBM|cnt\(13)) # (((\U_DBM|cnt\(12)) # (!\U_DBM|cnt\(15))) # (!\U_DBM|cnt\(14)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111110111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(13),
	datab => \U_DBM|cnt\(14),
	datac => \U_DBM|cnt\(15),
	datad => \U_DBM|cnt\(12),
	combout => \U_DBM|Equal0~3_combout\);

-- Location: LCCOMB_X13_Y12_N4
\U_DBM|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|Equal0~1_combout\ = ((\U_DBM|cnt\(7)) # ((\U_DBM|cnt\(5)) # (!\U_DBM|cnt\(6)))) # (!\U_DBM|cnt\(4))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(4),
	datab => \U_DBM|cnt\(7),
	datac => \U_DBM|cnt\(5),
	datad => \U_DBM|cnt\(6),
	combout => \U_DBM|Equal0~1_combout\);

-- Location: LCCOMB_X13_Y12_N18
\U_DBM|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|Equal0~0_combout\ = (\U_DBM|cnt\(2)) # ((\U_DBM|cnt\(0)) # ((\U_DBM|cnt\(3)) # (\U_DBM|cnt\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|cnt\(2),
	datab => \U_DBM|cnt\(0),
	datac => \U_DBM|cnt\(3),
	datad => \U_DBM|cnt\(1),
	combout => \U_DBM|Equal0~0_combout\);

-- Location: LCCOMB_X13_Y12_N2
\U_DBM|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|Equal0~4_combout\ = (\U_DBM|Equal0~2_combout\) # ((\U_DBM|Equal0~3_combout\) # ((\U_DBM|Equal0~1_combout\) # (\U_DBM|Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|Equal0~2_combout\,
	datab => \U_DBM|Equal0~3_combout\,
	datac => \U_DBM|Equal0~1_combout\,
	datad => \U_DBM|Equal0~0_combout\,
	combout => \U_DBM|Equal0~4_combout\);

-- Location: LCCOMB_X13_Y12_N26
\U_DBM|btn_stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|btn_stable~0_combout\ = (\U_DBM|Equal0~4_combout\ & ((\U_DBM|btn_stable~q\))) # (!\U_DBM|Equal0~4_combout\ & (\U_DBM|sync2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DBM|sync2~q\,
	datac => \U_DBM|btn_stable~q\,
	datad => \U_DBM|Equal0~4_combout\,
	combout => \U_DBM|btn_stable~0_combout\);

-- Location: FF_X13_Y12_N27
\U_DBM|btn_stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|btn_stable~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|btn_stable~q\);

-- Location: LCCOMB_X13_Y12_N0
\U_DBM|btn_prev~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|btn_prev~feeder_combout\ = \U_DBM|btn_stable~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DBM|btn_stable~q\,
	combout => \U_DBM|btn_prev~feeder_combout\);

-- Location: FF_X13_Y12_N1
\U_DBM|btn_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|btn_prev~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|btn_prev~q\);

-- Location: LCCOMB_X13_Y12_N24
\U_DBM|process_2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DBM|process_2~0_combout\ = (\U_DBM|btn_stable~q\ & !\U_DBM|btn_prev~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DBM|btn_stable~q\,
	datad => \U_DBM|btn_prev~q\,
	combout => \U_DBM|process_2~0_combout\);

-- Location: FF_X13_Y12_N25
\U_DBM|btn_pulse\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DBM|process_2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DBM|btn_pulse~q\);

-- Location: FF_X21_Y14_N17
\view_idx[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \view_idx~0_combout\,
	ena => \U_DBM|btn_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => view_idx(2));

-- Location: LCCOMB_X21_Y14_N2
btn3_pulse : cycloneive_lcell_comb
-- Equation(s):
-- \btn3_pulse~combout\ = (view_idx(1)) # ((view_idx(0)) # ((view_idx(2)) # (!\U_DB3|btn_pulse~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => view_idx(1),
	datab => view_idx(0),
	datac => \U_DB3|btn_pulse~q\,
	datad => view_idx(2),
	combout => \btn3_pulse~combout\);

-- Location: LCCOMB_X21_Y12_N2
\status[0]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \status[0]~0_combout\ = (status(2) & (status(0) & ((\btn3_pulse~combout\) # (!\U_BUBBLE|done~q\)))) # (!status(2) & ((status(0) $ (!\btn3_pulse~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000100101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => status(2),
	datab => \U_BUBBLE|done~q\,
	datac => status(0),
	datad => \btn3_pulse~combout\,
	combout => \status[0]~0_combout\);

-- Location: FF_X21_Y12_N3
\status[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \status[0]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => status(0));

-- Location: LCCOMB_X21_Y12_N16
\Equal2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~0_combout\ = (status(0) & !status(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => status(0),
	datad => status(2),
	combout => \Equal2~0_combout\);

-- Location: LCCOMB_X21_Y12_N4
\Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Add0~0_combout\ = status(1) $ (status(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => status(1),
	datad => status(0),
	combout => \Add0~0_combout\);

-- Location: LCCOMB_X21_Y12_N26
\status[2]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \status[2]~1_combout\ = (\U_DB3|btn_pulse~q\ & (\Equal0~0_combout\ & ((\U_BUBBLE|done~q\) # (!status(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => status(2),
	datab => \U_BUBBLE|done~q\,
	datac => \U_DB3|btn_pulse~q\,
	datad => \Equal0~0_combout\,
	combout => \status[2]~1_combout\);

-- Location: FF_X21_Y12_N5
\status[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Add0~0_combout\,
	sclr => status(2),
	ena => \status[2]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => status(1));

-- Location: LCCOMB_X18_Y12_N10
\input_reg[1]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \input_reg[1]~2_combout\ = (status(2) & (((!\U_DB3|btn_pulse~q\) # (!\Equal0~0_combout\)) # (!\U_BUBBLE|done~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|done~q\,
	datab => status(2),
	datac => \Equal0~0_combout\,
	datad => \U_DB3|btn_pulse~q\,
	combout => \input_reg[1]~2_combout\);

-- Location: LCCOMB_X21_Y12_N12
\status[2]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \status[2]~2_combout\ = (\input_reg[1]~2_combout\) # ((\Equal2~0_combout\ & (status(1) & !\btn3_pulse~combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~0_combout\,
	datab => status(1),
	datac => \input_reg[1]~2_combout\,
	datad => \btn3_pulse~combout\,
	combout => \status[2]~2_combout\);

-- Location: FF_X21_Y12_N13
\status[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \status[2]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => status(2));

-- Location: LCCOMB_X21_Y12_N28
\Equal2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~2_combout\ = (!status(0) & (!status(1) & status(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => status(0),
	datac => status(1),
	datad => status(2),
	combout => \Equal2~2_combout\);

-- Location: FF_X21_Y12_N29
\U_BUBBLE|started\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \Equal2~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|started~q\);

-- Location: LCCOMB_X21_Y12_N30
\U_BUBBLE|idx[1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|idx[1]~4_combout\ = (status(2) & (!status(0) & (!status(1) & \U_BUBBLE|started~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => status(2),
	datab => status(0),
	datac => status(1),
	datad => \U_BUBBLE|started~q\,
	combout => \U_BUBBLE|idx[1]~4_combout\);

-- Location: LCCOMB_X21_Y12_N6
\U_BUBBLE|running~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|running~3_combout\ = (\Equal2~2_combout\ & (((!\U_BUBBLE|pass\(1) & \U_BUBBLE|running~q\)) # (!\U_BUBBLE|started~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|started~q\,
	datab => \U_BUBBLE|pass\(1),
	datac => \U_BUBBLE|running~q\,
	datad => \Equal2~2_combout\,
	combout => \U_BUBBLE|running~3_combout\);

-- Location: FF_X21_Y12_N7
\U_BUBBLE|running\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|running~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|running~q\);

-- Location: LCCOMB_X21_Y12_N24
\U_BUBBLE|running~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|running~2_combout\ = (!\U_BUBBLE|pass\(1) & \U_BUBBLE|running~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUBBLE|pass\(1),
	datad => \U_BUBBLE|running~q\,
	combout => \U_BUBBLE|running~2_combout\);

-- Location: LCCOMB_X21_Y12_N0
\U_BUBBLE|idx[1]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|idx[1]~5_combout\ = (\U_BUBBLE|idx[1]~4_combout\ & (\U_BUBBLE|LessThan1~0_combout\ & ((!\U_BUBBLE|pass\(1)) # (!\U_BUBBLE|pass\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx[1]~4_combout\,
	datab => \U_BUBBLE|pass\(0),
	datac => \U_BUBBLE|pass\(1),
	datad => \U_BUBBLE|LessThan1~0_combout\,
	combout => \U_BUBBLE|idx[1]~5_combout\);

-- Location: LCCOMB_X17_Y13_N10
\U_BUBBLE|idx~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|idx~6_combout\ = (!\U_BUBBLE|idx\(0) & \U_BUBBLE|idx[1]~5_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUBBLE|idx\(0),
	datad => \U_BUBBLE|idx[1]~5_combout\,
	combout => \U_BUBBLE|idx~6_combout\);

-- Location: LCCOMB_X21_Y12_N18
\U_BUBBLE|idx[1]~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|idx[1]~8_combout\ = (((\U_BUBBLE|running~q\ & !\U_BUBBLE|pass\(1))) # (!\Equal2~2_combout\)) # (!\U_BUBBLE|started~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|running~q\,
	datab => \U_BUBBLE|pass\(1),
	datac => \U_BUBBLE|started~q\,
	datad => \Equal2~2_combout\,
	combout => \U_BUBBLE|idx[1]~8_combout\);

-- Location: FF_X17_Y13_N11
\U_BUBBLE|idx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|idx~6_combout\,
	ena => \U_BUBBLE|idx[1]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|idx\(0));

-- Location: LCCOMB_X17_Y13_N8
\U_BUBBLE|idx~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|idx~7_combout\ = (\U_BUBBLE|idx[1]~5_combout\ & (\U_BUBBLE|idx\(0) $ (\U_BUBBLE|idx\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(0),
	datac => \U_BUBBLE|idx\(1),
	datad => \U_BUBBLE|idx[1]~5_combout\,
	combout => \U_BUBBLE|idx~7_combout\);

-- Location: FF_X17_Y13_N9
\U_BUBBLE|idx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|idx~7_combout\,
	ena => \U_BUBBLE|idx[1]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|idx\(1));

-- Location: LCCOMB_X21_Y12_N10
\U_BUBBLE|LessThan1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|LessThan1~0_combout\ = (\U_BUBBLE|idx\(0) & (!\U_BUBBLE|idx\(1) & (\U_BUBBLE|pass\(0) $ (!\U_BUBBLE|pass\(1))))) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|pass\(1) & (\U_BUBBLE|pass\(0))) # (!\U_BUBBLE|pass\(1) & ((!\U_BUBBLE|idx\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(0),
	datab => \U_BUBBLE|pass\(0),
	datac => \U_BUBBLE|pass\(1),
	datad => \U_BUBBLE|idx\(1),
	combout => \U_BUBBLE|LessThan1~0_combout\);

-- Location: LCCOMB_X21_Y12_N14
\U_BUBBLE|pass~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|pass~2_combout\ = (\U_BUBBLE|idx[1]~4_combout\ & (\U_BUBBLE|pass\(0) $ (((\U_BUBBLE|running~2_combout\ & !\U_BUBBLE|LessThan1~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx[1]~4_combout\,
	datab => \U_BUBBLE|running~2_combout\,
	datac => \U_BUBBLE|pass\(0),
	datad => \U_BUBBLE|LessThan1~0_combout\,
	combout => \U_BUBBLE|pass~2_combout\);

-- Location: FF_X21_Y12_N15
\U_BUBBLE|pass[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|pass~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|pass\(0));

-- Location: LCCOMB_X18_Y12_N18
\U_BUBBLE|pass~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|pass~0_combout\ = (\U_BUBBLE|running~q\ & ((\U_BUBBLE|idx\(1)) # (\U_BUBBLE|idx\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|idx\(0),
	datad => \U_BUBBLE|running~q\,
	combout => \U_BUBBLE|pass~0_combout\);

-- Location: LCCOMB_X21_Y12_N8
\U_BUBBLE|pass~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|pass~1_combout\ = (\U_BUBBLE|idx[1]~4_combout\ & ((\U_BUBBLE|pass\(1)) # ((\U_BUBBLE|pass\(0) & \U_BUBBLE|pass~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx[1]~4_combout\,
	datab => \U_BUBBLE|pass\(0),
	datac => \U_BUBBLE|pass\(1),
	datad => \U_BUBBLE|pass~0_combout\,
	combout => \U_BUBBLE|pass~1_combout\);

-- Location: FF_X21_Y12_N9
\U_BUBBLE|pass[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|pass~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|pass\(1));

-- Location: LCCOMB_X21_Y12_N20
\U_BUBBLE|done~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|done~0_combout\ = (\U_BUBBLE|idx[1]~4_combout\ & ((\U_BUBBLE|done~q\) # ((\U_BUBBLE|pass\(1) & \U_BUBBLE|running~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx[1]~4_combout\,
	datab => \U_BUBBLE|done~q\,
	datac => \U_BUBBLE|pass\(1),
	datad => \U_BUBBLE|running~q\,
	combout => \U_BUBBLE|done~0_combout\);

-- Location: LCCOMB_X22_Y12_N12
\U_BUBBLE|done~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|done~feeder_combout\ = \U_BUBBLE|done~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|done~0_combout\,
	combout => \U_BUBBLE|done~feeder_combout\);

-- Location: FF_X22_Y12_N13
\U_BUBBLE|done\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|done~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|done~q\);

-- Location: FF_X22_Y12_N11
sort_done_d : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_BUBBLE|done~q\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sort_done_d~q\);

-- Location: LCCOMB_X22_Y12_N10
save_pulse : cycloneive_lcell_comb
-- Equation(s):
-- \save_pulse~combout\ = (!\sort_done_d~q\ & \U_BUBBLE|done~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \sort_done_d~q\,
	datad => \U_BUBBLE|done~q\,
	combout => \save_pulse~combout\);

-- Location: LCCOMB_X21_Y14_N26
\U_HIST|cnt[1]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|cnt[1]~1_combout\ = \U_HIST|cnt\(1) $ (((\save_pulse~combout\ & (!\U_HIST|cnt\(2) & \U_HIST|cnt\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101001011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \save_pulse~combout\,
	datab => \U_HIST|cnt\(2),
	datac => \U_HIST|cnt\(1),
	datad => \U_HIST|cnt\(0),
	combout => \U_HIST|cnt[1]~1_combout\);

-- Location: FF_X21_Y14_N27
\U_HIST|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|cnt[1]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|cnt\(1));

-- Location: LCCOMB_X21_Y14_N20
\U_HIST|cnt[0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|cnt[0]~2_combout\ = (\U_HIST|cnt\(2) & ((\U_HIST|cnt\(0)) # ((!\U_HIST|cnt\(1) & \save_pulse~combout\)))) # (!\U_HIST|cnt\(2) & ((\U_HIST|cnt\(0) $ (\save_pulse~combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|cnt\(1),
	datab => \U_HIST|cnt\(2),
	datac => \U_HIST|cnt\(0),
	datad => \save_pulse~combout\,
	combout => \U_HIST|cnt[0]~2_combout\);

-- Location: FF_X21_Y14_N21
\U_HIST|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|cnt[0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|cnt\(0));

-- Location: LCCOMB_X21_Y14_N14
\LessThan1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \LessThan1~0_combout\ = (view_idx(1) & (\U_HIST|cnt\(0) & (\U_HIST|cnt\(1) & !view_idx(0)))) # (!view_idx(1) & ((\U_HIST|cnt\(1)) # ((\U_HIST|cnt\(0) & !view_idx(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000011010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => view_idx(1),
	datab => \U_HIST|cnt\(0),
	datac => \U_HIST|cnt\(1),
	datad => view_idx(0),
	combout => \LessThan1~0_combout\);

-- Location: LCCOMB_X21_Y14_N24
\view_idx~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \view_idx~2_combout\ = (!view_idx(0) & ((\LessThan1~0_combout\ & ((\U_HIST|cnt\(2)) # (!view_idx(2)))) # (!\LessThan1~0_combout\ & (\U_HIST|cnt\(2) & !view_idx(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000100000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \LessThan1~0_combout\,
	datab => \U_HIST|cnt\(2),
	datac => view_idx(0),
	datad => view_idx(2),
	combout => \view_idx~2_combout\);

-- Location: FF_X21_Y14_N25
\view_idx[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \view_idx~2_combout\,
	ena => \U_DBM|btn_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => view_idx(0));

-- Location: LCCOMB_X21_Y14_N6
\view_idx~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \view_idx~1_combout\ = (\LessThan1~1_combout\ & (view_idx(0) $ (view_idx(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => view_idx(0),
	datac => view_idx(1),
	datad => \LessThan1~1_combout\,
	combout => \view_idx~1_combout\);

-- Location: FF_X21_Y14_N7
\view_idx[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \view_idx~1_combout\,
	ena => \U_DBM|btn_pulse~q\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => view_idx(1));

-- Location: LCCOMB_X21_Y14_N28
\Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal0~0_combout\ = (!view_idx(1) & (!view_idx(0) & !view_idx(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => view_idx(1),
	datab => view_idx(0),
	datad => view_idx(2),
	combout => \Equal0~0_combout\);

-- Location: LCCOMB_X18_Y12_N24
\input_reg~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \input_reg~0_combout\ = (!status(2) & ((!\U_DB3|btn_pulse~q\) # (!\Equal0~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => status(2),
	datac => \Equal0~0_combout\,
	datad => \U_DB3|btn_pulse~q\,
	combout => \input_reg~0_combout\);

-- Location: LCCOMB_X18_Y12_N22
\input_reg~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \input_reg~4_combout\ = (\input_reg~0_combout\ & (input_reg(1) $ (((\U_DB1|btn_pulse~q\ & \Equal0~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB1|btn_pulse~q\,
	datab => \Equal0~0_combout\,
	datac => input_reg(1),
	datad => \input_reg~0_combout\,
	combout => \input_reg~4_combout\);

-- Location: FF_X18_Y12_N23
\input_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \input_reg~4_combout\,
	ena => \ALT_INV_input_reg[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => input_reg(1));

-- Location: LCCOMB_X13_Y23_N0
\U_DISP|Add1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~0_combout\ = \U_DISP|cnt\(0) $ (VCC)
-- \U_DISP|Add1~1\ = CARRY(\U_DISP|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|cnt\(0),
	datad => VCC,
	combout => \U_DISP|Add1~0_combout\,
	cout => \U_DISP|Add1~1\);

-- Location: FF_X13_Y23_N1
\U_DISP|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(0));

-- Location: LCCOMB_X13_Y23_N2
\U_DISP|Add1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~2_combout\ = (\U_DISP|cnt\(1) & (!\U_DISP|Add1~1\)) # (!\U_DISP|cnt\(1) & ((\U_DISP|Add1~1\) # (GND)))
-- \U_DISP|Add1~3\ = CARRY((!\U_DISP|Add1~1\) # (!\U_DISP|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|cnt\(1),
	datad => VCC,
	cin => \U_DISP|Add1~1\,
	combout => \U_DISP|Add1~2_combout\,
	cout => \U_DISP|Add1~3\);

-- Location: FF_X13_Y23_N3
\U_DISP|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(1));

-- Location: LCCOMB_X13_Y23_N4
\U_DISP|Add1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~4_combout\ = (\U_DISP|cnt\(2) & (\U_DISP|Add1~3\ $ (GND))) # (!\U_DISP|cnt\(2) & (!\U_DISP|Add1~3\ & VCC))
-- \U_DISP|Add1~5\ = CARRY((\U_DISP|cnt\(2) & !\U_DISP|Add1~3\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|cnt\(2),
	datad => VCC,
	cin => \U_DISP|Add1~3\,
	combout => \U_DISP|Add1~4_combout\,
	cout => \U_DISP|Add1~5\);

-- Location: FF_X13_Y23_N5
\U_DISP|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(2));

-- Location: LCCOMB_X13_Y23_N6
\U_DISP|Add1~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~6_combout\ = (\U_DISP|cnt\(3) & (!\U_DISP|Add1~5\)) # (!\U_DISP|cnt\(3) & ((\U_DISP|Add1~5\) # (GND)))
-- \U_DISP|Add1~7\ = CARRY((!\U_DISP|Add1~5\) # (!\U_DISP|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(3),
	datad => VCC,
	cin => \U_DISP|Add1~5\,
	combout => \U_DISP|Add1~6_combout\,
	cout => \U_DISP|Add1~7\);

-- Location: LCCOMB_X13_Y23_N26
\U_DISP|cnt~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|cnt~0_combout\ = (\U_DISP|Add1~6_combout\ & !\U_DISP|Equal0~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Add1~6_combout\,
	datad => \U_DISP|Equal0~3_combout\,
	combout => \U_DISP|cnt~0_combout\);

-- Location: FF_X13_Y23_N27
\U_DISP|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|cnt~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(3));

-- Location: LCCOMB_X13_Y23_N8
\U_DISP|Add1~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~8_combout\ = (\U_DISP|cnt\(4) & (\U_DISP|Add1~7\ $ (GND))) # (!\U_DISP|cnt\(4) & (!\U_DISP|Add1~7\ & VCC))
-- \U_DISP|Add1~9\ = CARRY((\U_DISP|cnt\(4) & !\U_DISP|Add1~7\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|cnt\(4),
	datad => VCC,
	cin => \U_DISP|Add1~7\,
	combout => \U_DISP|Add1~8_combout\,
	cout => \U_DISP|Add1~9\);

-- Location: FF_X13_Y23_N9
\U_DISP|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(4));

-- Location: LCCOMB_X13_Y23_N10
\U_DISP|Add1~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~10_combout\ = (\U_DISP|cnt\(5) & (!\U_DISP|Add1~9\)) # (!\U_DISP|cnt\(5) & ((\U_DISP|Add1~9\) # (GND)))
-- \U_DISP|Add1~11\ = CARRY((!\U_DISP|Add1~9\) # (!\U_DISP|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(5),
	datad => VCC,
	cin => \U_DISP|Add1~9\,
	combout => \U_DISP|Add1~10_combout\,
	cout => \U_DISP|Add1~11\);

-- Location: FF_X13_Y23_N11
\U_DISP|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(5));

-- Location: LCCOMB_X13_Y23_N12
\U_DISP|Add1~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~12_combout\ = (\U_DISP|cnt\(6) & (\U_DISP|Add1~11\ $ (GND))) # (!\U_DISP|cnt\(6) & (!\U_DISP|Add1~11\ & VCC))
-- \U_DISP|Add1~13\ = CARRY((\U_DISP|cnt\(6) & !\U_DISP|Add1~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(6),
	datad => VCC,
	cin => \U_DISP|Add1~11\,
	combout => \U_DISP|Add1~12_combout\,
	cout => \U_DISP|Add1~13\);

-- Location: FF_X13_Y23_N13
\U_DISP|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(6));

-- Location: LCCOMB_X13_Y23_N14
\U_DISP|Add1~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~14_combout\ = (\U_DISP|cnt\(7) & (!\U_DISP|Add1~13\)) # (!\U_DISP|cnt\(7) & ((\U_DISP|Add1~13\) # (GND)))
-- \U_DISP|Add1~15\ = CARRY((!\U_DISP|Add1~13\) # (!\U_DISP|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(7),
	datad => VCC,
	cin => \U_DISP|Add1~13\,
	combout => \U_DISP|Add1~14_combout\,
	cout => \U_DISP|Add1~15\);

-- Location: LCCOMB_X14_Y23_N30
\U_DISP|cnt~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|cnt~1_combout\ = (\U_DISP|Add1~14_combout\ & !\U_DISP|Equal0~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Add1~14_combout\,
	datad => \U_DISP|Equal0~3_combout\,
	combout => \U_DISP|cnt~1_combout\);

-- Location: FF_X14_Y23_N31
\U_DISP|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|cnt~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(7));

-- Location: LCCOMB_X13_Y23_N16
\U_DISP|Add1~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~16_combout\ = (\U_DISP|cnt\(8) & (\U_DISP|Add1~15\ $ (GND))) # (!\U_DISP|cnt\(8) & (!\U_DISP|Add1~15\ & VCC))
-- \U_DISP|Add1~17\ = CARRY((\U_DISP|cnt\(8) & !\U_DISP|Add1~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|cnt\(8),
	datad => VCC,
	cin => \U_DISP|Add1~15\,
	combout => \U_DISP|Add1~16_combout\,
	cout => \U_DISP|Add1~17\);

-- Location: LCCOMB_X13_Y23_N28
\U_DISP|cnt~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|cnt~3_combout\ = (\U_DISP|Add1~16_combout\ & !\U_DISP|Equal0~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Add1~16_combout\,
	datad => \U_DISP|Equal0~3_combout\,
	combout => \U_DISP|cnt~3_combout\);

-- Location: FF_X13_Y23_N29
\U_DISP|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|cnt~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(8));

-- Location: LCCOMB_X13_Y23_N18
\U_DISP|Add1~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~18_combout\ = (\U_DISP|cnt\(9) & (!\U_DISP|Add1~17\)) # (!\U_DISP|cnt\(9) & ((\U_DISP|Add1~17\) # (GND)))
-- \U_DISP|Add1~19\ = CARRY((!\U_DISP|Add1~17\) # (!\U_DISP|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(9),
	datad => VCC,
	cin => \U_DISP|Add1~17\,
	combout => \U_DISP|Add1~18_combout\,
	cout => \U_DISP|Add1~19\);

-- Location: LCCOMB_X13_Y23_N30
\U_DISP|cnt~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|cnt~4_combout\ = (\U_DISP|Add1~18_combout\ & !\U_DISP|Equal0~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Add1~18_combout\,
	datad => \U_DISP|Equal0~3_combout\,
	combout => \U_DISP|cnt~4_combout\);

-- Location: FF_X13_Y23_N31
\U_DISP|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|cnt~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(9));

-- Location: LCCOMB_X13_Y23_N20
\U_DISP|Add1~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~20_combout\ = (\U_DISP|cnt\(10) & (\U_DISP|Add1~19\ $ (GND))) # (!\U_DISP|cnt\(10) & (!\U_DISP|Add1~19\ & VCC))
-- \U_DISP|Add1~21\ = CARRY((\U_DISP|cnt\(10) & !\U_DISP|Add1~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|cnt\(10),
	datad => VCC,
	cin => \U_DISP|Add1~19\,
	combout => \U_DISP|Add1~20_combout\,
	cout => \U_DISP|Add1~21\);

-- Location: FF_X13_Y23_N21
\U_DISP|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(10));

-- Location: LCCOMB_X13_Y23_N22
\U_DISP|Add1~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~22_combout\ = (\U_DISP|cnt\(11) & (!\U_DISP|Add1~21\)) # (!\U_DISP|cnt\(11) & ((\U_DISP|Add1~21\) # (GND)))
-- \U_DISP|Add1~23\ = CARRY((!\U_DISP|Add1~21\) # (!\U_DISP|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(11),
	datad => VCC,
	cin => \U_DISP|Add1~21\,
	combout => \U_DISP|Add1~22_combout\,
	cout => \U_DISP|Add1~23\);

-- Location: FF_X13_Y23_N23
\U_DISP|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|Add1~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(11));

-- Location: LCCOMB_X13_Y23_N24
\U_DISP|Add1~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Add1~24_combout\ = \U_DISP|Add1~23\ $ (!\U_DISP|cnt\(12))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \U_DISP|cnt\(12),
	cin => \U_DISP|Add1~23\,
	combout => \U_DISP|Add1~24_combout\);

-- Location: LCCOMB_X14_Y23_N18
\U_DISP|cnt~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|cnt~2_combout\ = (!\U_DISP|Equal0~3_combout\ & \U_DISP|Add1~24_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Equal0~3_combout\,
	datad => \U_DISP|Add1~24_combout\,
	combout => \U_DISP|cnt~2_combout\);

-- Location: FF_X14_Y23_N19
\U_DISP|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|cnt~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|cnt\(12));

-- Location: LCCOMB_X14_Y23_N24
\U_DISP|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Equal0~0_combout\ = (!\U_DISP|cnt\(3) & (\U_DISP|cnt\(2) & (\U_DISP|cnt\(0) & \U_DISP|cnt\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(3),
	datab => \U_DISP|cnt\(2),
	datac => \U_DISP|cnt\(0),
	datad => \U_DISP|cnt\(1),
	combout => \U_DISP|Equal0~0_combout\);

-- Location: LCCOMB_X14_Y23_N4
\U_DISP|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Equal0~1_combout\ = (!\U_DISP|cnt\(4) & (!\U_DISP|cnt\(6) & (\U_DISP|cnt\(7) & !\U_DISP|cnt\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(4),
	datab => \U_DISP|cnt\(6),
	datac => \U_DISP|cnt\(7),
	datad => \U_DISP|cnt\(5),
	combout => \U_DISP|Equal0~1_combout\);

-- Location: LCCOMB_X14_Y23_N28
\U_DISP|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Equal0~2_combout\ = (!\U_DISP|cnt\(10) & (!\U_DISP|cnt\(11) & (\U_DISP|cnt\(8) & \U_DISP|cnt\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(10),
	datab => \U_DISP|cnt\(11),
	datac => \U_DISP|cnt\(8),
	datad => \U_DISP|cnt\(9),
	combout => \U_DISP|Equal0~2_combout\);

-- Location: LCCOMB_X14_Y23_N6
\U_DISP|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Equal0~3_combout\ = (\U_DISP|cnt\(12) & (\U_DISP|Equal0~0_combout\ & (\U_DISP|Equal0~1_combout\ & \U_DISP|Equal0~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|cnt\(12),
	datab => \U_DISP|Equal0~0_combout\,
	datac => \U_DISP|Equal0~1_combout\,
	datad => \U_DISP|Equal0~2_combout\,
	combout => \U_DISP|Equal0~3_combout\);

-- Location: LCCOMB_X14_Y23_N22
\U_DISP|sel[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|sel[0]~1_combout\ = \U_DISP|sel\(0) $ (\U_DISP|Equal0~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DISP|sel\(0),
	datad => \U_DISP|Equal0~3_combout\,
	combout => \U_DISP|sel[0]~1_combout\);

-- Location: FF_X14_Y23_N23
\U_DISP|sel[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|sel[0]~1_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|sel\(0));

-- Location: LCCOMB_X17_Y12_N10
\Equal2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \Equal2~1_combout\ = (!status(0) & !status(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => status(0),
	datad => status(2),
	combout => \Equal2~1_combout\);

-- Location: LCCOMB_X14_Y23_N12
\U_DISP|sel[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|sel[1]~0_combout\ = \U_DISP|sel\(1) $ (((\U_DISP|sel\(0) & \U_DISP|Equal0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(0),
	datac => \U_DISP|sel\(1),
	datad => \U_DISP|Equal0~3_combout\,
	combout => \U_DISP|sel[1]~0_combout\);

-- Location: FF_X14_Y23_N13
\U_DISP|sel[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DISP|sel[1]~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DISP|sel\(1));

-- Location: LCCOMB_X17_Y12_N0
\U_DISP|Mux2~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~5_combout\ = (\U_DISP|sel\(0) & (((\U_DISP|sel\(1))))) # (!\U_DISP|sel\(0) & (\Equal2~1_combout\ & (status(1) $ (!\U_DISP|sel\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100000000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~1_combout\,
	datab => status(1),
	datac => \U_DISP|sel\(0),
	datad => \U_DISP|sel\(1),
	combout => \U_DISP|Mux2~5_combout\);

-- Location: LCCOMB_X17_Y12_N30
\U_DISP|Mux2~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~6_combout\ = (\U_DISP|sel\(0) & (\Equal2~0_combout\ & (\U_DISP|Mux2~5_combout\ $ (!status(1))))) # (!\U_DISP|sel\(0) & (\U_DISP|Mux2~5_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011001000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(0),
	datab => \U_DISP|Mux2~5_combout\,
	datac => status(1),
	datad => \Equal2~0_combout\,
	combout => \U_DISP|Mux2~6_combout\);

-- Location: LCCOMB_X18_Y12_N28
\data_mem~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem~7_combout\ = (!status(2) & (input_reg(1) $ (((\Equal0~0_combout\ & \U_DB1|btn_pulse~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => input_reg(1),
	datab => status(2),
	datac => \Equal0~0_combout\,
	datad => \U_DB1|btn_pulse~q\,
	combout => \data_mem~7_combout\);

-- Location: LCCOMB_X17_Y12_N20
\data_mem[2][0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[2][0]~1_combout\ = (status(2) & \U_BUBBLE|done~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => status(2),
	datad => \U_BUBBLE|done~q\,
	combout => \data_mem[2][0]~1_combout\);

-- Location: LCCOMB_X18_Y12_N20
\data_mem[3][0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[3][0]~5_combout\ = (!\btn3_pulse~combout\ & ((\data_mem[2][0]~1_combout\) # ((\Equal2~0_combout\ & status(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~0_combout\,
	datab => status(1),
	datac => \btn3_pulse~combout\,
	datad => \data_mem[2][0]~1_combout\,
	combout => \data_mem[3][0]~5_combout\);

-- Location: FF_X18_Y12_N29
\data_mem[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem~7_combout\,
	ena => \data_mem[3][0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[3][1]~q\);

-- Location: LCCOMB_X18_Y13_N20
\U_BUBBLE|arr~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~18_combout\ = (\U_BUBBLE|started~q\ & (\U_BUBBLE|Mux0~1_combout\)) # (!\U_BUBBLE|started~q\ & ((\data_mem[3][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Mux0~1_combout\,
	datac => \U_BUBBLE|started~q\,
	datad => \data_mem[3][1]~q\,
	combout => \U_BUBBLE|arr~18_combout\);

-- Location: LCCOMB_X18_Y13_N4
\U_BUBBLE|arr[3][0]~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[3][0]~9_combout\ = (\U_BUBBLE|idx\(1) & !\U_BUBBLE|idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|idx\(0),
	combout => \U_BUBBLE|arr[3][0]~9_combout\);

-- Location: IOIBUF_X34_Y12_N8
\btn_2~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_btn_2,
	o => \btn_2~input_o\);

-- Location: LCCOMB_X30_Y12_N16
\U_DB2|sync1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|sync1~0_combout\ = !\btn_2~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \btn_2~input_o\,
	combout => \U_DB2|sync1~0_combout\);

-- Location: FF_X30_Y12_N17
\U_DB2|sync1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|sync1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|sync1~q\);

-- Location: LCCOMB_X22_Y14_N12
\U_DB2|sync2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|sync2~feeder_combout\ = \U_DB2|sync1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DB2|sync1~q\,
	combout => \U_DB2|sync2~feeder_combout\);

-- Location: FF_X22_Y14_N13
\U_DB2|sync2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|sync2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|sync2~q\);

-- Location: LCCOMB_X23_Y14_N0
\U_DB2|cnt[0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[0]~16_combout\ = \U_DB2|cnt\(0) $ (VCC)
-- \U_DB2|cnt[0]~17\ = CARRY(\U_DB2|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(0),
	datad => VCC,
	combout => \U_DB2|cnt[0]~16_combout\,
	cout => \U_DB2|cnt[0]~17\);

-- Location: LCCOMB_X22_Y14_N6
\U_DB2|cnt[11]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[11]~18_combout\ = (\U_DB2|sync2~q\ $ (!\U_DB2|btn_stable~q\)) # (!\U_DB2|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|sync2~q\,
	datab => \U_DB2|btn_stable~q\,
	datad => \U_DB2|Equal0~4_combout\,
	combout => \U_DB2|cnt[11]~18_combout\);

-- Location: FF_X23_Y14_N1
\U_DB2|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[0]~16_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(0));

-- Location: LCCOMB_X23_Y14_N2
\U_DB2|cnt[1]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[1]~19_combout\ = (\U_DB2|cnt\(1) & (!\U_DB2|cnt[0]~17\)) # (!\U_DB2|cnt\(1) & ((\U_DB2|cnt[0]~17\) # (GND)))
-- \U_DB2|cnt[1]~20\ = CARRY((!\U_DB2|cnt[0]~17\) # (!\U_DB2|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(1),
	datad => VCC,
	cin => \U_DB2|cnt[0]~17\,
	combout => \U_DB2|cnt[1]~19_combout\,
	cout => \U_DB2|cnt[1]~20\);

-- Location: FF_X23_Y14_N3
\U_DB2|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[1]~19_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(1));

-- Location: LCCOMB_X23_Y14_N4
\U_DB2|cnt[2]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[2]~21_combout\ = (\U_DB2|cnt\(2) & (\U_DB2|cnt[1]~20\ $ (GND))) # (!\U_DB2|cnt\(2) & (!\U_DB2|cnt[1]~20\ & VCC))
-- \U_DB2|cnt[2]~22\ = CARRY((\U_DB2|cnt\(2) & !\U_DB2|cnt[1]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(2),
	datad => VCC,
	cin => \U_DB2|cnt[1]~20\,
	combout => \U_DB2|cnt[2]~21_combout\,
	cout => \U_DB2|cnt[2]~22\);

-- Location: FF_X23_Y14_N5
\U_DB2|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[2]~21_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(2));

-- Location: LCCOMB_X23_Y14_N6
\U_DB2|cnt[3]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[3]~23_combout\ = (\U_DB2|cnt\(3) & (!\U_DB2|cnt[2]~22\)) # (!\U_DB2|cnt\(3) & ((\U_DB2|cnt[2]~22\) # (GND)))
-- \U_DB2|cnt[3]~24\ = CARRY((!\U_DB2|cnt[2]~22\) # (!\U_DB2|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(3),
	datad => VCC,
	cin => \U_DB2|cnt[2]~22\,
	combout => \U_DB2|cnt[3]~23_combout\,
	cout => \U_DB2|cnt[3]~24\);

-- Location: FF_X23_Y14_N7
\U_DB2|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[3]~23_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(3));

-- Location: LCCOMB_X22_Y14_N22
\U_DB2|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|Equal0~0_combout\ = (\U_DB2|cnt\(2)) # ((\U_DB2|cnt\(3)) # ((\U_DB2|cnt\(0)) # (\U_DB2|cnt\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(2),
	datab => \U_DB2|cnt\(3),
	datac => \U_DB2|cnt\(0),
	datad => \U_DB2|cnt\(1),
	combout => \U_DB2|Equal0~0_combout\);

-- Location: LCCOMB_X23_Y14_N8
\U_DB2|cnt[4]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[4]~25_combout\ = (\U_DB2|cnt\(4) & (\U_DB2|cnt[3]~24\ $ (GND))) # (!\U_DB2|cnt\(4) & (!\U_DB2|cnt[3]~24\ & VCC))
-- \U_DB2|cnt[4]~26\ = CARRY((\U_DB2|cnt\(4) & !\U_DB2|cnt[3]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(4),
	datad => VCC,
	cin => \U_DB2|cnt[3]~24\,
	combout => \U_DB2|cnt[4]~25_combout\,
	cout => \U_DB2|cnt[4]~26\);

-- Location: FF_X23_Y14_N9
\U_DB2|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[4]~25_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(4));

-- Location: LCCOMB_X23_Y14_N10
\U_DB2|cnt[5]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[5]~27_combout\ = (\U_DB2|cnt\(5) & (!\U_DB2|cnt[4]~26\)) # (!\U_DB2|cnt\(5) & ((\U_DB2|cnt[4]~26\) # (GND)))
-- \U_DB2|cnt[5]~28\ = CARRY((!\U_DB2|cnt[4]~26\) # (!\U_DB2|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(5),
	datad => VCC,
	cin => \U_DB2|cnt[4]~26\,
	combout => \U_DB2|cnt[5]~27_combout\,
	cout => \U_DB2|cnt[5]~28\);

-- Location: FF_X23_Y14_N11
\U_DB2|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[5]~27_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(5));

-- Location: LCCOMB_X23_Y14_N12
\U_DB2|cnt[6]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[6]~29_combout\ = (\U_DB2|cnt\(6) & (\U_DB2|cnt[5]~28\ $ (GND))) # (!\U_DB2|cnt\(6) & (!\U_DB2|cnt[5]~28\ & VCC))
-- \U_DB2|cnt[6]~30\ = CARRY((\U_DB2|cnt\(6) & !\U_DB2|cnt[5]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(6),
	datad => VCC,
	cin => \U_DB2|cnt[5]~28\,
	combout => \U_DB2|cnt[6]~29_combout\,
	cout => \U_DB2|cnt[6]~30\);

-- Location: FF_X23_Y14_N13
\U_DB2|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[6]~29_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(6));

-- Location: LCCOMB_X23_Y14_N14
\U_DB2|cnt[7]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[7]~31_combout\ = (\U_DB2|cnt\(7) & (!\U_DB2|cnt[6]~30\)) # (!\U_DB2|cnt\(7) & ((\U_DB2|cnt[6]~30\) # (GND)))
-- \U_DB2|cnt[7]~32\ = CARRY((!\U_DB2|cnt[6]~30\) # (!\U_DB2|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(7),
	datad => VCC,
	cin => \U_DB2|cnt[6]~30\,
	combout => \U_DB2|cnt[7]~31_combout\,
	cout => \U_DB2|cnt[7]~32\);

-- Location: FF_X23_Y14_N15
\U_DB2|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[7]~31_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(7));

-- Location: LCCOMB_X22_Y14_N20
\U_DB2|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|Equal0~1_combout\ = (\U_DB2|cnt\(7)) # ((\U_DB2|cnt\(5)) # ((!\U_DB2|cnt\(6)) # (!\U_DB2|cnt\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(7),
	datab => \U_DB2|cnt\(5),
	datac => \U_DB2|cnt\(4),
	datad => \U_DB2|cnt\(6),
	combout => \U_DB2|Equal0~1_combout\);

-- Location: LCCOMB_X23_Y14_N16
\U_DB2|cnt[8]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[8]~33_combout\ = (\U_DB2|cnt\(8) & (\U_DB2|cnt[7]~32\ $ (GND))) # (!\U_DB2|cnt\(8) & (!\U_DB2|cnt[7]~32\ & VCC))
-- \U_DB2|cnt[8]~34\ = CARRY((\U_DB2|cnt\(8) & !\U_DB2|cnt[7]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(8),
	datad => VCC,
	cin => \U_DB2|cnt[7]~32\,
	combout => \U_DB2|cnt[8]~33_combout\,
	cout => \U_DB2|cnt[8]~34\);

-- Location: FF_X23_Y14_N17
\U_DB2|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[8]~33_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(8));

-- Location: LCCOMB_X23_Y14_N18
\U_DB2|cnt[9]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[9]~35_combout\ = (\U_DB2|cnt\(9) & (!\U_DB2|cnt[8]~34\)) # (!\U_DB2|cnt\(9) & ((\U_DB2|cnt[8]~34\) # (GND)))
-- \U_DB2|cnt[9]~36\ = CARRY((!\U_DB2|cnt[8]~34\) # (!\U_DB2|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(9),
	datad => VCC,
	cin => \U_DB2|cnt[8]~34\,
	combout => \U_DB2|cnt[9]~35_combout\,
	cout => \U_DB2|cnt[9]~36\);

-- Location: FF_X23_Y14_N19
\U_DB2|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[9]~35_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(9));

-- Location: LCCOMB_X23_Y14_N20
\U_DB2|cnt[10]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[10]~37_combout\ = (\U_DB2|cnt\(10) & (\U_DB2|cnt[9]~36\ $ (GND))) # (!\U_DB2|cnt\(10) & (!\U_DB2|cnt[9]~36\ & VCC))
-- \U_DB2|cnt[10]~38\ = CARRY((\U_DB2|cnt\(10) & !\U_DB2|cnt[9]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(10),
	datad => VCC,
	cin => \U_DB2|cnt[9]~36\,
	combout => \U_DB2|cnt[10]~37_combout\,
	cout => \U_DB2|cnt[10]~38\);

-- Location: FF_X23_Y14_N21
\U_DB2|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[10]~37_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(10));

-- Location: LCCOMB_X23_Y14_N22
\U_DB2|cnt[11]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[11]~39_combout\ = (\U_DB2|cnt\(11) & (!\U_DB2|cnt[10]~38\)) # (!\U_DB2|cnt\(11) & ((\U_DB2|cnt[10]~38\) # (GND)))
-- \U_DB2|cnt[11]~40\ = CARRY((!\U_DB2|cnt[10]~38\) # (!\U_DB2|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(11),
	datad => VCC,
	cin => \U_DB2|cnt[10]~38\,
	combout => \U_DB2|cnt[11]~39_combout\,
	cout => \U_DB2|cnt[11]~40\);

-- Location: FF_X23_Y14_N23
\U_DB2|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[11]~39_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(11));

-- Location: LCCOMB_X22_Y14_N14
\U_DB2|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|Equal0~2_combout\ = (\U_DB2|cnt\(10)) # (((\U_DB2|cnt\(11)) # (!\U_DB2|cnt\(8))) # (!\U_DB2|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(10),
	datab => \U_DB2|cnt\(9),
	datac => \U_DB2|cnt\(11),
	datad => \U_DB2|cnt\(8),
	combout => \U_DB2|Equal0~2_combout\);

-- Location: LCCOMB_X23_Y14_N24
\U_DB2|cnt[12]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[12]~41_combout\ = (\U_DB2|cnt\(12) & (\U_DB2|cnt[11]~40\ $ (GND))) # (!\U_DB2|cnt\(12) & (!\U_DB2|cnt[11]~40\ & VCC))
-- \U_DB2|cnt[12]~42\ = CARRY((\U_DB2|cnt\(12) & !\U_DB2|cnt[11]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(12),
	datad => VCC,
	cin => \U_DB2|cnt[11]~40\,
	combout => \U_DB2|cnt[12]~41_combout\,
	cout => \U_DB2|cnt[12]~42\);

-- Location: FF_X23_Y14_N25
\U_DB2|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[12]~41_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(12));

-- Location: LCCOMB_X23_Y14_N26
\U_DB2|cnt[13]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[13]~43_combout\ = (\U_DB2|cnt\(13) & (!\U_DB2|cnt[12]~42\)) # (!\U_DB2|cnt\(13) & ((\U_DB2|cnt[12]~42\) # (GND)))
-- \U_DB2|cnt[13]~44\ = CARRY((!\U_DB2|cnt[12]~42\) # (!\U_DB2|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(13),
	datad => VCC,
	cin => \U_DB2|cnt[12]~42\,
	combout => \U_DB2|cnt[13]~43_combout\,
	cout => \U_DB2|cnt[13]~44\);

-- Location: FF_X23_Y14_N27
\U_DB2|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[13]~43_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(13));

-- Location: LCCOMB_X23_Y14_N28
\U_DB2|cnt[14]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[14]~45_combout\ = (\U_DB2|cnt\(14) & (\U_DB2|cnt[13]~44\ $ (GND))) # (!\U_DB2|cnt\(14) & (!\U_DB2|cnt[13]~44\ & VCC))
-- \U_DB2|cnt[14]~46\ = CARRY((\U_DB2|cnt\(14) & !\U_DB2|cnt[13]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|cnt\(14),
	datad => VCC,
	cin => \U_DB2|cnt[13]~44\,
	combout => \U_DB2|cnt[14]~45_combout\,
	cout => \U_DB2|cnt[14]~46\);

-- Location: FF_X23_Y14_N29
\U_DB2|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[14]~45_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(14));

-- Location: LCCOMB_X23_Y14_N30
\U_DB2|cnt[15]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|cnt[15]~47_combout\ = \U_DB2|cnt\(15) $ (\U_DB2|cnt[14]~46\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(15),
	cin => \U_DB2|cnt[14]~46\,
	combout => \U_DB2|cnt[15]~47_combout\);

-- Location: FF_X23_Y14_N31
\U_DB2|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|cnt[15]~47_combout\,
	sclr => \U_DB2|cnt[11]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|cnt\(15));

-- Location: LCCOMB_X22_Y14_N0
\U_DB2|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|Equal0~3_combout\ = (((\U_DB2|cnt\(13)) # (\U_DB2|cnt\(12))) # (!\U_DB2|cnt\(14))) # (!\U_DB2|cnt\(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|cnt\(15),
	datab => \U_DB2|cnt\(14),
	datac => \U_DB2|cnt\(13),
	datad => \U_DB2|cnt\(12),
	combout => \U_DB2|Equal0~3_combout\);

-- Location: LCCOMB_X22_Y14_N10
\U_DB2|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|Equal0~4_combout\ = (\U_DB2|Equal0~0_combout\) # ((\U_DB2|Equal0~1_combout\) # ((\U_DB2|Equal0~2_combout\) # (\U_DB2|Equal0~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|Equal0~0_combout\,
	datab => \U_DB2|Equal0~1_combout\,
	datac => \U_DB2|Equal0~2_combout\,
	datad => \U_DB2|Equal0~3_combout\,
	combout => \U_DB2|Equal0~4_combout\);

-- Location: LCCOMB_X22_Y14_N2
\U_DB2|btn_stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|btn_stable~0_combout\ = (\U_DB2|Equal0~4_combout\ & ((\U_DB2|btn_stable~q\))) # (!\U_DB2|Equal0~4_combout\ & (\U_DB2|sync2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB2|sync2~q\,
	datac => \U_DB2|btn_stable~q\,
	datad => \U_DB2|Equal0~4_combout\,
	combout => \U_DB2|btn_stable~0_combout\);

-- Location: FF_X22_Y14_N3
\U_DB2|btn_stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|btn_stable~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|btn_stable~q\);

-- Location: LCCOMB_X22_Y14_N24
\U_DB2|btn_prev~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|btn_prev~feeder_combout\ = \U_DB2|btn_stable~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_DB2|btn_stable~q\,
	combout => \U_DB2|btn_prev~feeder_combout\);

-- Location: FF_X22_Y14_N25
\U_DB2|btn_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|btn_prev~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|btn_prev~q\);

-- Location: LCCOMB_X22_Y14_N8
\U_DB2|process_2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB2|process_2~0_combout\ = (!\U_DB2|btn_prev~q\ & \U_DB2|btn_stable~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB2|btn_prev~q\,
	datad => \U_DB2|btn_stable~q\,
	combout => \U_DB2|process_2~0_combout\);

-- Location: FF_X22_Y14_N9
\U_DB2|btn_pulse\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB2|process_2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB2|btn_pulse~q\);

-- Location: LCCOMB_X18_Y12_N8
\input_reg~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \input_reg~3_combout\ = (\input_reg~0_combout\ & (input_reg(2) $ (((\Equal0~0_combout\ & \U_DB2|btn_pulse~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \U_DB2|btn_pulse~q\,
	datac => input_reg(2),
	datad => \input_reg~0_combout\,
	combout => \input_reg~3_combout\);

-- Location: FF_X18_Y12_N9
\input_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \input_reg~3_combout\,
	ena => \ALT_INV_input_reg[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => input_reg(2));

-- Location: LCCOMB_X18_Y12_N30
\data_mem~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem~6_combout\ = (!status(2) & (input_reg(2) $ (((\Equal0~0_combout\ & \U_DB2|btn_pulse~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => input_reg(2),
	datab => status(2),
	datac => \Equal0~0_combout\,
	datad => \U_DB2|btn_pulse~q\,
	combout => \data_mem~6_combout\);

-- Location: FF_X18_Y12_N31
\data_mem[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem~6_combout\,
	ena => \data_mem[3][0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[3][2]~q\);

-- Location: LCCOMB_X18_Y13_N30
\U_BUBBLE|arr~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~14_combout\ = (\U_BUBBLE|started~q\ & ((\U_BUBBLE|Mux5~1_combout\))) # (!\U_BUBBLE|started~q\ & (\data_mem[3][2]~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_BUBBLE|started~q\,
	datac => \data_mem[3][2]~q\,
	datad => \U_BUBBLE|Mux5~1_combout\,
	combout => \U_BUBBLE|arr~14_combout\);

-- Location: FF_X18_Y13_N31
\U_BUBBLE|arr[3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr~14_combout\,
	ena => \U_BUBBLE|arr[3][0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[3][2]~q\);

-- Location: LCCOMB_X16_Y13_N4
\U_BUBBLE|Add0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Add0~0_combout\ = \U_BUBBLE|idx\(1) $ (\U_BUBBLE|idx\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|idx\(0),
	combout => \U_BUBBLE|Add0~0_combout\);

-- Location: LCCOMB_X16_Y13_N20
\U_BUBBLE|arr~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~11_combout\ = (\U_BUBBLE|idx\(1) & (\U_BUBBLE|Mux4~1_combout\)) # (!\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux4~1_combout\)) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux5~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(1),
	datab => \U_BUBBLE|Mux4~1_combout\,
	datac => \U_BUBBLE|idx\(0),
	datad => \U_BUBBLE|Mux5~1_combout\,
	combout => \U_BUBBLE|arr~11_combout\);

-- Location: LCCOMB_X16_Y13_N26
\U_BUBBLE|arr[1][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[1][2]~feeder_combout\ = \U_BUBBLE|arr~11_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~11_combout\,
	combout => \U_BUBBLE|arr[1][2]~feeder_combout\);

-- Location: LCCOMB_X17_Y12_N22
\data_mem[1][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[1][2]~feeder_combout\ = \data_mem~6_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \data_mem~6_combout\,
	combout => \data_mem[1][2]~feeder_combout\);

-- Location: LCCOMB_X17_Y12_N4
\data_mem[1][0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[1][0]~3_combout\ = (!\btn3_pulse~combout\ & ((\data_mem[2][0]~1_combout\) # ((\Equal2~0_combout\ & !status(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~0_combout\,
	datab => status(1),
	datac => \btn3_pulse~combout\,
	datad => \data_mem[2][0]~1_combout\,
	combout => \data_mem[1][0]~3_combout\);

-- Location: FF_X17_Y12_N23
\data_mem[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[1][2]~feeder_combout\,
	ena => \data_mem[1][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[1][2]~q\);

-- Location: LCCOMB_X16_Y13_N22
\U_BUBBLE|arr[1][0]~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[1][0]~5_combout\ = (\Equal2~2_combout\ & (((!\U_BUBBLE|idx\(1) & \U_BUBBLE|arr[0][0]~2_combout\)) # (!\U_BUBBLE|started~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111000001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|started~q\,
	datab => \U_BUBBLE|idx\(1),
	datac => \Equal2~2_combout\,
	datad => \U_BUBBLE|arr[0][0]~2_combout\,
	combout => \U_BUBBLE|arr[1][0]~5_combout\);

-- Location: FF_X16_Y13_N27
\U_BUBBLE|arr[1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[1][2]~feeder_combout\,
	asdata => \data_mem[1][2]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[1][0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[1][2]~q\);

-- Location: LCCOMB_X16_Y13_N8
\U_BUBBLE|arr~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~13_combout\ = (\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux5~1_combout\)) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux4~1_combout\))))) # (!\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux4~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Mux5~1_combout\,
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|idx\(0),
	datad => \U_BUBBLE|Mux4~1_combout\,
	combout => \U_BUBBLE|arr~13_combout\);

-- Location: LCCOMB_X18_Y13_N22
\U_BUBBLE|arr[0][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[0][2]~feeder_combout\ = \U_BUBBLE|arr~13_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~13_combout\,
	combout => \U_BUBBLE|arr[0][2]~feeder_combout\);

-- Location: LCCOMB_X16_Y12_N26
\data_mem[0][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[0][2]~feeder_combout\ = \data_mem~6_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \data_mem~6_combout\,
	combout => \data_mem[0][2]~feeder_combout\);

-- Location: LCCOMB_X16_Y12_N2
\data_mem[0][1]~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[0][1]~4_combout\ = (!\btn3_pulse~combout\ & ((\data_mem[2][0]~1_combout\) # ((!status(1) & \Equal2~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_mem[2][0]~1_combout\,
	datab => status(1),
	datac => \Equal2~1_combout\,
	datad => \btn3_pulse~combout\,
	combout => \data_mem[0][1]~4_combout\);

-- Location: FF_X16_Y12_N27
\data_mem[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[0][2]~feeder_combout\,
	ena => \data_mem[0][1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[0][2]~q\);

-- Location: LCCOMB_X18_Y13_N10
\U_BUBBLE|arr[0][0]~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[0][0]~7_combout\ = (\Equal2~2_combout\ & (((!\U_BUBBLE|Add0~0_combout\ & \U_BUBBLE|arr[0][0]~2_combout\)) # (!\U_BUBBLE|started~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Add0~0_combout\,
	datab => \Equal2~2_combout\,
	datac => \U_BUBBLE|started~q\,
	datad => \U_BUBBLE|arr[0][0]~2_combout\,
	combout => \U_BUBBLE|arr[0][0]~7_combout\);

-- Location: FF_X18_Y13_N23
\U_BUBBLE|arr[0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[0][2]~feeder_combout\,
	asdata => \data_mem[0][2]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[0][0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[0][2]~q\);

-- Location: LCCOMB_X16_Y13_N18
\U_BUBBLE|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux4~0_combout\ = (\U_BUBBLE|idx\(0) & (((\U_BUBBLE|arr[0][2]~q\) # (!\U_BUBBLE|idx\(1))))) # (!\U_BUBBLE|idx\(0) & (\U_BUBBLE|arr[1][2]~q\ & (!\U_BUBBLE|idx\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111000001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[1][2]~q\,
	datab => \U_BUBBLE|idx\(0),
	datac => \U_BUBBLE|idx\(1),
	datad => \U_BUBBLE|arr[0][2]~q\,
	combout => \U_BUBBLE|Mux4~0_combout\);

-- Location: LCCOMB_X16_Y13_N16
\U_BUBBLE|Mux4~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux4~1_combout\ = (\U_BUBBLE|Add0~0_combout\ & ((\U_BUBBLE|Mux4~0_combout\ & ((\U_BUBBLE|arr[2][2]~q\))) # (!\U_BUBBLE|Mux4~0_combout\ & (\U_BUBBLE|arr[3][2]~q\)))) # (!\U_BUBBLE|Add0~0_combout\ & (((\U_BUBBLE|Mux4~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[3][2]~q\,
	datab => \U_BUBBLE|arr[2][2]~q\,
	datac => \U_BUBBLE|Add0~0_combout\,
	datad => \U_BUBBLE|Mux4~0_combout\,
	combout => \U_BUBBLE|Mux4~1_combout\);

-- Location: LCCOMB_X16_Y13_N30
\U_BUBBLE|arr~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~12_combout\ = (\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux4~1_combout\)))) # (!\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux5~1_combout\)) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux4~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Mux5~1_combout\,
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|idx\(0),
	datad => \U_BUBBLE|Mux4~1_combout\,
	combout => \U_BUBBLE|arr~12_combout\);

-- Location: LCCOMB_X17_Y13_N26
\U_BUBBLE|arr[2][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[2][2]~feeder_combout\ = \U_BUBBLE|arr~12_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~12_combout\,
	combout => \U_BUBBLE|arr[2][2]~feeder_combout\);

-- Location: LCCOMB_X17_Y12_N14
\data_mem[2][0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[2][0]~2_combout\ = (!\btn3_pulse~combout\ & ((\data_mem[2][0]~1_combout\) # ((\Equal2~1_combout\ & status(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal2~1_combout\,
	datab => status(1),
	datac => \btn3_pulse~combout\,
	datad => \data_mem[2][0]~1_combout\,
	combout => \data_mem[2][0]~2_combout\);

-- Location: FF_X17_Y12_N21
\data_mem[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \data_mem~6_combout\,
	sload => VCC,
	ena => \data_mem[2][0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[2][2]~q\);

-- Location: LCCOMB_X17_Y13_N12
\U_BUBBLE|arr[2][0]~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[2][0]~3_combout\ = (\Equal2~2_combout\ & (((\U_BUBBLE|Add0~0_combout\ & \U_BUBBLE|arr[0][0]~2_combout\)) # (!\U_BUBBLE|started~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Add0~0_combout\,
	datab => \U_BUBBLE|started~q\,
	datac => \Equal2~2_combout\,
	datad => \U_BUBBLE|arr[0][0]~2_combout\,
	combout => \U_BUBBLE|arr[2][0]~3_combout\);

-- Location: FF_X17_Y13_N27
\U_BUBBLE|arr[2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[2][2]~feeder_combout\,
	asdata => \data_mem[2][2]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[2][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[2][2]~q\);

-- Location: LCCOMB_X16_Y13_N2
\U_BUBBLE|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux5~0_combout\ = (\U_BUBBLE|idx\(0) & ((\U_BUBBLE|arr[1][2]~q\) # ((\U_BUBBLE|idx\(1))))) # (!\U_BUBBLE|idx\(0) & (((!\U_BUBBLE|idx\(1) & \U_BUBBLE|arr[0][2]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101111001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[1][2]~q\,
	datab => \U_BUBBLE|idx\(0),
	datac => \U_BUBBLE|idx\(1),
	datad => \U_BUBBLE|arr[0][2]~q\,
	combout => \U_BUBBLE|Mux5~0_combout\);

-- Location: LCCOMB_X16_Y13_N12
\U_BUBBLE|Mux5~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux5~1_combout\ = (\U_BUBBLE|idx\(1) & ((\U_BUBBLE|Mux5~0_combout\ & ((\U_BUBBLE|arr[3][2]~q\))) # (!\U_BUBBLE|Mux5~0_combout\ & (\U_BUBBLE|arr[2][2]~q\)))) # (!\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux5~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[2][2]~q\,
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|arr[3][2]~q\,
	datad => \U_BUBBLE|Mux5~0_combout\,
	combout => \U_BUBBLE|Mux5~1_combout\);

-- Location: LCCOMB_X16_Y13_N10
\U_BUBBLE|arr~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~15_combout\ = (\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux2~1_combout\)))) # (!\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux0~1_combout\)) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux2~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111101000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(1),
	datab => \U_BUBBLE|Mux0~1_combout\,
	datac => \U_BUBBLE|idx\(0),
	datad => \U_BUBBLE|Mux2~1_combout\,
	combout => \U_BUBBLE|arr~15_combout\);

-- Location: LCCOMB_X16_Y13_N0
\U_BUBBLE|arr[2][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[2][1]~feeder_combout\ = \U_BUBBLE|arr~15_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~15_combout\,
	combout => \U_BUBBLE|arr[2][1]~feeder_combout\);

-- Location: LCCOMB_X17_Y12_N26
\data_mem[2][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[2][1]~feeder_combout\ = \data_mem~7_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \data_mem~7_combout\,
	combout => \data_mem[2][1]~feeder_combout\);

-- Location: FF_X17_Y12_N27
\data_mem[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[2][1]~feeder_combout\,
	ena => \data_mem[2][0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[2][1]~q\);

-- Location: FF_X16_Y13_N1
\U_BUBBLE|arr[2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[2][1]~feeder_combout\,
	asdata => \data_mem[2][1]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[2][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[2][1]~q\);

-- Location: LCCOMB_X16_Y13_N28
\U_BUBBLE|arr~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~16_combout\ = (\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux2~1_combout\)))) # (!\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux2~1_combout\))) # (!\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux0~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(1),
	datab => \U_BUBBLE|Mux0~1_combout\,
	datac => \U_BUBBLE|idx\(0),
	datad => \U_BUBBLE|Mux2~1_combout\,
	combout => \U_BUBBLE|arr~16_combout\);

-- Location: LCCOMB_X16_Y13_N6
\U_BUBBLE|arr[1][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[1][1]~feeder_combout\ = \U_BUBBLE|arr~16_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~16_combout\,
	combout => \U_BUBBLE|arr[1][1]~feeder_combout\);

-- Location: LCCOMB_X17_Y12_N12
\data_mem[1][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[1][1]~feeder_combout\ = \data_mem~7_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \data_mem~7_combout\,
	combout => \data_mem[1][1]~feeder_combout\);

-- Location: FF_X17_Y12_N13
\data_mem[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[1][1]~feeder_combout\,
	ena => \data_mem[1][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[1][1]~q\);

-- Location: FF_X16_Y13_N7
\U_BUBBLE|arr[1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[1][1]~feeder_combout\,
	asdata => \data_mem[1][1]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[1][0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[1][1]~q\);

-- Location: LCCOMB_X17_Y13_N20
\U_BUBBLE|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux2~0_combout\ = (\U_BUBBLE|idx\(0) & (((\U_BUBBLE|arr[0][1]~q\)) # (!\U_BUBBLE|idx\(1)))) # (!\U_BUBBLE|idx\(0) & (\U_BUBBLE|idx\(1) & (\U_BUBBLE|arr[3][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(0),
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|arr[3][1]~q\,
	datad => \U_BUBBLE|arr[0][1]~q\,
	combout => \U_BUBBLE|Mux2~0_combout\);

-- Location: LCCOMB_X17_Y13_N30
\U_BUBBLE|Mux2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux2~1_combout\ = (\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux2~0_combout\)))) # (!\U_BUBBLE|idx\(1) & ((\U_BUBBLE|Mux2~0_combout\ & (\U_BUBBLE|arr[2][1]~q\)) # (!\U_BUBBLE|Mux2~0_combout\ & ((\U_BUBBLE|arr[1][1]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[2][1]~q\,
	datab => \U_BUBBLE|arr[1][1]~q\,
	datac => \U_BUBBLE|idx\(1),
	datad => \U_BUBBLE|Mux2~0_combout\,
	combout => \U_BUBBLE|Mux2~1_combout\);

-- Location: IOIBUF_X34_Y12_N22
\btn_0~input\ : cycloneive_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_btn_0,
	o => \btn_0~input_o\);

-- Location: LCCOMB_X33_Y13_N4
\U_DB0|sync1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|sync1~0_combout\ = !\btn_0~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000011111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \btn_0~input_o\,
	combout => \U_DB0|sync1~0_combout\);

-- Location: FF_X33_Y13_N5
\U_DB0|sync1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|sync1~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|sync1~q\);

-- Location: LCCOMB_X25_Y13_N24
\U_DB0|sync2~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|sync2~feeder_combout\ = \U_DB0|sync1~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_DB0|sync1~q\,
	combout => \U_DB0|sync2~feeder_combout\);

-- Location: FF_X25_Y13_N25
\U_DB0|sync2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|sync2~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|sync2~q\);

-- Location: LCCOMB_X26_Y13_N0
\U_DB0|cnt[0]~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[0]~16_combout\ = \U_DB0|cnt\(0) $ (VCC)
-- \U_DB0|cnt[0]~17\ = CARRY(\U_DB0|cnt\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(0),
	datad => VCC,
	combout => \U_DB0|cnt[0]~16_combout\,
	cout => \U_DB0|cnt[0]~17\);

-- Location: LCCOMB_X25_Y13_N6
\U_DB0|cnt[14]~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[14]~18_combout\ = (\U_DB0|sync2~q\ $ (!\U_DB0|btn_stable~q\)) # (!\U_DB0|Equal0~4_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|sync2~q\,
	datac => \U_DB0|btn_stable~q\,
	datad => \U_DB0|Equal0~4_combout\,
	combout => \U_DB0|cnt[14]~18_combout\);

-- Location: FF_X26_Y13_N1
\U_DB0|cnt[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[0]~16_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(0));

-- Location: LCCOMB_X26_Y13_N2
\U_DB0|cnt[1]~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[1]~19_combout\ = (\U_DB0|cnt\(1) & (!\U_DB0|cnt[0]~17\)) # (!\U_DB0|cnt\(1) & ((\U_DB0|cnt[0]~17\) # (GND)))
-- \U_DB0|cnt[1]~20\ = CARRY((!\U_DB0|cnt[0]~17\) # (!\U_DB0|cnt\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(1),
	datad => VCC,
	cin => \U_DB0|cnt[0]~17\,
	combout => \U_DB0|cnt[1]~19_combout\,
	cout => \U_DB0|cnt[1]~20\);

-- Location: FF_X26_Y13_N3
\U_DB0|cnt[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[1]~19_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(1));

-- Location: LCCOMB_X26_Y13_N4
\U_DB0|cnt[2]~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[2]~21_combout\ = (\U_DB0|cnt\(2) & (\U_DB0|cnt[1]~20\ $ (GND))) # (!\U_DB0|cnt\(2) & (!\U_DB0|cnt[1]~20\ & VCC))
-- \U_DB0|cnt[2]~22\ = CARRY((\U_DB0|cnt\(2) & !\U_DB0|cnt[1]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(2),
	datad => VCC,
	cin => \U_DB0|cnt[1]~20\,
	combout => \U_DB0|cnt[2]~21_combout\,
	cout => \U_DB0|cnt[2]~22\);

-- Location: FF_X26_Y13_N5
\U_DB0|cnt[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[2]~21_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(2));

-- Location: LCCOMB_X26_Y13_N6
\U_DB0|cnt[3]~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[3]~23_combout\ = (\U_DB0|cnt\(3) & (!\U_DB0|cnt[2]~22\)) # (!\U_DB0|cnt\(3) & ((\U_DB0|cnt[2]~22\) # (GND)))
-- \U_DB0|cnt[3]~24\ = CARRY((!\U_DB0|cnt[2]~22\) # (!\U_DB0|cnt\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(3),
	datad => VCC,
	cin => \U_DB0|cnt[2]~22\,
	combout => \U_DB0|cnt[3]~23_combout\,
	cout => \U_DB0|cnt[3]~24\);

-- Location: FF_X26_Y13_N7
\U_DB0|cnt[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[3]~23_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(3));

-- Location: LCCOMB_X25_Y13_N10
\U_DB0|Equal0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|Equal0~0_combout\ = (\U_DB0|cnt\(3)) # ((\U_DB0|cnt\(0)) # ((\U_DB0|cnt\(2)) # (\U_DB0|cnt\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(3),
	datab => \U_DB0|cnt\(0),
	datac => \U_DB0|cnt\(2),
	datad => \U_DB0|cnt\(1),
	combout => \U_DB0|Equal0~0_combout\);

-- Location: LCCOMB_X26_Y13_N8
\U_DB0|cnt[4]~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[4]~25_combout\ = (\U_DB0|cnt\(4) & (\U_DB0|cnt[3]~24\ $ (GND))) # (!\U_DB0|cnt\(4) & (!\U_DB0|cnt[3]~24\ & VCC))
-- \U_DB0|cnt[4]~26\ = CARRY((\U_DB0|cnt\(4) & !\U_DB0|cnt[3]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(4),
	datad => VCC,
	cin => \U_DB0|cnt[3]~24\,
	combout => \U_DB0|cnt[4]~25_combout\,
	cout => \U_DB0|cnt[4]~26\);

-- Location: FF_X26_Y13_N9
\U_DB0|cnt[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[4]~25_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(4));

-- Location: LCCOMB_X26_Y13_N10
\U_DB0|cnt[5]~27\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[5]~27_combout\ = (\U_DB0|cnt\(5) & (!\U_DB0|cnt[4]~26\)) # (!\U_DB0|cnt\(5) & ((\U_DB0|cnt[4]~26\) # (GND)))
-- \U_DB0|cnt[5]~28\ = CARRY((!\U_DB0|cnt[4]~26\) # (!\U_DB0|cnt\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(5),
	datad => VCC,
	cin => \U_DB0|cnt[4]~26\,
	combout => \U_DB0|cnt[5]~27_combout\,
	cout => \U_DB0|cnt[5]~28\);

-- Location: FF_X26_Y13_N11
\U_DB0|cnt[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[5]~27_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(5));

-- Location: LCCOMB_X26_Y13_N12
\U_DB0|cnt[6]~29\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[6]~29_combout\ = (\U_DB0|cnt\(6) & (\U_DB0|cnt[5]~28\ $ (GND))) # (!\U_DB0|cnt\(6) & (!\U_DB0|cnt[5]~28\ & VCC))
-- \U_DB0|cnt[6]~30\ = CARRY((\U_DB0|cnt\(6) & !\U_DB0|cnt[5]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(6),
	datad => VCC,
	cin => \U_DB0|cnt[5]~28\,
	combout => \U_DB0|cnt[6]~29_combout\,
	cout => \U_DB0|cnt[6]~30\);

-- Location: FF_X26_Y13_N13
\U_DB0|cnt[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[6]~29_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(6));

-- Location: LCCOMB_X26_Y13_N14
\U_DB0|cnt[7]~31\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[7]~31_combout\ = (\U_DB0|cnt\(7) & (!\U_DB0|cnt[6]~30\)) # (!\U_DB0|cnt\(7) & ((\U_DB0|cnt[6]~30\) # (GND)))
-- \U_DB0|cnt[7]~32\ = CARRY((!\U_DB0|cnt[6]~30\) # (!\U_DB0|cnt\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(7),
	datad => VCC,
	cin => \U_DB0|cnt[6]~30\,
	combout => \U_DB0|cnt[7]~31_combout\,
	cout => \U_DB0|cnt[7]~32\);

-- Location: FF_X26_Y13_N15
\U_DB0|cnt[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[7]~31_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(7));

-- Location: LCCOMB_X26_Y13_N16
\U_DB0|cnt[8]~33\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[8]~33_combout\ = (\U_DB0|cnt\(8) & (\U_DB0|cnt[7]~32\ $ (GND))) # (!\U_DB0|cnt\(8) & (!\U_DB0|cnt[7]~32\ & VCC))
-- \U_DB0|cnt[8]~34\ = CARRY((\U_DB0|cnt\(8) & !\U_DB0|cnt[7]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(8),
	datad => VCC,
	cin => \U_DB0|cnt[7]~32\,
	combout => \U_DB0|cnt[8]~33_combout\,
	cout => \U_DB0|cnt[8]~34\);

-- Location: FF_X26_Y13_N17
\U_DB0|cnt[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[8]~33_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(8));

-- Location: LCCOMB_X26_Y13_N18
\U_DB0|cnt[9]~35\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[9]~35_combout\ = (\U_DB0|cnt\(9) & (!\U_DB0|cnt[8]~34\)) # (!\U_DB0|cnt\(9) & ((\U_DB0|cnt[8]~34\) # (GND)))
-- \U_DB0|cnt[9]~36\ = CARRY((!\U_DB0|cnt[8]~34\) # (!\U_DB0|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(9),
	datad => VCC,
	cin => \U_DB0|cnt[8]~34\,
	combout => \U_DB0|cnt[9]~35_combout\,
	cout => \U_DB0|cnt[9]~36\);

-- Location: FF_X26_Y13_N19
\U_DB0|cnt[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[9]~35_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(9));

-- Location: LCCOMB_X26_Y13_N20
\U_DB0|cnt[10]~37\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[10]~37_combout\ = (\U_DB0|cnt\(10) & (\U_DB0|cnt[9]~36\ $ (GND))) # (!\U_DB0|cnt\(10) & (!\U_DB0|cnt[9]~36\ & VCC))
-- \U_DB0|cnt[10]~38\ = CARRY((\U_DB0|cnt\(10) & !\U_DB0|cnt[9]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(10),
	datad => VCC,
	cin => \U_DB0|cnt[9]~36\,
	combout => \U_DB0|cnt[10]~37_combout\,
	cout => \U_DB0|cnt[10]~38\);

-- Location: FF_X26_Y13_N21
\U_DB0|cnt[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[10]~37_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(10));

-- Location: LCCOMB_X26_Y13_N22
\U_DB0|cnt[11]~39\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[11]~39_combout\ = (\U_DB0|cnt\(11) & (!\U_DB0|cnt[10]~38\)) # (!\U_DB0|cnt\(11) & ((\U_DB0|cnt[10]~38\) # (GND)))
-- \U_DB0|cnt[11]~40\ = CARRY((!\U_DB0|cnt[10]~38\) # (!\U_DB0|cnt\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(11),
	datad => VCC,
	cin => \U_DB0|cnt[10]~38\,
	combout => \U_DB0|cnt[11]~39_combout\,
	cout => \U_DB0|cnt[11]~40\);

-- Location: FF_X26_Y13_N23
\U_DB0|cnt[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[11]~39_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(11));

-- Location: LCCOMB_X26_Y13_N24
\U_DB0|cnt[12]~41\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[12]~41_combout\ = (\U_DB0|cnt\(12) & (\U_DB0|cnt[11]~40\ $ (GND))) # (!\U_DB0|cnt\(12) & (!\U_DB0|cnt[11]~40\ & VCC))
-- \U_DB0|cnt[12]~42\ = CARRY((\U_DB0|cnt\(12) & !\U_DB0|cnt[11]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(12),
	datad => VCC,
	cin => \U_DB0|cnt[11]~40\,
	combout => \U_DB0|cnt[12]~41_combout\,
	cout => \U_DB0|cnt[12]~42\);

-- Location: FF_X26_Y13_N25
\U_DB0|cnt[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[12]~41_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(12));

-- Location: LCCOMB_X26_Y13_N26
\U_DB0|cnt[13]~43\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[13]~43_combout\ = (\U_DB0|cnt\(13) & (!\U_DB0|cnt[12]~42\)) # (!\U_DB0|cnt\(13) & ((\U_DB0|cnt[12]~42\) # (GND)))
-- \U_DB0|cnt[13]~44\ = CARRY((!\U_DB0|cnt[12]~42\) # (!\U_DB0|cnt\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(13),
	datad => VCC,
	cin => \U_DB0|cnt[12]~42\,
	combout => \U_DB0|cnt[13]~43_combout\,
	cout => \U_DB0|cnt[13]~44\);

-- Location: FF_X26_Y13_N27
\U_DB0|cnt[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[13]~43_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(13));

-- Location: LCCOMB_X26_Y13_N28
\U_DB0|cnt[14]~45\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[14]~45_combout\ = (\U_DB0|cnt\(14) & (\U_DB0|cnt[13]~44\ $ (GND))) # (!\U_DB0|cnt\(14) & (!\U_DB0|cnt[13]~44\ & VCC))
-- \U_DB0|cnt[14]~46\ = CARRY((\U_DB0|cnt\(14) & !\U_DB0|cnt[13]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|cnt\(14),
	datad => VCC,
	cin => \U_DB0|cnt[13]~44\,
	combout => \U_DB0|cnt[14]~45_combout\,
	cout => \U_DB0|cnt[14]~46\);

-- Location: FF_X26_Y13_N29
\U_DB0|cnt[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[14]~45_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(14));

-- Location: LCCOMB_X26_Y13_N30
\U_DB0|cnt[15]~47\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|cnt[15]~47_combout\ = \U_DB0|cnt\(15) $ (\U_DB0|cnt[14]~46\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(15),
	cin => \U_DB0|cnt[14]~46\,
	combout => \U_DB0|cnt[15]~47_combout\);

-- Location: FF_X26_Y13_N31
\U_DB0|cnt[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|cnt[15]~47_combout\,
	sclr => \U_DB0|cnt[14]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|cnt\(15));

-- Location: LCCOMB_X25_Y13_N20
\U_DB0|Equal0~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|Equal0~3_combout\ = (((\U_DB0|cnt\(13)) # (\U_DB0|cnt\(12))) # (!\U_DB0|cnt\(14))) # (!\U_DB0|cnt\(15))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(15),
	datab => \U_DB0|cnt\(14),
	datac => \U_DB0|cnt\(13),
	datad => \U_DB0|cnt\(12),
	combout => \U_DB0|Equal0~3_combout\);

-- Location: LCCOMB_X25_Y13_N22
\U_DB0|Equal0~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|Equal0~2_combout\ = (\U_DB0|cnt\(10)) # (((\U_DB0|cnt\(11)) # (!\U_DB0|cnt\(8))) # (!\U_DB0|cnt\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(10),
	datab => \U_DB0|cnt\(9),
	datac => \U_DB0|cnt\(11),
	datad => \U_DB0|cnt\(8),
	combout => \U_DB0|Equal0~2_combout\);

-- Location: LCCOMB_X25_Y13_N0
\U_DB0|Equal0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|Equal0~1_combout\ = ((\U_DB0|cnt\(5)) # ((\U_DB0|cnt\(7)) # (!\U_DB0|cnt\(4)))) # (!\U_DB0|cnt\(6))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|cnt\(6),
	datab => \U_DB0|cnt\(5),
	datac => \U_DB0|cnt\(7),
	datad => \U_DB0|cnt\(4),
	combout => \U_DB0|Equal0~1_combout\);

-- Location: LCCOMB_X25_Y13_N18
\U_DB0|Equal0~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|Equal0~4_combout\ = (\U_DB0|Equal0~0_combout\) # ((\U_DB0|Equal0~3_combout\) # ((\U_DB0|Equal0~2_combout\) # (\U_DB0|Equal0~1_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111111111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|Equal0~0_combout\,
	datab => \U_DB0|Equal0~3_combout\,
	datac => \U_DB0|Equal0~2_combout\,
	datad => \U_DB0|Equal0~1_combout\,
	combout => \U_DB0|Equal0~4_combout\);

-- Location: LCCOMB_X25_Y13_N2
\U_DB0|btn_stable~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|btn_stable~0_combout\ = (\U_DB0|Equal0~4_combout\ & ((\U_DB0|btn_stable~q\))) # (!\U_DB0|Equal0~4_combout\ & (\U_DB0|sync2~q\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DB0|sync2~q\,
	datac => \U_DB0|btn_stable~q\,
	datad => \U_DB0|Equal0~4_combout\,
	combout => \U_DB0|btn_stable~0_combout\);

-- Location: FF_X25_Y13_N3
\U_DB0|btn_stable\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|btn_stable~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|btn_stable~q\);

-- Location: LCCOMB_X25_Y13_N12
\U_DB0|btn_prev~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|btn_prev~feeder_combout\ = \U_DB0|btn_stable~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_DB0|btn_stable~q\,
	combout => \U_DB0|btn_prev~feeder_combout\);

-- Location: FF_X25_Y13_N13
\U_DB0|btn_prev\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|btn_prev~feeder_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|btn_prev~q\);

-- Location: LCCOMB_X25_Y13_N16
\U_DB0|process_2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DB0|process_2~0_combout\ = (!\U_DB0|btn_prev~q\ & \U_DB0|btn_stable~q\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DB0|btn_prev~q\,
	datad => \U_DB0|btn_stable~q\,
	combout => \U_DB0|process_2~0_combout\);

-- Location: FF_X25_Y13_N17
\U_DB0|btn_pulse\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_DB0|process_2~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_DB0|btn_pulse~q\);

-- Location: LCCOMB_X18_Y12_N12
\input_reg~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \input_reg~1_combout\ = (\input_reg~0_combout\ & (input_reg(0) $ (((\Equal0~0_combout\ & \U_DB0|btn_pulse~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \U_DB0|btn_pulse~q\,
	datac => input_reg(0),
	datad => \input_reg~0_combout\,
	combout => \input_reg~1_combout\);

-- Location: FF_X18_Y12_N13
\input_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \input_reg~1_combout\,
	ena => \ALT_INV_input_reg[1]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => input_reg(0));

-- Location: LCCOMB_X17_Y12_N16
\data_mem~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem~0_combout\ = (!status(2) & (input_reg(0) $ (((\Equal0~0_combout\ & \U_DB0|btn_pulse~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => status(2),
	datab => \Equal0~0_combout\,
	datac => input_reg(0),
	datad => \U_DB0|btn_pulse~q\,
	combout => \data_mem~0_combout\);

-- Location: LCCOMB_X18_Y12_N26
\data_mem[3][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[3][0]~feeder_combout\ = \data_mem~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \data_mem~0_combout\,
	combout => \data_mem[3][0]~feeder_combout\);

-- Location: FF_X18_Y12_N27
\data_mem[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[3][0]~feeder_combout\,
	ena => \data_mem[3][0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[3][0]~q\);

-- Location: LCCOMB_X18_Y13_N6
\U_BUBBLE|arr~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~8_combout\ = (\U_BUBBLE|started~q\ & (\U_BUBBLE|Mux1~1_combout\)) # (!\U_BUBBLE|started~q\ & ((\data_mem[3][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Mux1~1_combout\,
	datab => \data_mem[3][0]~q\,
	datad => \U_BUBBLE|started~q\,
	combout => \U_BUBBLE|arr~8_combout\);

-- Location: FF_X18_Y13_N7
\U_BUBBLE|arr[3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr~8_combout\,
	ena => \U_BUBBLE|arr[3][0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[3][0]~q\);

-- Location: LCCOMB_X18_Y13_N24
\U_BUBBLE|arr~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~6_combout\ = (\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux1~1_combout\)) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux3~1_combout\))))) # (!\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Mux1~1_combout\,
	datab => \U_BUBBLE|Mux3~1_combout\,
	datac => \U_BUBBLE|idx\(1),
	datad => \U_BUBBLE|idx\(0),
	combout => \U_BUBBLE|arr~6_combout\);

-- Location: LCCOMB_X18_Y13_N12
\U_BUBBLE|arr[0][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[0][0]~feeder_combout\ = \U_BUBBLE|arr~6_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~6_combout\,
	combout => \U_BUBBLE|arr[0][0]~feeder_combout\);

-- Location: LCCOMB_X16_Y12_N0
\data_mem[0][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[0][0]~feeder_combout\ = \data_mem~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \data_mem~0_combout\,
	combout => \data_mem[0][0]~feeder_combout\);

-- Location: FF_X16_Y12_N1
\data_mem[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[0][0]~feeder_combout\,
	ena => \data_mem[0][1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[0][0]~q\);

-- Location: FF_X18_Y13_N13
\U_BUBBLE|arr[0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[0][0]~feeder_combout\,
	asdata => \data_mem[0][0]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[0][0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[0][0]~q\);

-- Location: LCCOMB_X17_Y13_N6
\U_BUBBLE|arr~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~4_combout\ = (\U_BUBBLE|idx\(0) & (((\U_BUBBLE|Mux3~1_combout\)))) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|idx\(1) & (\U_BUBBLE|Mux3~1_combout\)) # (!\U_BUBBLE|idx\(1) & ((\U_BUBBLE|Mux1~1_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(0),
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|Mux3~1_combout\,
	datad => \U_BUBBLE|Mux1~1_combout\,
	combout => \U_BUBBLE|arr~4_combout\);

-- Location: LCCOMB_X16_Y13_N24
\U_BUBBLE|arr[1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[1][0]~feeder_combout\ = \U_BUBBLE|arr~4_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~4_combout\,
	combout => \U_BUBBLE|arr[1][0]~feeder_combout\);

-- Location: LCCOMB_X17_Y12_N18
\data_mem[1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[1][0]~feeder_combout\ = \data_mem~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \data_mem~0_combout\,
	combout => \data_mem[1][0]~feeder_combout\);

-- Location: FF_X17_Y12_N19
\data_mem[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[1][0]~feeder_combout\,
	ena => \data_mem[1][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[1][0]~q\);

-- Location: FF_X16_Y13_N25
\U_BUBBLE|arr[1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[1][0]~feeder_combout\,
	asdata => \data_mem[1][0]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[1][0]~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[1][0]~q\);

-- Location: LCCOMB_X17_Y13_N16
\U_BUBBLE|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux3~0_combout\ = (\U_BUBBLE|idx\(0) & (\U_BUBBLE|arr[2][0]~q\ & (!\U_BUBBLE|idx\(1)))) # (!\U_BUBBLE|idx\(0) & (((\U_BUBBLE|idx\(1)) # (\U_BUBBLE|arr[1][0]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110101011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(0),
	datab => \U_BUBBLE|arr[2][0]~q\,
	datac => \U_BUBBLE|idx\(1),
	datad => \U_BUBBLE|arr[1][0]~q\,
	combout => \U_BUBBLE|Mux3~0_combout\);

-- Location: LCCOMB_X17_Y13_N22
\U_BUBBLE|Mux3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux3~1_combout\ = (\U_BUBBLE|idx\(1) & ((\U_BUBBLE|Mux3~0_combout\ & (\U_BUBBLE|arr[3][0]~q\)) # (!\U_BUBBLE|Mux3~0_combout\ & ((\U_BUBBLE|arr[0][0]~q\))))) # (!\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[3][0]~q\,
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|arr[0][0]~q\,
	datad => \U_BUBBLE|Mux3~0_combout\,
	combout => \U_BUBBLE|Mux3~1_combout\);

-- Location: LCCOMB_X18_Y13_N18
\U_BUBBLE|arr~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~0_combout\ = (\U_BUBBLE|idx\(1) & (\U_BUBBLE|Mux3~1_combout\)) # (!\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux1~1_combout\))) # (!\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(1),
	datab => \U_BUBBLE|Mux3~1_combout\,
	datac => \U_BUBBLE|Mux1~1_combout\,
	datad => \U_BUBBLE|idx\(0),
	combout => \U_BUBBLE|arr~0_combout\);

-- Location: LCCOMB_X17_Y13_N4
\U_BUBBLE|arr[2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[2][0]~feeder_combout\ = \U_BUBBLE|arr~0_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~0_combout\,
	combout => \U_BUBBLE|arr[2][0]~feeder_combout\);

-- Location: FF_X17_Y12_N17
\data_mem[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem~0_combout\,
	ena => \data_mem[2][0]~2_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[2][0]~q\);

-- Location: FF_X17_Y13_N5
\U_BUBBLE|arr[2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[2][0]~feeder_combout\,
	asdata => \data_mem[2][0]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[2][0]~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[2][0]~q\);

-- Location: LCCOMB_X17_Y13_N24
\U_BUBBLE|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux1~0_combout\ = (\U_BUBBLE|idx\(0) & ((\U_BUBBLE|idx\(1)) # ((\U_BUBBLE|arr[1][0]~q\)))) # (!\U_BUBBLE|idx\(0) & (!\U_BUBBLE|idx\(1) & (\U_BUBBLE|arr[0][0]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(0),
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|arr[0][0]~q\,
	datad => \U_BUBBLE|arr[1][0]~q\,
	combout => \U_BUBBLE|Mux1~0_combout\);

-- Location: LCCOMB_X17_Y13_N14
\U_BUBBLE|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux1~1_combout\ = (\U_BUBBLE|idx\(1) & ((\U_BUBBLE|Mux1~0_combout\ & (\U_BUBBLE|arr[3][0]~q\)) # (!\U_BUBBLE|Mux1~0_combout\ & ((\U_BUBBLE|arr[2][0]~q\))))) # (!\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux1~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[3][0]~q\,
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|arr[2][0]~q\,
	datad => \U_BUBBLE|Mux1~0_combout\,
	combout => \U_BUBBLE|Mux1~1_combout\);

-- Location: LCCOMB_X17_Y13_N0
\U_BUBBLE|arr[0][0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[0][0]~1_combout\ = (\U_BUBBLE|Mux2~1_combout\ & (\U_BUBBLE|Mux1~1_combout\ & (!\U_BUBBLE|Mux3~1_combout\ & \U_BUBBLE|Mux0~1_combout\))) # (!\U_BUBBLE|Mux2~1_combout\ & ((\U_BUBBLE|Mux0~1_combout\) # ((\U_BUBBLE|Mux1~1_combout\ & 
-- !\U_BUBBLE|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101110100000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Mux2~1_combout\,
	datab => \U_BUBBLE|Mux1~1_combout\,
	datac => \U_BUBBLE|Mux3~1_combout\,
	datad => \U_BUBBLE|Mux0~1_combout\,
	combout => \U_BUBBLE|arr[0][0]~1_combout\);

-- Location: LCCOMB_X17_Y13_N2
\U_BUBBLE|arr[0][0]~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[0][0]~2_combout\ = (\U_BUBBLE|running~q\ & ((\U_BUBBLE|Mux5~1_combout\ & ((\U_BUBBLE|arr[0][0]~1_combout\) # (!\U_BUBBLE|Mux4~1_combout\))) # (!\U_BUBBLE|Mux5~1_combout\ & (!\U_BUBBLE|Mux4~1_combout\ & \U_BUBBLE|arr[0][0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110000001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|Mux5~1_combout\,
	datab => \U_BUBBLE|running~q\,
	datac => \U_BUBBLE|Mux4~1_combout\,
	datad => \U_BUBBLE|arr[0][0]~1_combout\,
	combout => \U_BUBBLE|arr[0][0]~2_combout\);

-- Location: LCCOMB_X18_Y13_N14
\U_BUBBLE|arr[3][0]~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[3][0]~10_combout\ = (\Equal2~2_combout\ & (((\U_BUBBLE|arr[3][0]~9_combout\ & \U_BUBBLE|arr[0][0]~2_combout\)) # (!\U_BUBBLE|started~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[3][0]~9_combout\,
	datab => \Equal2~2_combout\,
	datac => \U_BUBBLE|started~q\,
	datad => \U_BUBBLE|arr[0][0]~2_combout\,
	combout => \U_BUBBLE|arr[3][0]~10_combout\);

-- Location: FF_X18_Y13_N21
\U_BUBBLE|arr[3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr~18_combout\,
	ena => \U_BUBBLE|arr[3][0]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[3][1]~q\);

-- Location: LCCOMB_X17_Y13_N28
\U_BUBBLE|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux0~0_combout\ = (\U_BUBBLE|idx\(0) & ((\U_BUBBLE|arr[1][1]~q\) # ((\U_BUBBLE|idx\(1))))) # (!\U_BUBBLE|idx\(0) & (((!\U_BUBBLE|idx\(1) & \U_BUBBLE|arr[0][1]~q\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(0),
	datab => \U_BUBBLE|arr[1][1]~q\,
	datac => \U_BUBBLE|idx\(1),
	datad => \U_BUBBLE|arr[0][1]~q\,
	combout => \U_BUBBLE|Mux0~0_combout\);

-- Location: LCCOMB_X17_Y13_N18
\U_BUBBLE|Mux0~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|Mux0~1_combout\ = (\U_BUBBLE|idx\(1) & ((\U_BUBBLE|Mux0~0_combout\ & (\U_BUBBLE|arr[3][1]~q\)) # (!\U_BUBBLE|Mux0~0_combout\ & ((\U_BUBBLE|arr[2][1]~q\))))) # (!\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux0~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[3][1]~q\,
	datab => \U_BUBBLE|idx\(1),
	datac => \U_BUBBLE|arr[2][1]~q\,
	datad => \U_BUBBLE|Mux0~0_combout\,
	combout => \U_BUBBLE|Mux0~1_combout\);

-- Location: LCCOMB_X18_Y13_N16
\U_BUBBLE|arr~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr~17_combout\ = (\U_BUBBLE|idx\(1) & ((\U_BUBBLE|idx\(0) & (\U_BUBBLE|Mux0~1_combout\)) # (!\U_BUBBLE|idx\(0) & ((\U_BUBBLE|Mux2~1_combout\))))) # (!\U_BUBBLE|idx\(1) & (((\U_BUBBLE|Mux2~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|idx\(1),
	datab => \U_BUBBLE|idx\(0),
	datac => \U_BUBBLE|Mux0~1_combout\,
	datad => \U_BUBBLE|Mux2~1_combout\,
	combout => \U_BUBBLE|arr~17_combout\);

-- Location: LCCOMB_X18_Y13_N28
\U_BUBBLE|arr[0][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_BUBBLE|arr[0][1]~feeder_combout\ = \U_BUBBLE|arr~17_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr~17_combout\,
	combout => \U_BUBBLE|arr[0][1]~feeder_combout\);

-- Location: LCCOMB_X16_Y12_N12
\data_mem[0][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \data_mem[0][1]~feeder_combout\ = \data_mem~7_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \data_mem~7_combout\,
	combout => \data_mem[0][1]~feeder_combout\);

-- Location: FF_X16_Y12_N13
\data_mem[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \data_mem[0][1]~feeder_combout\,
	ena => \data_mem[0][1]~4_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \data_mem[0][1]~q\);

-- Location: FF_X18_Y13_N29
\U_BUBBLE|arr[0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_BUBBLE|arr[0][1]~feeder_combout\,
	asdata => \data_mem[0][1]~q\,
	sload => \U_BUBBLE|ALT_INV_started~q\,
	ena => \U_BUBBLE|arr[0][0]~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_BUBBLE|arr[0][1]~q\);

-- Location: LCCOMB_X21_Y12_N22
\U_DISP|Mux2~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~1_combout\ = (status(1)) # ((status(0)) # ((!status(2)) # (!\U_BUBBLE|done~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => status(1),
	datab => status(0),
	datac => \U_BUBBLE|done~q\,
	datad => status(2),
	combout => \U_DISP|Mux2~1_combout\);

-- Location: LCCOMB_X17_Y12_N8
\U_DISP|Mux2~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~3_combout\ = (!status(0) & (!status(1) & !status(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => status(0),
	datac => status(1),
	datad => status(2),
	combout => \U_DISP|Mux2~3_combout\);

-- Location: LCCOMB_X21_Y14_N18
\U_DISP|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~0_combout\ = (view_idx(2) & ((view_idx(1)) # (view_idx(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => view_idx(1),
	datab => view_idx(0),
	datad => view_idx(2),
	combout => \U_DISP|Mux2~0_combout\);

-- Location: LCCOMB_X21_Y14_N12
\U_DISP|Mux2~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~4_combout\ = (\U_DISP|Mux2~0_combout\) # ((\Equal0~0_combout\ & (\U_DISP|Mux2~1_combout\ & !\U_DISP|Mux2~3_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \U_DISP|Mux2~1_combout\,
	datac => \U_DISP|Mux2~3_combout\,
	datad => \U_DISP|Mux2~0_combout\,
	combout => \U_DISP|Mux2~4_combout\);

-- Location: LCCOMB_X21_Y14_N4
\U_HIST|idx[1]~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|idx[1]~0_combout\ = (view_idx(1) & (!view_idx(0))) # (!view_idx(1) & ((view_idx(0)) # (!view_idx(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011001110111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => view_idx(1),
	datab => view_idx(0),
	datad => view_idx(2),
	combout => \U_HIST|idx[1]~0_combout\);

-- Location: FF_X21_Y13_N25
\U_HIST|hist[0][0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_BUBBLE|arr[0][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][0][1]~q\);

-- Location: LCCOMB_X21_Y13_N18
\U_HIST|hist[1][0][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][0][1]~feeder_combout\ = \U_HIST|hist[0][0][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][0][1]~q\,
	combout => \U_HIST|hist[1][0][1]~feeder_combout\);

-- Location: FF_X21_Y13_N19
\U_HIST|hist[1][0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][0][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][0][1]~q\);

-- Location: LCCOMB_X21_Y13_N26
\U_HIST|hist[2][0][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][0][1]~feeder_combout\ = \U_HIST|hist[1][0][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][0][1]~q\,
	combout => \U_HIST|hist[2][0][1]~feeder_combout\);

-- Location: FF_X21_Y13_N27
\U_HIST|hist[2][0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][0][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][0][1]~q\);

-- Location: FF_X21_Y13_N29
\U_HIST|hist[3][0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[2][0][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][0][1]~q\);

-- Location: LCCOMB_X21_Y14_N22
\U_HIST|idx[0]~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|idx[0]~1_combout\ = (view_idx(0)) # ((!view_idx(1) & !view_idx(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011011101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => view_idx(1),
	datab => view_idx(0),
	datad => view_idx(2),
	combout => \U_HIST|idx[0]~1_combout\);

-- Location: LCCOMB_X21_Y13_N28
\U_DISP|Mux2~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~15_combout\ = (\U_HIST|idx[1]~0_combout\ & (((\U_HIST|idx[0]~1_combout\)))) # (!\U_HIST|idx[1]~0_combout\ & ((\U_HIST|idx[0]~1_combout\ & (\U_HIST|hist[2][0][1]~q\)) # (!\U_HIST|idx[0]~1_combout\ & ((\U_HIST|hist[3][0][1]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[2][0][1]~q\,
	datab => \U_HIST|idx[1]~0_combout\,
	datac => \U_HIST|hist[3][0][1]~q\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux2~15_combout\);

-- Location: LCCOMB_X21_Y13_N24
\U_DISP|Mux2~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~16_combout\ = (\U_HIST|idx[1]~0_combout\ & ((\U_DISP|Mux2~15_combout\ & ((\U_HIST|hist[0][0][1]~q\))) # (!\U_DISP|Mux2~15_combout\ & (\U_HIST|hist[1][0][1]~q\)))) # (!\U_HIST|idx[1]~0_combout\ & (((\U_DISP|Mux2~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[1]~0_combout\,
	datab => \U_HIST|hist[1][0][1]~q\,
	datac => \U_HIST|hist[0][0][1]~q\,
	datad => \U_DISP|Mux2~15_combout\,
	combout => \U_DISP|Mux2~16_combout\);

-- Location: LCCOMB_X21_Y13_N2
\U_DISP|Mux2~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~17_combout\ = (\U_DISP|Mux2~4_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~4_combout\ & ((\Equal0~0_combout\ & (\U_BUBBLE|arr[0][1]~q\)) # (!\Equal0~0_combout\ & ((\U_DISP|Mux2~16_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110001111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[0][1]~q\,
	datab => \U_DISP|Mux2~4_combout\,
	datac => \Equal0~0_combout\,
	datad => \U_DISP|Mux2~16_combout\,
	combout => \U_DISP|Mux2~17_combout\);

-- Location: FF_X21_Y13_N21
\U_HIST|hist[4][0][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][0][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][0][1]~q\);

-- Location: LCCOMB_X21_Y13_N20
\U_DISP|Mux2~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~18_combout\ = (\U_DISP|Mux2~17_combout\ & ((\data_mem[0][1]~q\) # ((!\U_DISP|Mux2~4_combout\)))) # (!\U_DISP|Mux2~17_combout\ & (((\U_HIST|hist[4][0][1]~q\ & \U_DISP|Mux2~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~17_combout\,
	datab => \data_mem[0][1]~q\,
	datac => \U_HIST|hist[4][0][1]~q\,
	datad => \U_DISP|Mux2~4_combout\,
	combout => \U_DISP|Mux2~18_combout\);

-- Location: LCCOMB_X21_Y14_N10
\U_DISP|Mux2~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~2_combout\ = (\U_DISP|Mux2~0_combout\) # ((\Equal0~0_combout\ & \U_DISP|Mux2~1_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110011101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \U_DISP|Mux2~0_combout\,
	datac => \U_DISP|Mux2~1_combout\,
	combout => \U_DISP|Mux2~2_combout\);

-- Location: LCCOMB_X22_Y13_N22
\U_HIST|hist[0][1][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[0][1][1]~feeder_combout\ = \U_BUBBLE|arr[1][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr[1][1]~q\,
	combout => \U_HIST|hist[0][1][1]~feeder_combout\);

-- Location: FF_X22_Y13_N23
\U_HIST|hist[0][1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[0][1][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][1][1]~q\);

-- Location: LCCOMB_X21_Y13_N10
\U_HIST|hist[1][1][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][1][1]~feeder_combout\ = \U_HIST|hist[0][1][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][1][1]~q\,
	combout => \U_HIST|hist[1][1][1]~feeder_combout\);

-- Location: FF_X21_Y13_N11
\U_HIST|hist[1][1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][1][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][1][1]~q\);

-- Location: FF_X21_Y13_N5
\U_HIST|hist[2][1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[1][1][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][1][1]~q\);

-- Location: FF_X21_Y13_N31
\U_HIST|hist[3][1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[2][1][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][1][1]~q\);

-- Location: LCCOMB_X21_Y13_N30
\U_DISP|Mux2~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~11_combout\ = (\U_HIST|idx[1]~0_combout\ & ((\U_HIST|hist[1][1][1]~q\) # ((\U_HIST|idx[0]~1_combout\)))) # (!\U_HIST|idx[1]~0_combout\ & (((\U_HIST|hist[3][1][1]~q\ & !\U_HIST|idx[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[1]~0_combout\,
	datab => \U_HIST|hist[1][1][1]~q\,
	datac => \U_HIST|hist[3][1][1]~q\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux2~11_combout\);

-- Location: LCCOMB_X21_Y13_N4
\U_DISP|Mux2~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~12_combout\ = (\U_DISP|Mux2~11_combout\ & (((\U_HIST|hist[0][1][1]~q\)) # (!\U_HIST|idx[0]~1_combout\))) # (!\U_DISP|Mux2~11_combout\ & (\U_HIST|idx[0]~1_combout\ & (\U_HIST|hist[2][1][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~11_combout\,
	datab => \U_HIST|idx[0]~1_combout\,
	datac => \U_HIST|hist[2][1][1]~q\,
	datad => \U_HIST|hist[0][1][1]~q\,
	combout => \U_DISP|Mux2~12_combout\);

-- Location: LCCOMB_X22_Y13_N4
\U_DISP|Mux2~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~13_combout\ = (\U_DISP|Mux2~2_combout\ & (\Equal0~0_combout\)) # (!\U_DISP|Mux2~2_combout\ & ((\Equal0~0_combout\ & ((\U_BUBBLE|arr[1][1]~q\))) # (!\Equal0~0_combout\ & (\U_DISP|Mux2~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~2_combout\,
	datab => \Equal0~0_combout\,
	datac => \U_DISP|Mux2~12_combout\,
	datad => \U_BUBBLE|arr[1][1]~q\,
	combout => \U_DISP|Mux2~13_combout\);

-- Location: FF_X21_Y13_N15
\U_HIST|hist[4][1][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][1][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][1][1]~q\);

-- Location: LCCOMB_X21_Y13_N14
\U_DISP|Mux2~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~14_combout\ = (\U_DISP|Mux2~2_combout\ & ((\U_DISP|Mux2~13_combout\ & ((\data_mem[1][1]~q\))) # (!\U_DISP|Mux2~13_combout\ & (\U_HIST|hist[4][1][1]~q\)))) # (!\U_DISP|Mux2~2_combout\ & (\U_DISP|Mux2~13_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~2_combout\,
	datab => \U_DISP|Mux2~13_combout\,
	datac => \U_HIST|hist[4][1][1]~q\,
	datad => \data_mem[1][1]~q\,
	combout => \U_DISP|Mux2~14_combout\);

-- Location: LCCOMB_X19_Y12_N6
\U_DISP|Mux2~19\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~19_combout\ = (\U_DISP|sel\(0) & (((\U_DISP|sel\(1)) # (\U_DISP|Mux2~14_combout\)))) # (!\U_DISP|sel\(0) & (\U_DISP|Mux2~18_combout\ & (!\U_DISP|sel\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(0),
	datab => \U_DISP|Mux2~18_combout\,
	datac => \U_DISP|sel\(1),
	datad => \U_DISP|Mux2~14_combout\,
	combout => \U_DISP|Mux2~19_combout\);

-- Location: FF_X19_Y12_N25
\U_HIST|hist[0][3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_BUBBLE|arr[3][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][3][1]~q\);

-- Location: LCCOMB_X19_Y12_N2
\U_HIST|hist[1][3][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][3][1]~feeder_combout\ = \U_HIST|hist[0][3][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][3][1]~q\,
	combout => \U_HIST|hist[1][3][1]~feeder_combout\);

-- Location: FF_X19_Y12_N3
\U_HIST|hist[1][3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][3][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][3][1]~q\);

-- Location: LCCOMB_X19_Y12_N12
\U_HIST|hist[2][3][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][3][1]~feeder_combout\ = \U_HIST|hist[1][3][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][3][1]~q\,
	combout => \U_HIST|hist[2][3][1]~feeder_combout\);

-- Location: FF_X19_Y12_N13
\U_HIST|hist[2][3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][3][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][3][1]~q\);

-- Location: FF_X19_Y12_N5
\U_HIST|hist[3][3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[2][3][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][3][1]~q\);

-- Location: LCCOMB_X19_Y12_N4
\U_DISP|Mux2~20\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~20_combout\ = (\U_HIST|idx[0]~1_combout\ & (((\U_HIST|idx[1]~0_combout\)))) # (!\U_HIST|idx[0]~1_combout\ & ((\U_HIST|idx[1]~0_combout\ & (\U_HIST|hist[1][3][1]~q\)) # (!\U_HIST|idx[1]~0_combout\ & ((\U_HIST|hist[3][3][1]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[1][3][1]~q\,
	datab => \U_HIST|idx[0]~1_combout\,
	datac => \U_HIST|hist[3][3][1]~q\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux2~20_combout\);

-- Location: LCCOMB_X19_Y12_N24
\U_DISP|Mux2~21\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~21_combout\ = (\U_DISP|Mux2~20_combout\ & (((\U_HIST|hist[0][3][1]~q\) # (!\U_HIST|idx[0]~1_combout\)))) # (!\U_DISP|Mux2~20_combout\ & (\U_HIST|hist[2][3][1]~q\ & ((\U_HIST|idx[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~20_combout\,
	datab => \U_HIST|hist[2][3][1]~q\,
	datac => \U_HIST|hist[0][3][1]~q\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux2~21_combout\);

-- Location: LCCOMB_X19_Y12_N16
\U_DISP|Mux2~22\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~22_combout\ = (\U_DISP|Mux2~2_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~2_combout\ & ((\Equal0~0_combout\ & ((\U_BUBBLE|arr[3][1]~q\))) # (!\Equal0~0_combout\ & (\U_DISP|Mux2~21_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~21_combout\,
	datab => \U_BUBBLE|arr[3][1]~q\,
	datac => \U_DISP|Mux2~2_combout\,
	datad => \Equal0~0_combout\,
	combout => \U_DISP|Mux2~22_combout\);

-- Location: FF_X19_Y12_N29
\U_HIST|hist[4][3][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][3][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][3][1]~q\);

-- Location: LCCOMB_X19_Y12_N28
\U_DISP|Mux2~23\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~23_combout\ = (\U_DISP|Mux2~22_combout\ & (((\data_mem[3][1]~q\)) # (!\U_DISP|Mux2~2_combout\))) # (!\U_DISP|Mux2~22_combout\ & (\U_DISP|Mux2~2_combout\ & (\U_HIST|hist[4][3][1]~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~22_combout\,
	datab => \U_DISP|Mux2~2_combout\,
	datac => \U_HIST|hist[4][3][1]~q\,
	datad => \data_mem[3][1]~q\,
	combout => \U_DISP|Mux2~23_combout\);

-- Location: FF_X19_Y12_N11
\U_HIST|hist[0][2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_BUBBLE|arr[2][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][2][1]~q\);

-- Location: LCCOMB_X19_Y12_N18
\U_HIST|hist[1][2][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][2][1]~feeder_combout\ = \U_HIST|hist[0][2][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][2][1]~q\,
	combout => \U_HIST|hist[1][2][1]~feeder_combout\);

-- Location: FF_X19_Y12_N19
\U_HIST|hist[1][2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][2][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][2][1]~q\);

-- Location: LCCOMB_X19_Y12_N8
\U_HIST|hist[2][2][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][2][1]~feeder_combout\ = \U_HIST|hist[1][2][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][2][1]~q\,
	combout => \U_HIST|hist[2][2][1]~feeder_combout\);

-- Location: FF_X19_Y12_N9
\U_HIST|hist[2][2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][2][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][2][1]~q\);

-- Location: LCCOMB_X19_Y12_N14
\U_HIST|hist[3][2][1]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[3][2][1]~feeder_combout\ = \U_HIST|hist[2][2][1]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[2][2][1]~q\,
	combout => \U_HIST|hist[3][2][1]~feeder_combout\);

-- Location: FF_X19_Y12_N15
\U_HIST|hist[3][2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[3][2][1]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][2][1]~q\);

-- Location: FF_X19_Y12_N27
\U_HIST|hist[4][2][1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][2][1]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][2][1]~q\);

-- Location: LCCOMB_X19_Y12_N30
\U_DISP|Mux2~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~7_combout\ = (\U_HIST|idx[0]~1_combout\ & ((\U_HIST|hist[2][2][1]~q\) # ((\U_HIST|idx[1]~0_combout\)))) # (!\U_HIST|idx[0]~1_combout\ & (((\U_HIST|hist[3][2][1]~q\ & !\U_HIST|idx[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[2][2][1]~q\,
	datab => \U_HIST|idx[0]~1_combout\,
	datac => \U_HIST|hist[3][2][1]~q\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux2~7_combout\);

-- Location: LCCOMB_X19_Y12_N10
\U_DISP|Mux2~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~8_combout\ = (\U_DISP|Mux2~7_combout\ & (((\U_HIST|hist[0][2][1]~q\) # (!\U_HIST|idx[1]~0_combout\)))) # (!\U_DISP|Mux2~7_combout\ & (\U_HIST|hist[1][2][1]~q\ & ((\U_HIST|idx[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~7_combout\,
	datab => \U_HIST|hist[1][2][1]~q\,
	datac => \U_HIST|hist[0][2][1]~q\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux2~8_combout\);

-- Location: LCCOMB_X19_Y12_N20
\U_DISP|Mux2~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~9_combout\ = (\U_DISP|Mux2~2_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~2_combout\ & ((\Equal0~0_combout\ & (\U_BUBBLE|arr[2][1]~q\)) # (!\Equal0~0_combout\ & ((\U_DISP|Mux2~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_BUBBLE|arr[2][1]~q\,
	datab => \U_DISP|Mux2~8_combout\,
	datac => \U_DISP|Mux2~2_combout\,
	datad => \Equal0~0_combout\,
	combout => \U_DISP|Mux2~9_combout\);

-- Location: LCCOMB_X19_Y12_N26
\U_DISP|Mux2~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~10_combout\ = (\U_DISP|Mux2~2_combout\ & ((\U_DISP|Mux2~9_combout\ & (\data_mem[2][1]~q\)) # (!\U_DISP|Mux2~9_combout\ & ((\U_HIST|hist[4][2][1]~q\))))) # (!\U_DISP|Mux2~2_combout\ & (((\U_DISP|Mux2~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_mem[2][1]~q\,
	datab => \U_DISP|Mux2~2_combout\,
	datac => \U_HIST|hist[4][2][1]~q\,
	datad => \U_DISP|Mux2~9_combout\,
	combout => \U_DISP|Mux2~10_combout\);

-- Location: LCCOMB_X19_Y12_N22
\U_DISP|Mux2~24\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~24_combout\ = (\U_DISP|Mux2~19_combout\ & ((\U_DISP|Mux2~23_combout\) # ((!\U_DISP|sel\(1))))) # (!\U_DISP|Mux2~19_combout\ & (((\U_DISP|sel\(1) & \U_DISP|Mux2~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101101010001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~19_combout\,
	datab => \U_DISP|Mux2~23_combout\,
	datac => \U_DISP|sel\(1),
	datad => \U_DISP|Mux2~10_combout\,
	combout => \U_DISP|Mux2~24_combout\);

-- Location: LCCOMB_X18_Y12_N14
\U_DISP|Mux2~25\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux2~25_combout\ = (\U_DISP|Mux2~6_combout\ & ((\Equal0~0_combout\ & (input_reg(1))) # (!\Equal0~0_combout\ & ((\U_DISP|Mux2~24_combout\))))) # (!\U_DISP|Mux2~6_combout\ & (((\U_DISP|Mux2~24_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011111110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => input_reg(1),
	datab => \U_DISP|Mux2~6_combout\,
	datac => \Equal0~0_combout\,
	datad => \U_DISP|Mux2~24_combout\,
	combout => \U_DISP|Mux2~25_combout\);

-- Location: LCCOMB_X22_Y13_N24
\U_HIST|hist[0][1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[0][1][0]~feeder_combout\ = \U_BUBBLE|arr[1][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr[1][0]~q\,
	combout => \U_HIST|hist[0][1][0]~feeder_combout\);

-- Location: FF_X22_Y13_N25
\U_HIST|hist[0][1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[0][1][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][1][0]~q\);

-- Location: LCCOMB_X21_Y13_N12
\U_HIST|hist[1][1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][1][0]~feeder_combout\ = \U_HIST|hist[0][1][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][1][0]~q\,
	combout => \U_HIST|hist[1][1][0]~feeder_combout\);

-- Location: FF_X21_Y13_N13
\U_HIST|hist[1][1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][1][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][1][0]~q\);

-- Location: LCCOMB_X21_Y13_N16
\U_HIST|hist[2][1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][1][0]~feeder_combout\ = \U_HIST|hist[1][1][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][1][0]~q\,
	combout => \U_HIST|hist[2][1][0]~feeder_combout\);

-- Location: FF_X21_Y13_N17
\U_HIST|hist[2][1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][1][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][1][0]~q\);

-- Location: LCCOMB_X21_Y13_N22
\U_HIST|hist[3][1][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[3][1][0]~feeder_combout\ = \U_HIST|hist[2][1][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[2][1][0]~q\,
	combout => \U_HIST|hist[3][1][0]~feeder_combout\);

-- Location: FF_X21_Y13_N23
\U_HIST|hist[3][1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[3][1][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][1][0]~q\);

-- Location: FF_X21_Y13_N1
\U_HIST|hist[4][1][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][1][0]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][1][0]~q\);

-- Location: LCCOMB_X21_Y13_N8
\U_DISP|Mux3~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~4_combout\ = (\U_HIST|idx[1]~0_combout\ & ((\U_HIST|hist[1][1][0]~q\) # ((\U_HIST|idx[0]~1_combout\)))) # (!\U_HIST|idx[1]~0_combout\ & (((\U_HIST|hist[3][1][0]~q\ & !\U_HIST|idx[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[1][1][0]~q\,
	datab => \U_HIST|idx[1]~0_combout\,
	datac => \U_HIST|hist[3][1][0]~q\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux3~4_combout\);

-- Location: LCCOMB_X21_Y13_N6
\U_DISP|Mux3~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~5_combout\ = (\U_HIST|idx[0]~1_combout\ & ((\U_DISP|Mux3~4_combout\ & (\U_HIST|hist[0][1][0]~q\)) # (!\U_DISP|Mux3~4_combout\ & ((\U_HIST|hist[2][1][0]~q\))))) # (!\U_HIST|idx[0]~1_combout\ & (((\U_DISP|Mux3~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[0][1][0]~q\,
	datab => \U_HIST|idx[0]~1_combout\,
	datac => \U_DISP|Mux3~4_combout\,
	datad => \U_HIST|hist[2][1][0]~q\,
	combout => \U_DISP|Mux3~5_combout\);

-- Location: LCCOMB_X22_Y13_N6
\U_DISP|Mux3~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~6_combout\ = (\U_DISP|Mux2~2_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~2_combout\ & ((\Equal0~0_combout\ & (\U_BUBBLE|arr[1][0]~q\)) # (!\Equal0~0_combout\ & ((\U_DISP|Mux3~5_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~2_combout\,
	datab => \U_BUBBLE|arr[1][0]~q\,
	datac => \U_DISP|Mux3~5_combout\,
	datad => \Equal0~0_combout\,
	combout => \U_DISP|Mux3~6_combout\);

-- Location: LCCOMB_X21_Y13_N0
\U_DISP|Mux3~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~7_combout\ = (\U_DISP|Mux2~2_combout\ & ((\U_DISP|Mux3~6_combout\ & (\data_mem[1][0]~q\)) # (!\U_DISP|Mux3~6_combout\ & ((\U_HIST|hist[4][1][0]~q\))))) # (!\U_DISP|Mux2~2_combout\ & (((\U_DISP|Mux3~6_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~2_combout\,
	datab => \data_mem[1][0]~q\,
	datac => \U_HIST|hist[4][1][0]~q\,
	datad => \U_DISP|Mux3~6_combout\,
	combout => \U_DISP|Mux3~7_combout\);

-- Location: FF_X19_Y14_N11
\U_HIST|hist[0][0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_BUBBLE|arr[0][0]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][0][0]~q\);

-- Location: LCCOMB_X19_Y14_N2
\U_HIST|hist[1][0][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][0][0]~feeder_combout\ = \U_HIST|hist[0][0][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][0][0]~q\,
	combout => \U_HIST|hist[1][0][0]~feeder_combout\);

-- Location: FF_X19_Y14_N3
\U_HIST|hist[1][0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][0][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][0][0]~q\);

-- Location: LCCOMB_X19_Y14_N6
\U_HIST|hist[2][0][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][0][0]~feeder_combout\ = \U_HIST|hist[1][0][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][0][0]~q\,
	combout => \U_HIST|hist[2][0][0]~feeder_combout\);

-- Location: FF_X19_Y14_N7
\U_HIST|hist[2][0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][0][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][0][0]~q\);

-- Location: FF_X19_Y14_N23
\U_HIST|hist[3][0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[2][0][0]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][0][0]~q\);

-- Location: FF_X19_Y14_N25
\U_HIST|hist[4][0][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][0][0]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][0][0]~q\);

-- Location: LCCOMB_X19_Y14_N22
\U_DISP|Mux3~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~8_combout\ = (\U_HIST|idx[0]~1_combout\ & ((\U_HIST|hist[2][0][0]~q\) # ((\U_HIST|idx[1]~0_combout\)))) # (!\U_HIST|idx[0]~1_combout\ & (((\U_HIST|hist[3][0][0]~q\ & !\U_HIST|idx[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[0]~1_combout\,
	datab => \U_HIST|hist[2][0][0]~q\,
	datac => \U_HIST|hist[3][0][0]~q\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux3~8_combout\);

-- Location: LCCOMB_X19_Y14_N10
\U_DISP|Mux3~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~9_combout\ = (\U_HIST|idx[1]~0_combout\ & ((\U_DISP|Mux3~8_combout\ & (\U_HIST|hist[0][0][0]~q\)) # (!\U_DISP|Mux3~8_combout\ & ((\U_HIST|hist[1][0][0]~q\))))) # (!\U_HIST|idx[1]~0_combout\ & (\U_DISP|Mux3~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[1]~0_combout\,
	datab => \U_DISP|Mux3~8_combout\,
	datac => \U_HIST|hist[0][0][0]~q\,
	datad => \U_HIST|hist[1][0][0]~q\,
	combout => \U_DISP|Mux3~9_combout\);

-- Location: LCCOMB_X19_Y14_N4
\U_DISP|Mux3~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~10_combout\ = (\U_DISP|Mux2~4_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~4_combout\ & ((\Equal0~0_combout\ & (\U_BUBBLE|arr[0][0]~q\)) # (!\Equal0~0_combout\ & ((\U_DISP|Mux3~9_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~4_combout\,
	datab => \U_BUBBLE|arr[0][0]~q\,
	datac => \Equal0~0_combout\,
	datad => \U_DISP|Mux3~9_combout\,
	combout => \U_DISP|Mux3~10_combout\);

-- Location: LCCOMB_X19_Y14_N24
\U_DISP|Mux3~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~11_combout\ = (\U_DISP|Mux2~4_combout\ & ((\U_DISP|Mux3~10_combout\ & (\data_mem[0][0]~q\)) # (!\U_DISP|Mux3~10_combout\ & ((\U_HIST|hist[4][0][0]~q\))))) # (!\U_DISP|Mux2~4_combout\ & (((\U_DISP|Mux3~10_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~4_combout\,
	datab => \data_mem[0][0]~q\,
	datac => \U_HIST|hist[4][0][0]~q\,
	datad => \U_DISP|Mux3~10_combout\,
	combout => \U_DISP|Mux3~11_combout\);

-- Location: LCCOMB_X19_Y13_N12
\U_DISP|Mux3~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~12_combout\ = (\U_DISP|sel\(0) & ((\U_DISP|sel\(1)) # ((\U_DISP|Mux3~7_combout\)))) # (!\U_DISP|sel\(0) & (!\U_DISP|sel\(1) & ((\U_DISP|Mux3~11_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(0),
	datab => \U_DISP|sel\(1),
	datac => \U_DISP|Mux3~7_combout\,
	datad => \U_DISP|Mux3~11_combout\,
	combout => \U_DISP|Mux3~12_combout\);

-- Location: FF_X19_Y13_N3
\U_HIST|hist[0][3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_BUBBLE|arr[3][0]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][3][0]~q\);

-- Location: LCCOMB_X19_Y13_N16
\U_HIST|hist[1][3][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][3][0]~feeder_combout\ = \U_HIST|hist[0][3][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][3][0]~q\,
	combout => \U_HIST|hist[1][3][0]~feeder_combout\);

-- Location: FF_X19_Y13_N17
\U_HIST|hist[1][3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][3][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][3][0]~q\);

-- Location: LCCOMB_X19_Y13_N20
\U_HIST|hist[2][3][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][3][0]~feeder_combout\ = \U_HIST|hist[1][3][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][3][0]~q\,
	combout => \U_HIST|hist[2][3][0]~feeder_combout\);

-- Location: FF_X19_Y13_N21
\U_HIST|hist[2][3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][3][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][3][0]~q\);

-- Location: LCCOMB_X19_Y13_N26
\U_HIST|hist[3][3][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[3][3][0]~feeder_combout\ = \U_HIST|hist[2][3][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[2][3][0]~q\,
	combout => \U_HIST|hist[3][3][0]~feeder_combout\);

-- Location: FF_X19_Y13_N27
\U_HIST|hist[3][3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[3][3][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][3][0]~q\);

-- Location: LCCOMB_X19_Y13_N10
\U_DISP|Mux3~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~13_combout\ = (\U_HIST|idx[0]~1_combout\ & (((\U_HIST|idx[1]~0_combout\)))) # (!\U_HIST|idx[0]~1_combout\ & ((\U_HIST|idx[1]~0_combout\ & (\U_HIST|hist[1][3][0]~q\)) # (!\U_HIST|idx[1]~0_combout\ & ((\U_HIST|hist[3][3][0]~q\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[0]~1_combout\,
	datab => \U_HIST|hist[1][3][0]~q\,
	datac => \U_HIST|hist[3][3][0]~q\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux3~13_combout\);

-- Location: LCCOMB_X19_Y13_N2
\U_DISP|Mux3~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~14_combout\ = (\U_HIST|idx[0]~1_combout\ & ((\U_DISP|Mux3~13_combout\ & ((\U_HIST|hist[0][3][0]~q\))) # (!\U_DISP|Mux3~13_combout\ & (\U_HIST|hist[2][3][0]~q\)))) # (!\U_HIST|idx[0]~1_combout\ & (((\U_DISP|Mux3~13_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[0]~1_combout\,
	datab => \U_HIST|hist[2][3][0]~q\,
	datac => \U_HIST|hist[0][3][0]~q\,
	datad => \U_DISP|Mux3~13_combout\,
	combout => \U_DISP|Mux3~14_combout\);

-- Location: LCCOMB_X22_Y13_N12
\U_DISP|Mux3~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~15_combout\ = (\U_DISP|Mux2~2_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~2_combout\ & ((\Equal0~0_combout\ & (\U_BUBBLE|arr[3][0]~q\)) # (!\Equal0~0_combout\ & ((\U_DISP|Mux3~14_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~2_combout\,
	datab => \U_BUBBLE|arr[3][0]~q\,
	datac => \U_DISP|Mux3~14_combout\,
	datad => \Equal0~0_combout\,
	combout => \U_DISP|Mux3~15_combout\);

-- Location: FF_X19_Y13_N15
\U_HIST|hist[4][3][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][3][0]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][3][0]~q\);

-- Location: LCCOMB_X19_Y13_N14
\U_DISP|Mux3~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~16_combout\ = (\U_DISP|Mux3~15_combout\ & ((\data_mem[3][0]~q\) # ((!\U_DISP|Mux2~2_combout\)))) # (!\U_DISP|Mux3~15_combout\ & (((\U_HIST|hist[4][3][0]~q\ & \U_DISP|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux3~15_combout\,
	datab => \data_mem[3][0]~q\,
	datac => \U_HIST|hist[4][3][0]~q\,
	datad => \U_DISP|Mux2~2_combout\,
	combout => \U_DISP|Mux3~16_combout\);

-- Location: LCCOMB_X19_Y13_N28
\U_HIST|hist[0][2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[0][2][0]~feeder_combout\ = \U_BUBBLE|arr[2][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUBBLE|arr[2][0]~q\,
	combout => \U_HIST|hist[0][2][0]~feeder_combout\);

-- Location: FF_X19_Y13_N29
\U_HIST|hist[0][2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[0][2][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][2][0]~q\);

-- Location: LCCOMB_X19_Y13_N18
\U_HIST|hist[1][2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][2][0]~feeder_combout\ = \U_HIST|hist[0][2][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][2][0]~q\,
	combout => \U_HIST|hist[1][2][0]~feeder_combout\);

-- Location: FF_X19_Y13_N19
\U_HIST|hist[1][2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][2][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][2][0]~q\);

-- Location: LCCOMB_X19_Y13_N6
\U_HIST|hist[2][2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][2][0]~feeder_combout\ = \U_HIST|hist[1][2][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][2][0]~q\,
	combout => \U_HIST|hist[2][2][0]~feeder_combout\);

-- Location: FF_X19_Y13_N7
\U_HIST|hist[2][2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][2][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][2][0]~q\);

-- Location: LCCOMB_X19_Y13_N8
\U_HIST|hist[3][2][0]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[3][2][0]~feeder_combout\ = \U_HIST|hist[2][2][0]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[2][2][0]~q\,
	combout => \U_HIST|hist[3][2][0]~feeder_combout\);

-- Location: FF_X19_Y13_N9
\U_HIST|hist[3][2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[3][2][0]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][2][0]~q\);

-- Location: LCCOMB_X19_Y13_N4
\U_DISP|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~0_combout\ = (\U_HIST|idx[0]~1_combout\ & ((\U_HIST|hist[2][2][0]~q\) # ((\U_HIST|idx[1]~0_combout\)))) # (!\U_HIST|idx[0]~1_combout\ & (((\U_HIST|hist[3][2][0]~q\ & !\U_HIST|idx[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000010101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[2][2][0]~q\,
	datab => \U_HIST|hist[3][2][0]~q\,
	datac => \U_HIST|idx[0]~1_combout\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux3~0_combout\);

-- Location: LCCOMB_X19_Y13_N22
\U_DISP|Mux3~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~1_combout\ = (\U_HIST|idx[1]~0_combout\ & ((\U_DISP|Mux3~0_combout\ & ((\U_HIST|hist[0][2][0]~q\))) # (!\U_DISP|Mux3~0_combout\ & (\U_HIST|hist[1][2][0]~q\)))) # (!\U_HIST|idx[1]~0_combout\ & (((\U_DISP|Mux3~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111100001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[1]~0_combout\,
	datab => \U_HIST|hist[1][2][0]~q\,
	datac => \U_DISP|Mux3~0_combout\,
	datad => \U_HIST|hist[0][2][0]~q\,
	combout => \U_DISP|Mux3~1_combout\);

-- Location: LCCOMB_X19_Y13_N0
\U_DISP|Mux3~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~2_combout\ = (\U_DISP|Mux2~2_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~2_combout\ & ((\Equal0~0_combout\ & ((\U_BUBBLE|arr[2][0]~q\))) # (!\Equal0~0_combout\ & (\U_DISP|Mux3~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux3~1_combout\,
	datab => \U_DISP|Mux2~2_combout\,
	datac => \U_BUBBLE|arr[2][0]~q\,
	datad => \Equal0~0_combout\,
	combout => \U_DISP|Mux3~2_combout\);

-- Location: FF_X19_Y13_N25
\U_HIST|hist[4][2][0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][2][0]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][2][0]~q\);

-- Location: LCCOMB_X19_Y13_N24
\U_DISP|Mux3~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~3_combout\ = (\U_DISP|Mux3~2_combout\ & ((\data_mem[2][0]~q\) # ((!\U_DISP|Mux2~2_combout\)))) # (!\U_DISP|Mux3~2_combout\ & (((\U_HIST|hist[4][2][0]~q\ & \U_DISP|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_mem[2][0]~q\,
	datab => \U_DISP|Mux3~2_combout\,
	datac => \U_HIST|hist[4][2][0]~q\,
	datad => \U_DISP|Mux2~2_combout\,
	combout => \U_DISP|Mux3~3_combout\);

-- Location: LCCOMB_X19_Y13_N30
\U_DISP|Mux3~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~17_combout\ = (\U_DISP|Mux3~12_combout\ & (((\U_DISP|Mux3~16_combout\)) # (!\U_DISP|sel\(1)))) # (!\U_DISP|Mux3~12_combout\ & (\U_DISP|sel\(1) & ((\U_DISP|Mux3~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux3~12_combout\,
	datab => \U_DISP|sel\(1),
	datac => \U_DISP|Mux3~16_combout\,
	datad => \U_DISP|Mux3~3_combout\,
	combout => \U_DISP|Mux3~17_combout\);

-- Location: LCCOMB_X17_Y12_N24
\U_DISP|Mux3~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux3~18_combout\ = (\U_DISP|Mux2~6_combout\ & ((\Equal0~0_combout\ & (input_reg(0))) # (!\Equal0~0_combout\ & ((\U_DISP|Mux3~17_combout\))))) # (!\U_DISP|Mux2~6_combout\ & (((\U_DISP|Mux3~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~6_combout\,
	datab => input_reg(0),
	datac => \U_DISP|Mux3~17_combout\,
	datad => \Equal0~0_combout\,
	combout => \U_DISP|Mux3~18_combout\);

-- Location: LCCOMB_X17_Y14_N6
\U_HIST|hist[0][1][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[0][1][2]~feeder_combout\ = \U_BUBBLE|arr[1][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_BUBBLE|arr[1][2]~q\,
	combout => \U_HIST|hist[0][1][2]~feeder_combout\);

-- Location: FF_X17_Y14_N7
\U_HIST|hist[0][1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[0][1][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][1][2]~q\);

-- Location: LCCOMB_X18_Y14_N16
\U_HIST|hist[1][1][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][1][2]~feeder_combout\ = \U_HIST|hist[0][1][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_HIST|hist[0][1][2]~q\,
	combout => \U_HIST|hist[1][1][2]~feeder_combout\);

-- Location: FF_X18_Y14_N17
\U_HIST|hist[1][1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][1][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][1][2]~q\);

-- Location: LCCOMB_X18_Y14_N26
\U_HIST|hist[2][1][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][1][2]~feeder_combout\ = \U_HIST|hist[1][1][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][1][2]~q\,
	combout => \U_HIST|hist[2][1][2]~feeder_combout\);

-- Location: FF_X18_Y14_N27
\U_HIST|hist[2][1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][1][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][1][2]~q\);

-- Location: LCCOMB_X18_Y14_N6
\U_HIST|hist[3][1][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[3][1][2]~feeder_combout\ = \U_HIST|hist[2][1][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_HIST|hist[2][1][2]~q\,
	combout => \U_HIST|hist[3][1][2]~feeder_combout\);

-- Location: FF_X18_Y14_N7
\U_HIST|hist[3][1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[3][1][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][1][2]~q\);

-- Location: LCCOMB_X17_Y14_N4
\U_DISP|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~0_combout\ = (\U_HIST|idx[1]~0_combout\ & (((\U_HIST|hist[1][1][2]~q\) # (\U_HIST|idx[0]~1_combout\)))) # (!\U_HIST|idx[1]~0_combout\ & (\U_HIST|hist[3][1][2]~q\ & ((!\U_HIST|idx[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[3][1][2]~q\,
	datab => \U_HIST|hist[1][1][2]~q\,
	datac => \U_HIST|idx[1]~0_combout\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux1~0_combout\);

-- Location: LCCOMB_X17_Y14_N20
\U_DISP|Mux1~1\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~1_combout\ = (\U_DISP|Mux1~0_combout\ & ((\U_HIST|hist[0][1][2]~q\) # ((!\U_HIST|idx[0]~1_combout\)))) # (!\U_DISP|Mux1~0_combout\ & (((\U_HIST|hist[2][1][2]~q\ & \U_HIST|idx[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[0][1][2]~q\,
	datab => \U_HIST|hist[2][1][2]~q\,
	datac => \U_DISP|Mux1~0_combout\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux1~1_combout\);

-- Location: LCCOMB_X17_Y14_N10
\U_DISP|Mux1~2\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~2_combout\ = (\U_DISP|Mux2~2_combout\ & (((\Equal0~0_combout\)))) # (!\U_DISP|Mux2~2_combout\ & ((\Equal0~0_combout\ & ((\U_BUBBLE|arr[1][2]~q\))) # (!\Equal0~0_combout\ & (\U_DISP|Mux1~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~2_combout\,
	datab => \U_DISP|Mux1~1_combout\,
	datac => \Equal0~0_combout\,
	datad => \U_BUBBLE|arr[1][2]~q\,
	combout => \U_DISP|Mux1~2_combout\);

-- Location: LCCOMB_X18_Y14_N8
\U_HIST|hist[4][1][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[4][1][2]~feeder_combout\ = \U_HIST|hist[3][1][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[3][1][2]~q\,
	combout => \U_HIST|hist[4][1][2]~feeder_combout\);

-- Location: FF_X18_Y14_N9
\U_HIST|hist[4][1][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[4][1][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][1][2]~q\);

-- Location: LCCOMB_X17_Y14_N12
\U_DISP|Mux1~3\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~3_combout\ = (\U_DISP|Mux1~2_combout\ & (((\data_mem[1][2]~q\) # (!\U_DISP|Mux2~2_combout\)))) # (!\U_DISP|Mux1~2_combout\ & (\U_HIST|hist[4][1][2]~q\ & ((\U_DISP|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux1~2_combout\,
	datab => \U_HIST|hist[4][1][2]~q\,
	datac => \data_mem[1][2]~q\,
	datad => \U_DISP|Mux2~2_combout\,
	combout => \U_DISP|Mux1~3_combout\);

-- Location: LCCOMB_X18_Y14_N14
\U_HIST|hist[0][2][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[0][2][2]~feeder_combout\ = \U_BUBBLE|arr[2][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUBBLE|arr[2][2]~q\,
	combout => \U_HIST|hist[0][2][2]~feeder_combout\);

-- Location: FF_X18_Y14_N15
\U_HIST|hist[0][2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[0][2][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][2][2]~q\);

-- Location: LCCOMB_X19_Y14_N20
\U_HIST|hist[1][2][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][2][2]~feeder_combout\ = \U_HIST|hist[0][2][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][2][2]~q\,
	combout => \U_HIST|hist[1][2][2]~feeder_combout\);

-- Location: FF_X19_Y14_N21
\U_HIST|hist[1][2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][2][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][2][2]~q\);

-- Location: LCCOMB_X19_Y14_N8
\U_HIST|hist[2][2][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][2][2]~feeder_combout\ = \U_HIST|hist[1][2][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][2][2]~q\,
	combout => \U_HIST|hist[2][2][2]~feeder_combout\);

-- Location: FF_X19_Y14_N9
\U_HIST|hist[2][2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][2][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][2][2]~q\);

-- Location: FF_X19_Y14_N31
\U_HIST|hist[3][2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[2][2][2]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][2][2]~q\);

-- Location: LCCOMB_X19_Y14_N30
\U_DISP|Mux1~4\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~4_combout\ = (\U_HIST|idx[0]~1_combout\ & ((\U_HIST|hist[2][2][2]~q\) # ((\U_HIST|idx[1]~0_combout\)))) # (!\U_HIST|idx[0]~1_combout\ & (((\U_HIST|hist[3][2][2]~q\ & !\U_HIST|idx[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[0]~1_combout\,
	datab => \U_HIST|hist[2][2][2]~q\,
	datac => \U_HIST|hist[3][2][2]~q\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux1~4_combout\);

-- Location: LCCOMB_X19_Y14_N14
\U_DISP|Mux1~5\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~5_combout\ = (\U_DISP|Mux1~4_combout\ & ((\U_HIST|hist[0][2][2]~q\) # ((!\U_HIST|idx[1]~0_combout\)))) # (!\U_DISP|Mux1~4_combout\ & (((\U_HIST|hist[1][2][2]~q\ & \U_HIST|idx[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[0][2][2]~q\,
	datab => \U_HIST|hist[1][2][2]~q\,
	datac => \U_DISP|Mux1~4_combout\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux1~5_combout\);

-- Location: LCCOMB_X18_Y13_N8
\U_DISP|Mux1~6\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~6_combout\ = (\Equal0~0_combout\ & (((\U_DISP|Mux2~2_combout\) # (\U_BUBBLE|arr[2][2]~q\)))) # (!\Equal0~0_combout\ & (\U_DISP|Mux1~5_combout\ & (!\U_DISP|Mux2~2_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111010100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \U_DISP|Mux1~5_combout\,
	datac => \U_DISP|Mux2~2_combout\,
	datad => \U_BUBBLE|arr[2][2]~q\,
	combout => \U_DISP|Mux1~6_combout\);

-- Location: FF_X18_Y14_N13
\U_HIST|hist[4][2][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][2][2]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][2][2]~q\);

-- Location: LCCOMB_X18_Y14_N12
\U_DISP|Mux1~7\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~7_combout\ = (\U_DISP|Mux1~6_combout\ & ((\data_mem[2][2]~q\) # ((!\U_DISP|Mux2~2_combout\)))) # (!\U_DISP|Mux1~6_combout\ & (((\U_HIST|hist[4][2][2]~q\ & \U_DISP|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100011001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \data_mem[2][2]~q\,
	datab => \U_DISP|Mux1~6_combout\,
	datac => \U_HIST|hist[4][2][2]~q\,
	datad => \U_DISP|Mux2~2_combout\,
	combout => \U_DISP|Mux1~7_combout\);

-- Location: FF_X19_Y14_N17
\U_HIST|hist[0][0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_BUBBLE|arr[0][2]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][0][2]~q\);

-- Location: LCCOMB_X19_Y14_N12
\U_HIST|hist[1][0][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][0][2]~feeder_combout\ = \U_HIST|hist[0][0][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][0][2]~q\,
	combout => \U_HIST|hist[1][0][2]~feeder_combout\);

-- Location: FF_X19_Y14_N13
\U_HIST|hist[1][0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][0][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][0][2]~q\);

-- Location: LCCOMB_X19_Y14_N26
\U_HIST|hist[2][0][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][0][2]~feeder_combout\ = \U_HIST|hist[1][0][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][0][2]~q\,
	combout => \U_HIST|hist[2][0][2]~feeder_combout\);

-- Location: FF_X19_Y14_N27
\U_HIST|hist[2][0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][0][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][0][2]~q\);

-- Location: FF_X19_Y14_N1
\U_HIST|hist[3][0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[2][0][2]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][0][2]~q\);

-- Location: LCCOMB_X19_Y14_N0
\U_DISP|Mux1~8\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~8_combout\ = (\U_HIST|idx[0]~1_combout\ & ((\U_HIST|hist[2][0][2]~q\) # ((\U_HIST|idx[1]~0_combout\)))) # (!\U_HIST|idx[0]~1_combout\ & (((\U_HIST|hist[3][0][2]~q\ & !\U_HIST|idx[1]~0_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110010111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|hist[2][0][2]~q\,
	datab => \U_HIST|idx[0]~1_combout\,
	datac => \U_HIST|hist[3][0][2]~q\,
	datad => \U_HIST|idx[1]~0_combout\,
	combout => \U_DISP|Mux1~8_combout\);

-- Location: LCCOMB_X19_Y14_N16
\U_DISP|Mux1~9\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~9_combout\ = (\U_HIST|idx[1]~0_combout\ & ((\U_DISP|Mux1~8_combout\ & (\U_HIST|hist[0][0][2]~q\)) # (!\U_DISP|Mux1~8_combout\ & ((\U_HIST|hist[1][0][2]~q\))))) # (!\U_HIST|idx[1]~0_combout\ & (\U_DISP|Mux1~8_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011011000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[1]~0_combout\,
	datab => \U_DISP|Mux1~8_combout\,
	datac => \U_HIST|hist[0][0][2]~q\,
	datad => \U_HIST|hist[1][0][2]~q\,
	combout => \U_DISP|Mux1~9_combout\);

-- Location: LCCOMB_X19_Y14_N18
\U_DISP|Mux1~10\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~10_combout\ = (\Equal0~0_combout\ & ((\U_BUBBLE|arr[0][2]~q\) # ((\U_DISP|Mux2~4_combout\)))) # (!\Equal0~0_combout\ & (((!\U_DISP|Mux2~4_combout\ & \U_DISP|Mux1~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010110110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \Equal0~0_combout\,
	datab => \U_BUBBLE|arr[0][2]~q\,
	datac => \U_DISP|Mux2~4_combout\,
	datad => \U_DISP|Mux1~9_combout\,
	combout => \U_DISP|Mux1~10_combout\);

-- Location: FF_X19_Y14_N29
\U_HIST|hist[4][0][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][0][2]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][0][2]~q\);

-- Location: LCCOMB_X19_Y14_N28
\U_DISP|Mux1~11\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~11_combout\ = (\U_DISP|Mux2~4_combout\ & ((\U_DISP|Mux1~10_combout\ & ((\data_mem[0][2]~q\))) # (!\U_DISP|Mux1~10_combout\ & (\U_HIST|hist[4][0][2]~q\)))) # (!\U_DISP|Mux2~4_combout\ & (\U_DISP|Mux1~10_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110001100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~4_combout\,
	datab => \U_DISP|Mux1~10_combout\,
	datac => \U_HIST|hist[4][0][2]~q\,
	datad => \data_mem[0][2]~q\,
	combout => \U_DISP|Mux1~11_combout\);

-- Location: LCCOMB_X17_Y14_N2
\U_DISP|Mux1~12\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~12_combout\ = (\U_DISP|sel\(0) & (((\U_DISP|sel\(1))))) # (!\U_DISP|sel\(0) & ((\U_DISP|sel\(1) & (\U_DISP|Mux1~7_combout\)) # (!\U_DISP|sel\(1) & ((\U_DISP|Mux1~11_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110010111100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(0),
	datab => \U_DISP|Mux1~7_combout\,
	datac => \U_DISP|sel\(1),
	datad => \U_DISP|Mux1~11_combout\,
	combout => \U_DISP|Mux1~12_combout\);

-- Location: LCCOMB_X18_Y14_N22
\U_HIST|hist[0][3][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[0][3][2]~feeder_combout\ = \U_BUBBLE|arr[3][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \U_BUBBLE|arr[3][2]~q\,
	combout => \U_HIST|hist[0][3][2]~feeder_combout\);

-- Location: FF_X18_Y14_N23
\U_HIST|hist[0][3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[0][3][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[0][3][2]~q\);

-- Location: LCCOMB_X17_Y14_N8
\U_HIST|hist[1][3][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[1][3][2]~feeder_combout\ = \U_HIST|hist[0][3][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[0][3][2]~q\,
	combout => \U_HIST|hist[1][3][2]~feeder_combout\);

-- Location: FF_X17_Y14_N9
\U_HIST|hist[1][3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[1][3][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[1][3][2]~q\);

-- Location: LCCOMB_X18_Y14_N10
\U_HIST|hist[2][3][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[2][3][2]~feeder_combout\ = \U_HIST|hist[1][3][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[1][3][2]~q\,
	combout => \U_HIST|hist[2][3][2]~feeder_combout\);

-- Location: FF_X18_Y14_N11
\U_HIST|hist[2][3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[2][3][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[2][3][2]~q\);

-- Location: LCCOMB_X18_Y14_N4
\U_HIST|hist[3][3][2]~feeder\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_HIST|hist[3][3][2]~feeder_combout\ = \U_HIST|hist[2][3][2]~q\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \U_HIST|hist[2][3][2]~q\,
	combout => \U_HIST|hist[3][3][2]~feeder_combout\);

-- Location: FF_X18_Y14_N5
\U_HIST|hist[3][3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	d => \U_HIST|hist[3][3][2]~feeder_combout\,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[3][3][2]~q\);

-- Location: FF_X18_Y14_N29
\U_HIST|hist[4][3][2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \clk~inputclkctrl_outclk\,
	asdata => \U_HIST|hist[3][3][2]~q\,
	sload => VCC,
	ena => \save_pulse~combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \U_HIST|hist[4][3][2]~q\);

-- Location: LCCOMB_X17_Y14_N26
\U_DISP|Mux1~13\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~13_combout\ = (\U_HIST|idx[1]~0_combout\ & ((\U_HIST|hist[1][3][2]~q\) # ((\U_HIST|idx[0]~1_combout\)))) # (!\U_HIST|idx[1]~0_combout\ & (((\U_HIST|hist[3][3][2]~q\ & !\U_HIST|idx[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_HIST|idx[1]~0_combout\,
	datab => \U_HIST|hist[1][3][2]~q\,
	datac => \U_HIST|hist[3][3][2]~q\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux1~13_combout\);

-- Location: LCCOMB_X17_Y14_N16
\U_DISP|Mux1~14\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~14_combout\ = (\U_DISP|Mux1~13_combout\ & ((\U_HIST|hist[0][3][2]~q\) # ((!\U_HIST|idx[0]~1_combout\)))) # (!\U_DISP|Mux1~13_combout\ & (((\U_HIST|hist[2][3][2]~q\ & \U_HIST|idx[0]~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100010101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux1~13_combout\,
	datab => \U_HIST|hist[0][3][2]~q\,
	datac => \U_HIST|hist[2][3][2]~q\,
	datad => \U_HIST|idx[0]~1_combout\,
	combout => \U_DISP|Mux1~14_combout\);

-- Location: LCCOMB_X18_Y14_N20
\U_DISP|Mux1~15\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~15_combout\ = (\Equal0~0_combout\ & (((\U_BUBBLE|arr[3][2]~q\) # (\U_DISP|Mux2~2_combout\)))) # (!\Equal0~0_combout\ & (\U_DISP|Mux1~14_combout\ & ((!\U_DISP|Mux2~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110011100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux1~14_combout\,
	datab => \Equal0~0_combout\,
	datac => \U_BUBBLE|arr[3][2]~q\,
	datad => \U_DISP|Mux2~2_combout\,
	combout => \U_DISP|Mux1~15_combout\);

-- Location: LCCOMB_X18_Y14_N28
\U_DISP|Mux1~16\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~16_combout\ = (\U_DISP|Mux2~2_combout\ & ((\U_DISP|Mux1~15_combout\ & (\data_mem[3][2]~q\)) # (!\U_DISP|Mux1~15_combout\ & ((\U_HIST|hist[4][3][2]~q\))))) # (!\U_DISP|Mux2~2_combout\ & (((\U_DISP|Mux1~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux2~2_combout\,
	datab => \data_mem[3][2]~q\,
	datac => \U_HIST|hist[4][3][2]~q\,
	datad => \U_DISP|Mux1~15_combout\,
	combout => \U_DISP|Mux1~16_combout\);

-- Location: LCCOMB_X17_Y14_N22
\U_DISP|Mux1~17\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~17_combout\ = (\U_DISP|Mux1~12_combout\ & (((\U_DISP|Mux1~16_combout\) # (!\U_DISP|sel\(0))))) # (!\U_DISP|Mux1~12_combout\ & (\U_DISP|Mux1~3_combout\ & (\U_DISP|sel\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110110000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux1~3_combout\,
	datab => \U_DISP|Mux1~12_combout\,
	datac => \U_DISP|sel\(0),
	datad => \U_DISP|Mux1~16_combout\,
	combout => \U_DISP|Mux1~17_combout\);

-- Location: LCCOMB_X18_Y12_N16
\U_DISP|Mux1~18\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux1~18_combout\ = (\U_DISP|Mux2~6_combout\ & ((\Equal0~0_combout\ & ((input_reg(2)))) # (!\Equal0~0_combout\ & (\U_DISP|Mux1~17_combout\)))) # (!\U_DISP|Mux2~6_combout\ & (\U_DISP|Mux1~17_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|Mux1~17_combout\,
	datab => \U_DISP|Mux2~6_combout\,
	datac => \Equal0~0_combout\,
	datad => input_reg(2),
	combout => \U_DISP|Mux1~18_combout\);

-- Location: LCCOMB_X17_Y21_N12
\U_DISP|U_DEC|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|U_DEC|Mux6~0_combout\ = (!\U_DISP|Mux2~25_combout\ & (\U_DISP|Mux3~18_combout\ $ (\U_DISP|Mux1~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Mux2~25_combout\,
	datac => \U_DISP|Mux3~18_combout\,
	datad => \U_DISP|Mux1~18_combout\,
	combout => \U_DISP|U_DEC|Mux6~0_combout\);

-- Location: LCCOMB_X17_Y21_N2
\U_DISP|U_DEC|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|U_DEC|Mux5~0_combout\ = (\U_DISP|Mux1~18_combout\ & (\U_DISP|Mux2~25_combout\ $ (\U_DISP|Mux3~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Mux2~25_combout\,
	datac => \U_DISP|Mux3~18_combout\,
	datad => \U_DISP|Mux1~18_combout\,
	combout => \U_DISP|U_DEC|Mux5~0_combout\);

-- Location: LCCOMB_X17_Y21_N0
\U_DISP|U_DEC|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|U_DEC|Mux4~0_combout\ = (\U_DISP|Mux2~25_combout\ & (!\U_DISP|Mux3~18_combout\ & !\U_DISP|Mux1~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Mux2~25_combout\,
	datac => \U_DISP|Mux3~18_combout\,
	datad => \U_DISP|Mux1~18_combout\,
	combout => \U_DISP|U_DEC|Mux4~0_combout\);

-- Location: LCCOMB_X17_Y21_N22
\U_DISP|U_DEC|Mux3~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|U_DEC|Mux3~0_combout\ = (\U_DISP|Mux2~25_combout\ & (\U_DISP|Mux3~18_combout\ & \U_DISP|Mux1~18_combout\)) # (!\U_DISP|Mux2~25_combout\ & (\U_DISP|Mux3~18_combout\ $ (\U_DISP|Mux1~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Mux2~25_combout\,
	datac => \U_DISP|Mux3~18_combout\,
	datad => \U_DISP|Mux1~18_combout\,
	combout => \U_DISP|U_DEC|Mux3~0_combout\);

-- Location: LCCOMB_X17_Y21_N20
\U_DISP|U_DEC|Mux2~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|U_DEC|Mux2~0_combout\ = (\U_DISP|Mux3~18_combout\) # ((!\U_DISP|Mux2~25_combout\ & \U_DISP|Mux1~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Mux2~25_combout\,
	datac => \U_DISP|Mux3~18_combout\,
	datad => \U_DISP|Mux1~18_combout\,
	combout => \U_DISP|U_DEC|Mux2~0_combout\);

-- Location: LCCOMB_X17_Y21_N10
\U_DISP|U_DEC|Mux1~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|U_DEC|Mux1~0_combout\ = (\U_DISP|Mux2~25_combout\ & ((\U_DISP|Mux3~18_combout\) # (!\U_DISP|Mux1~18_combout\))) # (!\U_DISP|Mux2~25_combout\ & (\U_DISP|Mux3~18_combout\ & !\U_DISP|Mux1~18_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Mux2~25_combout\,
	datac => \U_DISP|Mux3~18_combout\,
	datad => \U_DISP|Mux1~18_combout\,
	combout => \U_DISP|U_DEC|Mux1~0_combout\);

-- Location: LCCOMB_X17_Y21_N8
\U_DISP|U_DEC|Mux0~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|U_DEC|Mux0~0_combout\ = (\U_DISP|Mux2~25_combout\ & (\U_DISP|Mux3~18_combout\ & \U_DISP|Mux1~18_combout\)) # (!\U_DISP|Mux2~25_combout\ & ((!\U_DISP|Mux1~18_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100000000110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \U_DISP|Mux2~25_combout\,
	datac => \U_DISP|Mux3~18_combout\,
	datad => \U_DISP|Mux1~18_combout\,
	combout => \U_DISP|U_DEC|Mux0~0_combout\);

-- Location: LCCOMB_X14_Y23_N8
\U_DISP|Mux7~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux7~0_combout\ = (\U_DISP|sel\(1)) # (\U_DISP|sel\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(1),
	datac => \U_DISP|sel\(0),
	combout => \U_DISP|Mux7~0_combout\);

-- Location: LCCOMB_X14_Y23_N10
\U_DISP|Mux6~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux6~0_combout\ = (\U_DISP|sel\(1)) # (!\U_DISP|sel\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110101111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(1),
	datac => \U_DISP|sel\(0),
	combout => \U_DISP|Mux6~0_combout\);

-- Location: LCCOMB_X14_Y23_N0
\U_DISP|Mux5~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux5~0_combout\ = (\U_DISP|sel\(0)) # (!\U_DISP|sel\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010111110101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(1),
	datac => \U_DISP|sel\(0),
	combout => \U_DISP|Mux5~0_combout\);

-- Location: LCCOMB_X14_Y23_N2
\U_DISP|Mux4~0\ : cycloneive_lcell_comb
-- Equation(s):
-- \U_DISP|Mux4~0_combout\ = (!\U_DISP|sel\(0)) # (!\U_DISP|sel\(1))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111101011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \U_DISP|sel\(1),
	datac => \U_DISP|sel\(0),
	combout => \U_DISP|Mux4~0_combout\);

ww_segments(0) <= \segments[0]~output_o\;

ww_segments(1) <= \segments[1]~output_o\;

ww_segments(2) <= \segments[2]~output_o\;

ww_segments(3) <= \segments[3]~output_o\;

ww_segments(4) <= \segments[4]~output_o\;

ww_segments(5) <= \segments[5]~output_o\;

ww_segments(6) <= \segments[6]~output_o\;

ww_T(0) <= \T[0]~output_o\;

ww_T(1) <= \T[1]~output_o\;

ww_T(2) <= \T[2]~output_o\;

ww_T(3) <= \T[3]~output_o\;

ww_led(0) <= \led[0]~output_o\;

ww_led(1) <= \led[1]~output_o\;

ww_led(2) <= \led[2]~output_o\;

ww_led(3) <= \led[3]~output_o\;
END structure;


