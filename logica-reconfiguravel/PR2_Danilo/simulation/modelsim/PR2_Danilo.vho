-- Copyright (C) 2020  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 20.1.1 Build 720 11/11/2020 SJ Lite Edition"

-- DATE "06/18/2026 16:01:58"

-- 
-- Device: Altera 10M50DAF484C7G Package FBGA484
-- 

-- 
-- This VHDL file should be used for ModelSim-Altera (VHDL) only
-- 

LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	hard_block IS
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic
	);
END hard_block;

-- Design Ports Information
-- ~ALTERA_TMS~	=>  Location: PIN_H2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TCK~	=>  Location: PIN_G2,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDI~	=>  Location: PIN_L4,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_TDO~	=>  Location: PIN_M5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_CONFIG_SEL~	=>  Location: PIN_H10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- ~ALTERA_nCONFIG~	=>  Location: PIN_H9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_nSTATUS~	=>  Location: PIN_G9,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default
-- ~ALTERA_CONF_DONE~	=>  Location: PIN_F8,	 I/O Standard: 2.5 V Schmitt Trigger,	 Current Strength: Default


ARCHITECTURE structure OF hard_block IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL \~ALTERA_TMS~~padout\ : std_logic;
SIGNAL \~ALTERA_TCK~~padout\ : std_logic;
SIGNAL \~ALTERA_TDI~~padout\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~padout\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~padout\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~padout\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~padout\ : std_logic;
SIGNAL \~ALTERA_TMS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TCK~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_TDI~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONFIG_SEL~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nCONFIG~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_nSTATUS~~ibuf_o\ : std_logic;
SIGNAL \~ALTERA_CONF_DONE~~ibuf_o\ : std_logic;

BEGIN

ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;
END structure;


LIBRARY ALTERA;
LIBRARY FIFTYFIVENM;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE FIFTYFIVENM.FIFTYFIVENM_COMPONENTS.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	top_level IS
    PORT (
	MAX10_CLK1_50 : IN std_logic;
	SW : IN std_logic_vector(9 DOWNTO 0);
	HEX5 : OUT std_logic_vector(6 DOWNTO 0);
	HEX4 : OUT std_logic_vector(6 DOWNTO 0);
	HEX3 : OUT std_logic_vector(6 DOWNTO 0);
	HEX2 : OUT std_logic_vector(6 DOWNTO 0);
	GPIO : OUT std_logic_vector(7 DOWNTO 0)
	);
END top_level;

-- Design Ports Information
-- SW[1]	=>  Location: PIN_Y5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[2]	=>  Location: PIN_AB17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[3]	=>  Location: PIN_W2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[4]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[5]	=>  Location: PIN_A8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[6]	=>  Location: PIN_H14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[7]	=>  Location: PIN_G4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[8]	=>  Location: PIN_W14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[0]	=>  Location: PIN_J20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[1]	=>  Location: PIN_K20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[2]	=>  Location: PIN_L18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[3]	=>  Location: PIN_N18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[4]	=>  Location: PIN_M20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[5]	=>  Location: PIN_N19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX5[6]	=>  Location: PIN_N20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[0]	=>  Location: PIN_F18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[1]	=>  Location: PIN_E20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[2]	=>  Location: PIN_E19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[3]	=>  Location: PIN_J18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[4]	=>  Location: PIN_H19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[5]	=>  Location: PIN_F19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX4[6]	=>  Location: PIN_F20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[0]	=>  Location: PIN_F21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[1]	=>  Location: PIN_E22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[2]	=>  Location: PIN_E21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[3]	=>  Location: PIN_C19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[4]	=>  Location: PIN_C20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[5]	=>  Location: PIN_D19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX3[6]	=>  Location: PIN_E17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[0]	=>  Location: PIN_B20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[1]	=>  Location: PIN_A20,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[2]	=>  Location: PIN_B19,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[3]	=>  Location: PIN_A21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[4]	=>  Location: PIN_B21,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[5]	=>  Location: PIN_C22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- HEX2[6]	=>  Location: PIN_B22,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[0]	=>  Location: PIN_V10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[1]	=>  Location: PIN_W10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[2]	=>  Location: PIN_V9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[3]	=>  Location: PIN_W9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[4]	=>  Location: PIN_V8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[5]	=>  Location: PIN_W8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[6]	=>  Location: PIN_V7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- GPIO[7]	=>  Location: PIN_W7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[9]	=>  Location: PIN_F15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- SW[0]	=>  Location: PIN_C10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- MAX10_CLK1_50	=>  Location: PIN_P11,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF top_level IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_MAX10_CLK1_50 : std_logic;
SIGNAL ww_SW : std_logic_vector(9 DOWNTO 0);
SIGNAL ww_HEX5 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX4 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX3 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_HEX2 : std_logic_vector(6 DOWNTO 0);
SIGNAL ww_GPIO : std_logic_vector(7 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC1~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \~QUARTUS_CREATED_ADC2~_CHSEL_bus\ : std_logic_vector(4 DOWNTO 0);
SIGNAL \gerador|clk_ativo~clkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \MAX10_CLK1_50~inputclkctrl_INCLK_bus\ : std_logic_vector(3 DOWNTO 0);
SIGNAL \SW[1]~input_o\ : std_logic;
SIGNAL \SW[2]~input_o\ : std_logic;
SIGNAL \SW[3]~input_o\ : std_logic;
SIGNAL \SW[4]~input_o\ : std_logic;
SIGNAL \SW[5]~input_o\ : std_logic;
SIGNAL \SW[6]~input_o\ : std_logic;
SIGNAL \SW[7]~input_o\ : std_logic;
SIGNAL \SW[8]~input_o\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \~QUARTUS_CREATED_UNVM~~busy\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC1~~eoc\ : std_logic;
SIGNAL \~QUARTUS_CREATED_ADC2~~eoc\ : std_logic;
SIGNAL \HEX5[0]~output_o\ : std_logic;
SIGNAL \HEX5[1]~output_o\ : std_logic;
SIGNAL \HEX5[2]~output_o\ : std_logic;
SIGNAL \HEX5[3]~output_o\ : std_logic;
SIGNAL \HEX5[4]~output_o\ : std_logic;
SIGNAL \HEX5[5]~output_o\ : std_logic;
SIGNAL \HEX5[6]~output_o\ : std_logic;
SIGNAL \HEX4[0]~output_o\ : std_logic;
SIGNAL \HEX4[1]~output_o\ : std_logic;
SIGNAL \HEX4[2]~output_o\ : std_logic;
SIGNAL \HEX4[3]~output_o\ : std_logic;
SIGNAL \HEX4[4]~output_o\ : std_logic;
SIGNAL \HEX4[5]~output_o\ : std_logic;
SIGNAL \HEX4[6]~output_o\ : std_logic;
SIGNAL \HEX3[0]~output_o\ : std_logic;
SIGNAL \HEX3[1]~output_o\ : std_logic;
SIGNAL \HEX3[2]~output_o\ : std_logic;
SIGNAL \HEX3[3]~output_o\ : std_logic;
SIGNAL \HEX3[4]~output_o\ : std_logic;
SIGNAL \HEX3[5]~output_o\ : std_logic;
SIGNAL \HEX3[6]~output_o\ : std_logic;
SIGNAL \HEX2[0]~output_o\ : std_logic;
SIGNAL \HEX2[1]~output_o\ : std_logic;
SIGNAL \HEX2[2]~output_o\ : std_logic;
SIGNAL \HEX2[3]~output_o\ : std_logic;
SIGNAL \HEX2[4]~output_o\ : std_logic;
SIGNAL \HEX2[5]~output_o\ : std_logic;
SIGNAL \HEX2[6]~output_o\ : std_logic;
SIGNAL \GPIO[0]~output_o\ : std_logic;
SIGNAL \GPIO[1]~output_o\ : std_logic;
SIGNAL \GPIO[2]~output_o\ : std_logic;
SIGNAL \GPIO[3]~output_o\ : std_logic;
SIGNAL \GPIO[4]~output_o\ : std_logic;
SIGNAL \GPIO[5]~output_o\ : std_logic;
SIGNAL \GPIO[6]~output_o\ : std_logic;
SIGNAL \GPIO[7]~output_o\ : std_logic;
SIGNAL \SW[9]~input_o\ : std_logic;
SIGNAL \SW[0]~input_o\ : std_logic;
SIGNAL \MAX10_CLK1_50~input_o\ : std_logic;
SIGNAL \MAX10_CLK1_50~inputclkctrl_outclk\ : std_logic;
SIGNAL \div_200|count[0]~17_combout\ : std_logic;
SIGNAL \div_200|count[0]~18\ : std_logic;
SIGNAL \div_200|count[1]~19_combout\ : std_logic;
SIGNAL \div_200|count[1]~20\ : std_logic;
SIGNAL \div_200|count[2]~21_combout\ : std_logic;
SIGNAL \div_200|count[2]~22\ : std_logic;
SIGNAL \div_200|count[3]~23_combout\ : std_logic;
SIGNAL \div_200|count[3]~24\ : std_logic;
SIGNAL \div_200|count[4]~25_combout\ : std_logic;
SIGNAL \div_200|count[4]~26\ : std_logic;
SIGNAL \div_200|count[5]~27_combout\ : std_logic;
SIGNAL \div_200|count[5]~28\ : std_logic;
SIGNAL \div_200|count[6]~29_combout\ : std_logic;
SIGNAL \div_200|count[6]~30\ : std_logic;
SIGNAL \div_200|count[7]~31_combout\ : std_logic;
SIGNAL \div_200|count[7]~32\ : std_logic;
SIGNAL \div_200|count[8]~33_combout\ : std_logic;
SIGNAL \div_200|count[8]~feeder_combout\ : std_logic;
SIGNAL \div_200|count[8]~34\ : std_logic;
SIGNAL \div_200|count[9]~35_combout\ : std_logic;
SIGNAL \div_200|count[9]~36\ : std_logic;
SIGNAL \div_200|count[10]~37_combout\ : std_logic;
SIGNAL \div_200|count[10]~38\ : std_logic;
SIGNAL \div_200|count[11]~39_combout\ : std_logic;
SIGNAL \div_200|count[11]~40\ : std_logic;
SIGNAL \div_200|count[12]~41_combout\ : std_logic;
SIGNAL \div_200|LessThan0~1_combout\ : std_logic;
SIGNAL \div_200|LessThan0~4_combout\ : std_logic;
SIGNAL \div_200|LessThan0~2_combout\ : std_logic;
SIGNAL \div_200|LessThan0~3_combout\ : std_logic;
SIGNAL \div_200|count[12]~42\ : std_logic;
SIGNAL \div_200|count[13]~43_combout\ : std_logic;
SIGNAL \div_200|count[13]~44\ : std_logic;
SIGNAL \div_200|count[14]~45_combout\ : std_logic;
SIGNAL \div_200|count[14]~46\ : std_logic;
SIGNAL \div_200|count[15]~47_combout\ : std_logic;
SIGNAL \div_200|count[15]~48\ : std_logic;
SIGNAL \div_200|count[16]~49_combout\ : std_logic;
SIGNAL \div_200|LessThan0~0_combout\ : std_logic;
SIGNAL \div_200|LessThan0~5_combout\ : std_logic;
SIGNAL \div_200|estado~0_combout\ : std_logic;
SIGNAL \div_200|estado~q\ : std_logic;
SIGNAL \div_320|count[0]~17_combout\ : std_logic;
SIGNAL \div_320|count[0]~18\ : std_logic;
SIGNAL \div_320|count[1]~19_combout\ : std_logic;
SIGNAL \div_320|count[1]~20\ : std_logic;
SIGNAL \div_320|count[2]~21_combout\ : std_logic;
SIGNAL \div_320|count[2]~22\ : std_logic;
SIGNAL \div_320|count[3]~23_combout\ : std_logic;
SIGNAL \div_320|count[3]~24\ : std_logic;
SIGNAL \div_320|count[4]~25_combout\ : std_logic;
SIGNAL \div_320|count[4]~26\ : std_logic;
SIGNAL \div_320|count[5]~27_combout\ : std_logic;
SIGNAL \div_320|count[5]~28\ : std_logic;
SIGNAL \div_320|count[6]~29_combout\ : std_logic;
SIGNAL \div_320|count[6]~30\ : std_logic;
SIGNAL \div_320|count[7]~31_combout\ : std_logic;
SIGNAL \div_320|count[7]~32\ : std_logic;
SIGNAL \div_320|count[8]~33_combout\ : std_logic;
SIGNAL \div_320|LessThan0~2_combout\ : std_logic;
SIGNAL \div_320|count[8]~34\ : std_logic;
SIGNAL \div_320|count[9]~35_combout\ : std_logic;
SIGNAL \div_320|count[9]~36\ : std_logic;
SIGNAL \div_320|count[10]~37_combout\ : std_logic;
SIGNAL \div_320|count[10]~38\ : std_logic;
SIGNAL \div_320|count[11]~39_combout\ : std_logic;
SIGNAL \div_320|count[11]~40\ : std_logic;
SIGNAL \div_320|count[12]~41_combout\ : std_logic;
SIGNAL \div_320|count[12]~42\ : std_logic;
SIGNAL \div_320|count[13]~43_combout\ : std_logic;
SIGNAL \div_320|count[13]~44\ : std_logic;
SIGNAL \div_320|count[14]~45_combout\ : std_logic;
SIGNAL \div_320|count[14]~46\ : std_logic;
SIGNAL \div_320|count[15]~47_combout\ : std_logic;
SIGNAL \div_320|count[15]~48\ : std_logic;
SIGNAL \div_320|count[16]~49_combout\ : std_logic;
SIGNAL \div_320|LessThan0~1_combout\ : std_logic;
SIGNAL \div_320|LessThan0~0_combout\ : std_logic;
SIGNAL \div_320|LessThan0~3_combout\ : std_logic;
SIGNAL \div_320|estado~0_combout\ : std_logic;
SIGNAL \div_320|estado~q\ : std_logic;
SIGNAL \gerador|clk_ativo~combout\ : std_logic;
SIGNAL \gerador|clk_ativo~clkctrl_outclk\ : std_logic;
SIGNAL \gerador|dac_out[0]~32_combout\ : std_logic;
SIGNAL \gerador|dac_out[0]~2_q\ : std_logic;
SIGNAL \gerador|indice[0]~8_combout\ : std_logic;
SIGNAL \gerador|indice[0]~9\ : std_logic;
SIGNAL \gerador|indice[1]~10_combout\ : std_logic;
SIGNAL \gerador|indice[1]~11\ : std_logic;
SIGNAL \gerador|indice[2]~12_combout\ : std_logic;
SIGNAL \gerador|indice[2]~13\ : std_logic;
SIGNAL \gerador|indice[3]~14_combout\ : std_logic;
SIGNAL \gerador|indice[3]~15\ : std_logic;
SIGNAL \gerador|indice[4]~16_combout\ : std_logic;
SIGNAL \gerador|indice[4]~17\ : std_logic;
SIGNAL \gerador|indice[5]~18_combout\ : std_logic;
SIGNAL \gerador|indice[5]~19\ : std_logic;
SIGNAL \gerador|indice[6]~20_combout\ : std_logic;
SIGNAL \gerador|indice[6]~21\ : std_logic;
SIGNAL \gerador|indice[7]~22_combout\ : std_logic;
SIGNAL \gerador|dac_out[0]~31_combout\ : std_logic;
SIGNAL \gerador|dac_out[0]~1_q\ : std_logic;
SIGNAL \gerador|Mux7~19_combout\ : std_logic;
SIGNAL \gerador|Mux7~20_combout\ : std_logic;
SIGNAL \gerador|Mux7~21_combout\ : std_logic;
SIGNAL \gerador|Mux7~22_combout\ : std_logic;
SIGNAL \gerador|Mux7~23_combout\ : std_logic;
SIGNAL \gerador|Mux7~24_combout\ : std_logic;
SIGNAL \gerador|Mux7~0_combout\ : std_logic;
SIGNAL \gerador|Mux7~4_combout\ : std_logic;
SIGNAL \gerador|Mux7~1_combout\ : std_logic;
SIGNAL \gerador|Mux7~2_combout\ : std_logic;
SIGNAL \gerador|Mux7~3_combout\ : std_logic;
SIGNAL \gerador|Mux7~5_combout\ : std_logic;
SIGNAL \gerador|Mux7~16_combout\ : std_logic;
SIGNAL \gerador|Mux7~12_combout\ : std_logic;
SIGNAL \gerador|Mux7~13_combout\ : std_logic;
SIGNAL \gerador|Mux7~14_combout\ : std_logic;
SIGNAL \gerador|Mux7~15_combout\ : std_logic;
SIGNAL \gerador|Mux7~17_combout\ : std_logic;
SIGNAL \gerador|Mux7~10_combout\ : std_logic;
SIGNAL \gerador|Mux7~6_combout\ : std_logic;
SIGNAL \gerador|Mux7~7_combout\ : std_logic;
SIGNAL \gerador|Mux7~8_combout\ : std_logic;
SIGNAL \gerador|Mux7~9_combout\ : std_logic;
SIGNAL \gerador|Mux7~11_combout\ : std_logic;
SIGNAL \gerador|Mux7~18_combout\ : std_logic;
SIGNAL \gerador|Mux7~25_combout\ : std_logic;
SIGNAL \gerador|dac_out[0]~0_q\ : std_logic;
SIGNAL \gerador|dac_out~21_combout\ : std_logic;
SIGNAL \gerador|Mux6~19_combout\ : std_logic;
SIGNAL \gerador|Mux6~23_combout\ : std_logic;
SIGNAL \gerador|Mux6~20_combout\ : std_logic;
SIGNAL \gerador|Mux6~21_combout\ : std_logic;
SIGNAL \gerador|Mux6~22_combout\ : std_logic;
SIGNAL \gerador|Mux6~24_combout\ : std_logic;
SIGNAL \gerador|Mux6~4_combout\ : std_logic;
SIGNAL \gerador|Mux6~0_combout\ : std_logic;
SIGNAL \gerador|Mux6~2_combout\ : std_logic;
SIGNAL \gerador|Mux6~1_combout\ : std_logic;
SIGNAL \gerador|Mux6~3_combout\ : std_logic;
SIGNAL \gerador|Mux6~5_combout\ : std_logic;
SIGNAL \gerador|Mux6~6_combout\ : std_logic;
SIGNAL \gerador|Mux6~10_combout\ : std_logic;
SIGNAL \gerador|Mux6~8_combout\ : std_logic;
SIGNAL \gerador|Mux6~7_combout\ : std_logic;
SIGNAL \gerador|Mux6~9_combout\ : std_logic;
SIGNAL \gerador|Mux6~11_combout\ : std_logic;
SIGNAL \gerador|Mux6~12_combout\ : std_logic;
SIGNAL \gerador|Mux6~16_combout\ : std_logic;
SIGNAL \gerador|Mux6~14_combout\ : std_logic;
SIGNAL \gerador|Mux6~13_combout\ : std_logic;
SIGNAL \gerador|Mux6~15_combout\ : std_logic;
SIGNAL \gerador|Mux6~17_combout\ : std_logic;
SIGNAL \gerador|Mux6~18_combout\ : std_logic;
SIGNAL \gerador|Mux6~25_combout\ : std_logic;
SIGNAL \gerador|dac_out[1]~3_q\ : std_logic;
SIGNAL \gerador|dac_out~22_combout\ : std_logic;
SIGNAL \gerador|Mux5~1_combout\ : std_logic;
SIGNAL \gerador|Mux5~0_combout\ : std_logic;
SIGNAL \gerador|Mux5~22_combout\ : std_logic;
SIGNAL \gerador|Mux5~23_combout\ : std_logic;
SIGNAL \gerador|Mux5~2_combout\ : std_logic;
SIGNAL \gerador|Mux5~13_combout\ : std_logic;
SIGNAL \gerador|Mux5~17_combout\ : std_logic;
SIGNAL \gerador|Mux5~14_combout\ : std_logic;
SIGNAL \gerador|Mux5~15_combout\ : std_logic;
SIGNAL \gerador|Mux5~16_combout\ : std_logic;
SIGNAL \gerador|Mux5~18_combout\ : std_logic;
SIGNAL \gerador|Mux5~10_combout\ : std_logic;
SIGNAL \gerador|Mux5~6_combout\ : std_logic;
SIGNAL \gerador|Mux5~7_combout\ : std_logic;
SIGNAL \gerador|Mux5~8_combout\ : std_logic;
SIGNAL \gerador|Mux5~9_combout\ : std_logic;
SIGNAL \gerador|Mux5~11_combout\ : std_logic;
SIGNAL \gerador|Mux5~4_combout\ : std_logic;
SIGNAL \gerador|Mux5~3_combout\ : std_logic;
SIGNAL \gerador|Mux5~5_combout\ : std_logic;
SIGNAL \gerador|Mux5~20_combout\ : std_logic;
SIGNAL \gerador|Mux5~21_combout\ : std_logic;
SIGNAL \gerador|Mux5~12_combout\ : std_logic;
SIGNAL \gerador|Mux5~19_combout\ : std_logic;
SIGNAL \gerador|dac_out[2]~6_q\ : std_logic;
SIGNAL \gerador|dac_out~23_combout\ : std_logic;
SIGNAL \gerador|Mux4~13_combout\ : std_logic;
SIGNAL \gerador|Mux4~17_combout\ : std_logic;
SIGNAL \gerador|Mux4~15_combout\ : std_logic;
SIGNAL \gerador|Mux4~14_combout\ : std_logic;
SIGNAL \gerador|Mux4~16_combout\ : std_logic;
SIGNAL \gerador|Mux4~18_combout\ : std_logic;
SIGNAL \gerador|Mux6~26_combout\ : std_logic;
SIGNAL \gerador|Mux4~0_combout\ : std_logic;
SIGNAL \gerador|Mux4~1_combout\ : std_logic;
SIGNAL \gerador|Mux4~2_combout\ : std_logic;
SIGNAL \gerador|Mux4~6_combout\ : std_logic;
SIGNAL \gerador|Mux4~10_combout\ : std_logic;
SIGNAL \gerador|Mux4~7_combout\ : std_logic;
SIGNAL \gerador|Mux4~8_combout\ : std_logic;
SIGNAL \gerador|Mux4~9_combout\ : std_logic;
SIGNAL \gerador|Mux4~11_combout\ : std_logic;
SIGNAL \gerador|Mux6~27_combout\ : std_logic;
SIGNAL \gerador|Mux4~3_combout\ : std_logic;
SIGNAL \gerador|Mux4~4_combout\ : std_logic;
SIGNAL \gerador|Mux4~5_combout\ : std_logic;
SIGNAL \gerador|Mux4~12_combout\ : std_logic;
SIGNAL \gerador|Mux4~19_combout\ : std_logic;
SIGNAL \gerador|dac_out[3]~9_q\ : std_logic;
SIGNAL \gerador|dac_out~24_combout\ : std_logic;
SIGNAL \gerador|Mux3~0_combout\ : std_logic;
SIGNAL \gerador|Mux3~1_combout\ : std_logic;
SIGNAL \gerador|Mux3~10_combout\ : std_logic;
SIGNAL \gerador|Mux3~13_combout\ : std_logic;
SIGNAL \gerador|Mux3~11_combout\ : std_logic;
SIGNAL \gerador|Mux3~12_combout\ : std_logic;
SIGNAL \gerador|Mux3~14_combout\ : std_logic;
SIGNAL \gerador|Mux3~2_combout\ : std_logic;
SIGNAL \gerador|Mux3~3_combout\ : std_logic;
SIGNAL \gerador|Mux3~6_combout\ : std_logic;
SIGNAL \gerador|Mux3~4_combout\ : std_logic;
SIGNAL \gerador|Mux3~5_combout\ : std_logic;
SIGNAL \gerador|Mux3~7_combout\ : std_logic;
SIGNAL \gerador|Mux3~8_combout\ : std_logic;
SIGNAL \gerador|Mux3~9_combout\ : std_logic;
SIGNAL \gerador|Mux3~15_combout\ : std_logic;
SIGNAL \gerador|dac_out[4]~12_q\ : std_logic;
SIGNAL \gerador|dac_out~25_combout\ : std_logic;
SIGNAL \gerador|Mux2~1_combout\ : std_logic;
SIGNAL \gerador|Mux2~0_combout\ : std_logic;
SIGNAL \gerador|Mux2~2_combout\ : std_logic;
SIGNAL \gerador|Mux2~3_combout\ : std_logic;
SIGNAL \gerador|Mux2~4_combout\ : std_logic;
SIGNAL \gerador|Mux2~5_combout\ : std_logic;
SIGNAL \gerador|Mux2~6_combout\ : std_logic;
SIGNAL \gerador|Mux2~7_combout\ : std_logic;
SIGNAL \gerador|Mux2~8_combout\ : std_logic;
SIGNAL \gerador|Mux2~9_combout\ : std_logic;
SIGNAL \gerador|dac_out[5]~15_q\ : std_logic;
SIGNAL \gerador|dac_out~26_combout\ : std_logic;
SIGNAL \gerador|Mux1~0_combout\ : std_logic;
SIGNAL \gerador|Mux1~2_combout\ : std_logic;
SIGNAL \gerador|Mux1~4_combout\ : std_logic;
SIGNAL \gerador|Mux1~3_combout\ : std_logic;
SIGNAL \gerador|Mux1~5_combout\ : std_logic;
SIGNAL \gerador|Mux1~1_combout\ : std_logic;
SIGNAL \gerador|Mux1~6_combout\ : std_logic;
SIGNAL \gerador|Mux1~7_combout\ : std_logic;
SIGNAL \gerador|dac_out[6]~18_q\ : std_logic;
SIGNAL \gerador|dac_out~27_combout\ : std_logic;
SIGNAL \gerador|dac_out~28_combout\ : std_logic;
SIGNAL \gerador|dac_out~29_combout\ : std_logic;
SIGNAL \gerador|dac_out~30_combout\ : std_logic;
SIGNAL \gerador|indice\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \div_320|count\ : std_logic_vector(16 DOWNTO 0);
SIGNAL \div_200|count\ : std_logic_vector(16 DOWNTO 0);
SIGNAL \gerador|dac_out\ : std_logic_vector(7 DOWNTO 0);
SIGNAL \ALT_INV_SW[0]~input_o\ : std_logic;
SIGNAL \ALT_INV_SW[9]~input_o\ : std_logic;

COMPONENT hard_block
    PORT (
	devoe : IN std_logic;
	devclrn : IN std_logic;
	devpor : IN std_logic);
END COMPONENT;

BEGIN

ww_MAX10_CLK1_50 <= MAX10_CLK1_50;
ww_SW <= SW;
HEX5 <= ww_HEX5;
HEX4 <= ww_HEX4;
HEX3 <= ww_HEX3;
HEX2 <= ww_HEX2;
GPIO <= ww_GPIO;
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\~QUARTUS_CREATED_ADC1~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\~QUARTUS_CREATED_ADC2~_CHSEL_bus\ <= (\~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\ & \~QUARTUS_CREATED_GND~I_combout\);

\gerador|clk_ativo~clkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \gerador|clk_ativo~combout\);

\MAX10_CLK1_50~inputclkctrl_INCLK_bus\ <= (vcc & vcc & vcc & \MAX10_CLK1_50~input_o\);
\ALT_INV_SW[0]~input_o\ <= NOT \SW[0]~input_o\;
\ALT_INV_SW[9]~input_o\ <= NOT \SW[9]~input_o\;
auto_generated_inst : hard_block
PORT MAP (
	devoe => ww_devoe,
	devclrn => ww_devclrn,
	devpor => ww_devpor);

-- Location: LCCOMB_X44_Y41_N24
\~QUARTUS_CREATED_GND~I\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \~QUARTUS_CREATED_GND~I_combout\ = GND

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	combout => \~QUARTUS_CREATED_GND~I_combout\);

-- Location: IOOBUF_X78_Y45_N9
\HEX5[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \SW[9]~input_o\,
	devoe => ww_devoe,
	o => \HEX5[0]~output_o\);

-- Location: IOOBUF_X78_Y42_N2
\HEX5[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX5[1]~output_o\);

-- Location: IOOBUF_X78_Y37_N16
\HEX5[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX5[2]~output_o\);

-- Location: IOOBUF_X78_Y34_N24
\HEX5[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \SW[9]~input_o\,
	devoe => ww_devoe,
	o => \HEX5[3]~output_o\);

-- Location: IOOBUF_X78_Y34_N9
\HEX5[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \SW[9]~input_o\,
	devoe => ww_devoe,
	o => \HEX5[4]~output_o\);

-- Location: IOOBUF_X78_Y34_N16
\HEX5[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX5[5]~output_o\);

-- Location: IOOBUF_X78_Y34_N2
\HEX5[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_SW[9]~input_o\,
	devoe => ww_devoe,
	o => \HEX5[6]~output_o\);

-- Location: IOOBUF_X78_Y40_N16
\HEX4[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX4[0]~output_o\);

-- Location: IOOBUF_X78_Y40_N2
\HEX4[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX4[1]~output_o\);

-- Location: IOOBUF_X78_Y40_N23
\HEX4[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_SW[0]~input_o\,
	devoe => ww_devoe,
	o => \HEX4[2]~output_o\);

-- Location: IOOBUF_X78_Y42_N16
\HEX4[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX4[3]~output_o\);

-- Location: IOOBUF_X78_Y45_N23
\HEX4[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \SW[0]~input_o\,
	devoe => ww_devoe,
	o => \HEX4[4]~output_o\);

-- Location: IOOBUF_X78_Y40_N9
\HEX4[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX4[5]~output_o\);

-- Location: IOOBUF_X78_Y35_N16
\HEX4[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX4[6]~output_o\);

-- Location: IOOBUF_X78_Y35_N23
\HEX3[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX3[0]~output_o\);

-- Location: IOOBUF_X78_Y33_N9
\HEX3[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX3[1]~output_o\);

-- Location: IOOBUF_X78_Y33_N2
\HEX3[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \SW[0]~input_o\,
	devoe => ww_devoe,
	o => \HEX3[2]~output_o\);

-- Location: IOOBUF_X69_Y54_N9
\HEX3[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX3[3]~output_o\);

-- Location: IOOBUF_X78_Y41_N9
\HEX3[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX3[4]~output_o\);

-- Location: IOOBUF_X78_Y41_N2
\HEX3[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \SW[0]~input_o\,
	devoe => ww_devoe,
	o => \HEX3[5]~output_o\);

-- Location: IOOBUF_X78_Y43_N16
\HEX3[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \ALT_INV_SW[0]~input_o\,
	devoe => ww_devoe,
	o => \HEX3[6]~output_o\);

-- Location: IOOBUF_X78_Y44_N9
\HEX2[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX2[0]~output_o\);

-- Location: IOOBUF_X66_Y54_N2
\HEX2[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX2[1]~output_o\);

-- Location: IOOBUF_X69_Y54_N16
\HEX2[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX2[2]~output_o\);

-- Location: IOOBUF_X78_Y44_N2
\HEX2[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX2[3]~output_o\);

-- Location: IOOBUF_X78_Y43_N2
\HEX2[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX2[4]~output_o\);

-- Location: IOOBUF_X78_Y35_N2
\HEX2[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => GND,
	devoe => ww_devoe,
	o => \HEX2[5]~output_o\);

-- Location: IOOBUF_X78_Y43_N9
\HEX2[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => VCC,
	devoe => ww_devoe,
	o => \HEX2[6]~output_o\);

-- Location: IOOBUF_X31_Y0_N23
\GPIO[0]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out~21_combout\,
	devoe => ww_devoe,
	o => \GPIO[0]~output_o\);

-- Location: IOOBUF_X24_Y0_N30
\GPIO[1]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out~22_combout\,
	devoe => ww_devoe,
	o => \GPIO[1]~output_o\);

-- Location: IOOBUF_X31_Y0_N30
\GPIO[2]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out~23_combout\,
	devoe => ww_devoe,
	o => \GPIO[2]~output_o\);

-- Location: IOOBUF_X22_Y0_N2
\GPIO[3]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out~24_combout\,
	devoe => ww_devoe,
	o => \GPIO[3]~output_o\);

-- Location: IOOBUF_X20_Y0_N16
\GPIO[4]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out~25_combout\,
	devoe => ww_devoe,
	o => \GPIO[4]~output_o\);

-- Location: IOOBUF_X24_Y0_N2
\GPIO[5]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out~26_combout\,
	devoe => ww_devoe,
	o => \GPIO[5]~output_o\);

-- Location: IOOBUF_X20_Y0_N23
\GPIO[6]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out~27_combout\,
	devoe => ww_devoe,
	o => \GPIO[6]~output_o\);

-- Location: IOOBUF_X24_Y0_N9
\GPIO[7]~output\ : fiftyfivenm_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false")
-- pragma translate_on
PORT MAP (
	i => \gerador|dac_out\(7),
	devoe => ww_devoe,
	o => \GPIO[7]~output_o\);

-- Location: IOIBUF_X69_Y54_N1
\SW[9]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(9),
	o => \SW[9]~input_o\);

-- Location: IOIBUF_X51_Y54_N29
\SW[0]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(0),
	o => \SW[0]~input_o\);

-- Location: IOIBUF_X34_Y0_N29
\MAX10_CLK1_50~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_MAX10_CLK1_50,
	o => \MAX10_CLK1_50~input_o\);

-- Location: CLKCTRL_G19
\MAX10_CLK1_50~inputclkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \MAX10_CLK1_50~inputclkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \MAX10_CLK1_50~inputclkctrl_outclk\);

-- Location: LCCOMB_X35_Y4_N16
\div_200|count[0]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[0]~17_combout\ = \div_200|count\(0) $ (VCC)
-- \div_200|count[0]~18\ = CARRY(\div_200|count\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(0),
	datad => VCC,
	combout => \div_200|count[0]~17_combout\,
	cout => \div_200|count[0]~18\);

-- Location: FF_X35_Y4_N17
\div_200|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[0]~17_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(0));

-- Location: LCCOMB_X35_Y4_N18
\div_200|count[1]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[1]~19_combout\ = (\div_200|count\(1) & (!\div_200|count[0]~18\)) # (!\div_200|count\(1) & ((\div_200|count[0]~18\) # (GND)))
-- \div_200|count[1]~20\ = CARRY((!\div_200|count[0]~18\) # (!\div_200|count\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(1),
	datad => VCC,
	cin => \div_200|count[0]~18\,
	combout => \div_200|count[1]~19_combout\,
	cout => \div_200|count[1]~20\);

-- Location: FF_X35_Y4_N19
\div_200|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[1]~19_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(1));

-- Location: LCCOMB_X35_Y4_N20
\div_200|count[2]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[2]~21_combout\ = (\div_200|count\(2) & (\div_200|count[1]~20\ $ (GND))) # (!\div_200|count\(2) & (!\div_200|count[1]~20\ & VCC))
-- \div_200|count[2]~22\ = CARRY((\div_200|count\(2) & !\div_200|count[1]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(2),
	datad => VCC,
	cin => \div_200|count[1]~20\,
	combout => \div_200|count[2]~21_combout\,
	cout => \div_200|count[2]~22\);

-- Location: FF_X35_Y4_N21
\div_200|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[2]~21_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(2));

-- Location: LCCOMB_X35_Y4_N22
\div_200|count[3]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[3]~23_combout\ = (\div_200|count\(3) & (!\div_200|count[2]~22\)) # (!\div_200|count\(3) & ((\div_200|count[2]~22\) # (GND)))
-- \div_200|count[3]~24\ = CARRY((!\div_200|count[2]~22\) # (!\div_200|count\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(3),
	datad => VCC,
	cin => \div_200|count[2]~22\,
	combout => \div_200|count[3]~23_combout\,
	cout => \div_200|count[3]~24\);

-- Location: FF_X35_Y4_N23
\div_200|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[3]~23_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(3));

-- Location: LCCOMB_X35_Y4_N24
\div_200|count[4]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[4]~25_combout\ = (\div_200|count\(4) & (\div_200|count[3]~24\ $ (GND))) # (!\div_200|count\(4) & (!\div_200|count[3]~24\ & VCC))
-- \div_200|count[4]~26\ = CARRY((\div_200|count\(4) & !\div_200|count[3]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(4),
	datad => VCC,
	cin => \div_200|count[3]~24\,
	combout => \div_200|count[4]~25_combout\,
	cout => \div_200|count[4]~26\);

-- Location: FF_X35_Y4_N25
\div_200|count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[4]~25_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(4));

-- Location: LCCOMB_X35_Y4_N26
\div_200|count[5]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[5]~27_combout\ = (\div_200|count\(5) & (!\div_200|count[4]~26\)) # (!\div_200|count\(5) & ((\div_200|count[4]~26\) # (GND)))
-- \div_200|count[5]~28\ = CARRY((!\div_200|count[4]~26\) # (!\div_200|count\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(5),
	datad => VCC,
	cin => \div_200|count[4]~26\,
	combout => \div_200|count[5]~27_combout\,
	cout => \div_200|count[5]~28\);

-- Location: FF_X35_Y4_N27
\div_200|count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[5]~27_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(5));

-- Location: LCCOMB_X35_Y4_N28
\div_200|count[6]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[6]~29_combout\ = (\div_200|count\(6) & (\div_200|count[5]~28\ $ (GND))) # (!\div_200|count\(6) & (!\div_200|count[5]~28\ & VCC))
-- \div_200|count[6]~30\ = CARRY((\div_200|count\(6) & !\div_200|count[5]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(6),
	datad => VCC,
	cin => \div_200|count[5]~28\,
	combout => \div_200|count[6]~29_combout\,
	cout => \div_200|count[6]~30\);

-- Location: FF_X35_Y4_N29
\div_200|count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[6]~29_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(6));

-- Location: LCCOMB_X35_Y4_N30
\div_200|count[7]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[7]~31_combout\ = (\div_200|count\(7) & (!\div_200|count[6]~30\)) # (!\div_200|count\(7) & ((\div_200|count[6]~30\) # (GND)))
-- \div_200|count[7]~32\ = CARRY((!\div_200|count[6]~30\) # (!\div_200|count\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(7),
	datad => VCC,
	cin => \div_200|count[6]~30\,
	combout => \div_200|count[7]~31_combout\,
	cout => \div_200|count[7]~32\);

-- Location: FF_X35_Y4_N31
\div_200|count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[7]~31_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(7));

-- Location: LCCOMB_X35_Y3_N0
\div_200|count[8]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[8]~33_combout\ = (\div_200|count\(8) & (\div_200|count[7]~32\ $ (GND))) # (!\div_200|count\(8) & (!\div_200|count[7]~32\ & VCC))
-- \div_200|count[8]~34\ = CARRY((\div_200|count\(8) & !\div_200|count[7]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(8),
	datad => VCC,
	cin => \div_200|count[7]~32\,
	combout => \div_200|count[8]~33_combout\,
	cout => \div_200|count[8]~34\);

-- Location: LCCOMB_X35_Y4_N12
\div_200|count[8]~feeder\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[8]~feeder_combout\ = \div_200|count[8]~33_combout\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datad => \div_200|count[8]~33_combout\,
	combout => \div_200|count[8]~feeder_combout\);

-- Location: FF_X35_Y4_N13
\div_200|count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[8]~feeder_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(8));

-- Location: LCCOMB_X35_Y3_N2
\div_200|count[9]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[9]~35_combout\ = (\div_200|count\(9) & (!\div_200|count[8]~34\)) # (!\div_200|count\(9) & ((\div_200|count[8]~34\) # (GND)))
-- \div_200|count[9]~36\ = CARRY((!\div_200|count[8]~34\) # (!\div_200|count\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(9),
	datad => VCC,
	cin => \div_200|count[8]~34\,
	combout => \div_200|count[9]~35_combout\,
	cout => \div_200|count[9]~36\);

-- Location: FF_X35_Y3_N3
\div_200|count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[9]~35_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(9));

-- Location: LCCOMB_X35_Y3_N4
\div_200|count[10]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[10]~37_combout\ = (\div_200|count\(10) & (\div_200|count[9]~36\ $ (GND))) # (!\div_200|count\(10) & (!\div_200|count[9]~36\ & VCC))
-- \div_200|count[10]~38\ = CARRY((\div_200|count\(10) & !\div_200|count[9]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(10),
	datad => VCC,
	cin => \div_200|count[9]~36\,
	combout => \div_200|count[10]~37_combout\,
	cout => \div_200|count[10]~38\);

-- Location: FF_X35_Y3_N5
\div_200|count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[10]~37_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(10));

-- Location: LCCOMB_X35_Y3_N6
\div_200|count[11]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[11]~39_combout\ = (\div_200|count\(11) & (!\div_200|count[10]~38\)) # (!\div_200|count\(11) & ((\div_200|count[10]~38\) # (GND)))
-- \div_200|count[11]~40\ = CARRY((!\div_200|count[10]~38\) # (!\div_200|count\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(11),
	datad => VCC,
	cin => \div_200|count[10]~38\,
	combout => \div_200|count[11]~39_combout\,
	cout => \div_200|count[11]~40\);

-- Location: FF_X35_Y3_N7
\div_200|count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[11]~39_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(11));

-- Location: LCCOMB_X35_Y3_N8
\div_200|count[12]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[12]~41_combout\ = (\div_200|count\(12) & (\div_200|count[11]~40\ $ (GND))) # (!\div_200|count\(12) & (!\div_200|count[11]~40\ & VCC))
-- \div_200|count[12]~42\ = CARRY((\div_200|count\(12) & !\div_200|count[11]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(12),
	datad => VCC,
	cin => \div_200|count[11]~40\,
	combout => \div_200|count[12]~41_combout\,
	cout => \div_200|count[12]~42\);

-- Location: FF_X35_Y3_N9
\div_200|count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[12]~41_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(12));

-- Location: LCCOMB_X35_Y3_N28
\div_200|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|LessThan0~1_combout\ = (!\div_200|count\(11) & (!\div_200|count\(12) & (!\div_200|count\(10) & !\div_200|count\(9))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(11),
	datab => \div_200|count\(12),
	datac => \div_200|count\(10),
	datad => \div_200|count\(9),
	combout => \div_200|LessThan0~1_combout\);

-- Location: LCCOMB_X35_Y4_N4
\div_200|LessThan0~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|LessThan0~4_combout\ = (((!\div_200|count\(8)) # (!\div_200|count\(5))) # (!\div_200|count\(6))) # (!\div_200|count\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(7),
	datab => \div_200|count\(6),
	datac => \div_200|count\(5),
	datad => \div_200|count\(8),
	combout => \div_200|LessThan0~4_combout\);

-- Location: LCCOMB_X35_Y4_N10
\div_200|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|LessThan0~2_combout\ = (!\div_200|count\(3) & (((!\div_200|count\(0)) # (!\div_200|count\(2))) # (!\div_200|count\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001010101010101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(3),
	datab => \div_200|count\(1),
	datac => \div_200|count\(2),
	datad => \div_200|count\(0),
	combout => \div_200|LessThan0~2_combout\);

-- Location: LCCOMB_X35_Y4_N8
\div_200|LessThan0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|LessThan0~3_combout\ = (!\div_200|count\(4) & \div_200|LessThan0~2_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001100000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(4),
	datad => \div_200|LessThan0~2_combout\,
	combout => \div_200|LessThan0~3_combout\);

-- Location: LCCOMB_X35_Y3_N10
\div_200|count[13]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[13]~43_combout\ = (\div_200|count\(13) & (!\div_200|count[12]~42\)) # (!\div_200|count\(13) & ((\div_200|count[12]~42\) # (GND)))
-- \div_200|count[13]~44\ = CARRY((!\div_200|count[12]~42\) # (!\div_200|count\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(13),
	datad => VCC,
	cin => \div_200|count[12]~42\,
	combout => \div_200|count[13]~43_combout\,
	cout => \div_200|count[13]~44\);

-- Location: FF_X35_Y3_N11
\div_200|count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[13]~43_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(13));

-- Location: LCCOMB_X35_Y3_N12
\div_200|count[14]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[14]~45_combout\ = (\div_200|count\(14) & (\div_200|count[13]~44\ $ (GND))) # (!\div_200|count\(14) & (!\div_200|count[13]~44\ & VCC))
-- \div_200|count[14]~46\ = CARRY((\div_200|count\(14) & !\div_200|count[13]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_200|count\(14),
	datad => VCC,
	cin => \div_200|count[13]~44\,
	combout => \div_200|count[14]~45_combout\,
	cout => \div_200|count[14]~46\);

-- Location: FF_X35_Y3_N13
\div_200|count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[14]~45_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(14));

-- Location: LCCOMB_X35_Y3_N14
\div_200|count[15]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[15]~47_combout\ = (\div_200|count\(15) & (!\div_200|count[14]~46\)) # (!\div_200|count\(15) & ((\div_200|count[14]~46\) # (GND)))
-- \div_200|count[15]~48\ = CARRY((!\div_200|count[14]~46\) # (!\div_200|count\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(15),
	datad => VCC,
	cin => \div_200|count[14]~46\,
	combout => \div_200|count[15]~47_combout\,
	cout => \div_200|count[15]~48\);

-- Location: FF_X35_Y3_N15
\div_200|count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[15]~47_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(15));

-- Location: LCCOMB_X35_Y3_N16
\div_200|count[16]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|count[16]~49_combout\ = \div_200|count\(16) $ (!\div_200|count[15]~48\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010110100101",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(16),
	cin => \div_200|count[15]~48\,
	combout => \div_200|count[16]~49_combout\);

-- Location: FF_X35_Y3_N17
\div_200|count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_200|count[16]~49_combout\,
	sclr => \div_200|LessThan0~5_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|count\(16));

-- Location: LCCOMB_X35_Y3_N18
\div_200|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|LessThan0~0_combout\ = (!\div_200|count\(14) & (!\div_200|count\(13) & (!\div_200|count\(15) & !\div_200|count\(16))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|count\(14),
	datab => \div_200|count\(13),
	datac => \div_200|count\(15),
	datad => \div_200|count\(16),
	combout => \div_200|LessThan0~0_combout\);

-- Location: LCCOMB_X35_Y4_N2
\div_200|LessThan0~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|LessThan0~5_combout\ = (((!\div_200|LessThan0~4_combout\ & !\div_200|LessThan0~3_combout\)) # (!\div_200|LessThan0~0_combout\)) # (!\div_200|LessThan0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_200|LessThan0~1_combout\,
	datab => \div_200|LessThan0~4_combout\,
	datac => \div_200|LessThan0~3_combout\,
	datad => \div_200|LessThan0~0_combout\,
	combout => \div_200|LessThan0~5_combout\);

-- Location: LCCOMB_X35_Y4_N6
\div_200|estado~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_200|estado~0_combout\ = \div_200|estado~q\ $ (\div_200|LessThan0~5_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \div_200|estado~q\,
	datad => \div_200|LessThan0~5_combout\,
	combout => \div_200|estado~0_combout\);

-- Location: FF_X35_Y4_N7
\div_200|estado\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~input_o\,
	d => \div_200|estado~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_200|estado~q\);

-- Location: LCCOMB_X37_Y4_N16
\div_320|count[0]~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[0]~17_combout\ = \div_320|count\(0) $ (VCC)
-- \div_320|count[0]~18\ = CARRY(\div_320|count\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011001111001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(0),
	datad => VCC,
	combout => \div_320|count[0]~17_combout\,
	cout => \div_320|count[0]~18\);

-- Location: FF_X37_Y4_N17
\div_320|count[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[0]~17_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(0));

-- Location: LCCOMB_X37_Y4_N18
\div_320|count[1]~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[1]~19_combout\ = (\div_320|count\(1) & (!\div_320|count[0]~18\)) # (!\div_320|count\(1) & ((\div_320|count[0]~18\) # (GND)))
-- \div_320|count[1]~20\ = CARRY((!\div_320|count[0]~18\) # (!\div_320|count\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(1),
	datad => VCC,
	cin => \div_320|count[0]~18\,
	combout => \div_320|count[1]~19_combout\,
	cout => \div_320|count[1]~20\);

-- Location: FF_X37_Y4_N19
\div_320|count[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[1]~19_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(1));

-- Location: LCCOMB_X37_Y4_N20
\div_320|count[2]~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[2]~21_combout\ = (\div_320|count\(2) & (\div_320|count[1]~20\ $ (GND))) # (!\div_320|count\(2) & (!\div_320|count[1]~20\ & VCC))
-- \div_320|count[2]~22\ = CARRY((\div_320|count\(2) & !\div_320|count[1]~20\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(2),
	datad => VCC,
	cin => \div_320|count[1]~20\,
	combout => \div_320|count[2]~21_combout\,
	cout => \div_320|count[2]~22\);

-- Location: FF_X37_Y4_N21
\div_320|count[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[2]~21_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(2));

-- Location: LCCOMB_X37_Y4_N22
\div_320|count[3]~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[3]~23_combout\ = (\div_320|count\(3) & (!\div_320|count[2]~22\)) # (!\div_320|count\(3) & ((\div_320|count[2]~22\) # (GND)))
-- \div_320|count[3]~24\ = CARRY((!\div_320|count[2]~22\) # (!\div_320|count\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(3),
	datad => VCC,
	cin => \div_320|count[2]~22\,
	combout => \div_320|count[3]~23_combout\,
	cout => \div_320|count[3]~24\);

-- Location: FF_X37_Y4_N23
\div_320|count[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[3]~23_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(3));

-- Location: LCCOMB_X37_Y4_N24
\div_320|count[4]~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[4]~25_combout\ = (\div_320|count\(4) & (\div_320|count[3]~24\ $ (GND))) # (!\div_320|count\(4) & (!\div_320|count[3]~24\ & VCC))
-- \div_320|count[4]~26\ = CARRY((\div_320|count\(4) & !\div_320|count[3]~24\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(4),
	datad => VCC,
	cin => \div_320|count[3]~24\,
	combout => \div_320|count[4]~25_combout\,
	cout => \div_320|count[4]~26\);

-- Location: FF_X37_Y4_N25
\div_320|count[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[4]~25_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(4));

-- Location: LCCOMB_X37_Y4_N26
\div_320|count[5]~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[5]~27_combout\ = (\div_320|count\(5) & (!\div_320|count[4]~26\)) # (!\div_320|count\(5) & ((\div_320|count[4]~26\) # (GND)))
-- \div_320|count[5]~28\ = CARRY((!\div_320|count[4]~26\) # (!\div_320|count\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(5),
	datad => VCC,
	cin => \div_320|count[4]~26\,
	combout => \div_320|count[5]~27_combout\,
	cout => \div_320|count[5]~28\);

-- Location: FF_X37_Y4_N27
\div_320|count[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[5]~27_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(5));

-- Location: LCCOMB_X37_Y4_N28
\div_320|count[6]~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[6]~29_combout\ = (\div_320|count\(6) & (\div_320|count[5]~28\ $ (GND))) # (!\div_320|count\(6) & (!\div_320|count[5]~28\ & VCC))
-- \div_320|count[6]~30\ = CARRY((\div_320|count\(6) & !\div_320|count[5]~28\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(6),
	datad => VCC,
	cin => \div_320|count[5]~28\,
	combout => \div_320|count[6]~29_combout\,
	cout => \div_320|count[6]~30\);

-- Location: FF_X37_Y4_N29
\div_320|count[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[6]~29_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(6));

-- Location: LCCOMB_X37_Y4_N30
\div_320|count[7]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[7]~31_combout\ = (\div_320|count\(7) & (!\div_320|count[6]~30\)) # (!\div_320|count\(7) & ((\div_320|count[6]~30\) # (GND)))
-- \div_320|count[7]~32\ = CARRY((!\div_320|count[6]~30\) # (!\div_320|count\(7)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(7),
	datad => VCC,
	cin => \div_320|count[6]~30\,
	combout => \div_320|count[7]~31_combout\,
	cout => \div_320|count[7]~32\);

-- Location: FF_X37_Y4_N31
\div_320|count[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[7]~31_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(7));

-- Location: LCCOMB_X37_Y3_N0
\div_320|count[8]~33\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[8]~33_combout\ = (\div_320|count\(8) & (\div_320|count[7]~32\ $ (GND))) # (!\div_320|count\(8) & (!\div_320|count[7]~32\ & VCC))
-- \div_320|count[8]~34\ = CARRY((\div_320|count\(8) & !\div_320|count[7]~32\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(8),
	datad => VCC,
	cin => \div_320|count[7]~32\,
	combout => \div_320|count[8]~33_combout\,
	cout => \div_320|count[8]~34\);

-- Location: FF_X37_Y3_N1
\div_320|count[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[8]~33_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(8));

-- Location: LCCOMB_X37_Y4_N4
\div_320|LessThan0~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|LessThan0~2_combout\ = (!\div_320|count\(7) & (!\div_320|count\(6) & ((!\div_320|count\(4)) # (!\div_320|count\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(5),
	datab => \div_320|count\(4),
	datac => \div_320|count\(7),
	datad => \div_320|count\(6),
	combout => \div_320|LessThan0~2_combout\);

-- Location: LCCOMB_X37_Y3_N2
\div_320|count[9]~35\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[9]~35_combout\ = (\div_320|count\(9) & (!\div_320|count[8]~34\)) # (!\div_320|count\(9) & ((\div_320|count[8]~34\) # (GND)))
-- \div_320|count[9]~36\ = CARRY((!\div_320|count[8]~34\) # (!\div_320|count\(9)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(9),
	datad => VCC,
	cin => \div_320|count[8]~34\,
	combout => \div_320|count[9]~35_combout\,
	cout => \div_320|count[9]~36\);

-- Location: FF_X37_Y3_N3
\div_320|count[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[9]~35_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(9));

-- Location: LCCOMB_X37_Y3_N4
\div_320|count[10]~37\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[10]~37_combout\ = (\div_320|count\(10) & (\div_320|count[9]~36\ $ (GND))) # (!\div_320|count\(10) & (!\div_320|count[9]~36\ & VCC))
-- \div_320|count[10]~38\ = CARRY((\div_320|count\(10) & !\div_320|count[9]~36\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(10),
	datad => VCC,
	cin => \div_320|count[9]~36\,
	combout => \div_320|count[10]~37_combout\,
	cout => \div_320|count[10]~38\);

-- Location: FF_X37_Y3_N5
\div_320|count[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[10]~37_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(10));

-- Location: LCCOMB_X37_Y3_N6
\div_320|count[11]~39\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[11]~39_combout\ = (\div_320|count\(11) & (!\div_320|count[10]~38\)) # (!\div_320|count\(11) & ((\div_320|count[10]~38\) # (GND)))
-- \div_320|count[11]~40\ = CARRY((!\div_320|count[10]~38\) # (!\div_320|count\(11)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \div_320|count\(11),
	datad => VCC,
	cin => \div_320|count[10]~38\,
	combout => \div_320|count[11]~39_combout\,
	cout => \div_320|count[11]~40\);

-- Location: FF_X37_Y3_N7
\div_320|count[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[11]~39_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(11));

-- Location: LCCOMB_X37_Y3_N8
\div_320|count[12]~41\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[12]~41_combout\ = (\div_320|count\(12) & (\div_320|count[11]~40\ $ (GND))) # (!\div_320|count\(12) & (!\div_320|count[11]~40\ & VCC))
-- \div_320|count[12]~42\ = CARRY((\div_320|count\(12) & !\div_320|count[11]~40\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(12),
	datad => VCC,
	cin => \div_320|count[11]~40\,
	combout => \div_320|count[12]~41_combout\,
	cout => \div_320|count[12]~42\);

-- Location: FF_X37_Y3_N9
\div_320|count[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[12]~41_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(12));

-- Location: LCCOMB_X37_Y3_N10
\div_320|count[13]~43\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[13]~43_combout\ = (\div_320|count\(13) & (!\div_320|count[12]~42\)) # (!\div_320|count\(13) & ((\div_320|count[12]~42\) # (GND)))
-- \div_320|count[13]~44\ = CARRY((!\div_320|count[12]~42\) # (!\div_320|count\(13)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(13),
	datad => VCC,
	cin => \div_320|count[12]~42\,
	combout => \div_320|count[13]~43_combout\,
	cout => \div_320|count[13]~44\);

-- Location: FF_X37_Y3_N11
\div_320|count[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[13]~43_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(13));

-- Location: LCCOMB_X37_Y3_N12
\div_320|count[14]~45\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[14]~45_combout\ = (\div_320|count\(14) & (\div_320|count[13]~44\ $ (GND))) # (!\div_320|count\(14) & (!\div_320|count[13]~44\ & VCC))
-- \div_320|count[14]~46\ = CARRY((\div_320|count\(14) & !\div_320|count[13]~44\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(14),
	datad => VCC,
	cin => \div_320|count[13]~44\,
	combout => \div_320|count[14]~45_combout\,
	cout => \div_320|count[14]~46\);

-- Location: FF_X37_Y3_N13
\div_320|count[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[14]~45_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(14));

-- Location: LCCOMB_X37_Y3_N14
\div_320|count[15]~47\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[15]~47_combout\ = (\div_320|count\(15) & (!\div_320|count[14]~46\)) # (!\div_320|count\(15) & ((\div_320|count[14]~46\) # (GND)))
-- \div_320|count[15]~48\ = CARRY((!\div_320|count[14]~46\) # (!\div_320|count\(15)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(15),
	datad => VCC,
	cin => \div_320|count[14]~46\,
	combout => \div_320|count[15]~47_combout\,
	cout => \div_320|count[15]~48\);

-- Location: FF_X37_Y3_N15
\div_320|count[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[15]~47_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(15));

-- Location: LCCOMB_X37_Y3_N16
\div_320|count[16]~49\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|count[16]~49_combout\ = \div_320|count[15]~48\ $ (!\div_320|count\(16))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000000001111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \div_320|count\(16),
	cin => \div_320|count[15]~48\,
	combout => \div_320|count[16]~49_combout\);

-- Location: FF_X37_Y3_N17
\div_320|count[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~inputclkctrl_outclk\,
	d => \div_320|count[16]~49_combout\,
	sclr => \div_320|LessThan0~3_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|count\(16));

-- Location: LCCOMB_X37_Y3_N24
\div_320|LessThan0~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|LessThan0~1_combout\ = (!\div_320|count\(13) & (!\div_320|count\(16) & (!\div_320|count\(15) & !\div_320|count\(14))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(13),
	datab => \div_320|count\(16),
	datac => \div_320|count\(15),
	datad => \div_320|count\(14),
	combout => \div_320|LessThan0~1_combout\);

-- Location: LCCOMB_X37_Y3_N18
\div_320|LessThan0~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|LessThan0~0_combout\ = (!\div_320|count\(11) & (!\div_320|count\(9) & (!\div_320|count\(12) & !\div_320|count\(10))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(11),
	datab => \div_320|count\(9),
	datac => \div_320|count\(12),
	datad => \div_320|count\(10),
	combout => \div_320|LessThan0~0_combout\);

-- Location: LCCOMB_X37_Y4_N10
\div_320|LessThan0~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|LessThan0~3_combout\ = (((\div_320|count\(8) & !\div_320|LessThan0~2_combout\)) # (!\div_320|LessThan0~0_combout\)) # (!\div_320|LessThan0~1_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010111111111111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \div_320|count\(8),
	datab => \div_320|LessThan0~2_combout\,
	datac => \div_320|LessThan0~1_combout\,
	datad => \div_320|LessThan0~0_combout\,
	combout => \div_320|LessThan0~3_combout\);

-- Location: LCCOMB_X37_Y4_N6
\div_320|estado~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \div_320|estado~0_combout\ = \div_320|estado~q\ $ (\div_320|LessThan0~3_combout\)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \div_320|estado~q\,
	datad => \div_320|LessThan0~3_combout\,
	combout => \div_320|estado~0_combout\);

-- Location: FF_X37_Y4_N7
\div_320|estado\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \MAX10_CLK1_50~input_o\,
	d => \div_320|estado~0_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \div_320|estado~q\);

-- Location: LCCOMB_X36_Y4_N6
\gerador|clk_ativo\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|clk_ativo~combout\ = LCELL((\SW[0]~input_o\ & ((\div_320|estado~q\))) # (!\SW[0]~input_o\ & (\div_200|estado~q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111110000001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \div_200|estado~q\,
	datac => \SW[0]~input_o\,
	datad => \div_320|estado~q\,
	combout => \gerador|clk_ativo~combout\);

-- Location: CLKCTRL_G15
\gerador|clk_ativo~clkctrl\ : fiftyfivenm_clkctrl
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	ena_register_mode => "none")
-- pragma translate_on
PORT MAP (
	inclk => \gerador|clk_ativo~clkctrl_INCLK_bus\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	outclk => \gerador|clk_ativo~clkctrl_outclk\);

-- Location: LCCOMB_X34_Y5_N2
\gerador|dac_out[0]~32\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out[0]~32_combout\ = !\SW[9]~input_o\

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \SW[9]~input_o\,
	combout => \gerador|dac_out[0]~32_combout\);

-- Location: FF_X34_Y5_N3
\gerador|dac_out[0]~2\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|dac_out[0]~32_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[0]~2_q\);

-- Location: LCCOMB_X31_Y5_N8
\gerador|indice[0]~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[0]~8_combout\ = \gerador|indice\(0) $ (VCC)
-- \gerador|indice[0]~9\ = CARRY(\gerador|indice\(0))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datad => VCC,
	combout => \gerador|indice[0]~8_combout\,
	cout => \gerador|indice[0]~9\);

-- Location: FF_X31_Y5_N9
\gerador|indice[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[0]~8_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(0));

-- Location: LCCOMB_X31_Y5_N10
\gerador|indice[1]~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[1]~10_combout\ = (\gerador|indice\(1) & (!\gerador|indice[0]~9\)) # (!\gerador|indice\(1) & ((\gerador|indice[0]~9\) # (GND)))
-- \gerador|indice[1]~11\ = CARRY((!\gerador|indice[0]~9\) # (!\gerador|indice\(1)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gerador|indice\(1),
	datad => VCC,
	cin => \gerador|indice[0]~9\,
	combout => \gerador|indice[1]~10_combout\,
	cout => \gerador|indice[1]~11\);

-- Location: FF_X31_Y5_N11
\gerador|indice[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[1]~10_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(1));

-- Location: LCCOMB_X31_Y5_N12
\gerador|indice[2]~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[2]~12_combout\ = (\gerador|indice\(2) & (\gerador|indice[1]~11\ $ (GND))) # (!\gerador|indice\(2) & (!\gerador|indice[1]~11\ & VCC))
-- \gerador|indice[2]~13\ = CARRY((\gerador|indice\(2) & !\gerador|indice[1]~11\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010100001010",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datad => VCC,
	cin => \gerador|indice[1]~11\,
	combout => \gerador|indice[2]~12_combout\,
	cout => \gerador|indice[2]~13\);

-- Location: FF_X31_Y5_N13
\gerador|indice[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[2]~12_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(2));

-- Location: LCCOMB_X31_Y5_N14
\gerador|indice[3]~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[3]~14_combout\ = (\gerador|indice\(3) & (!\gerador|indice[2]~13\)) # (!\gerador|indice\(3) & ((\gerador|indice[2]~13\) # (GND)))
-- \gerador|indice[3]~15\ = CARRY((!\gerador|indice[2]~13\) # (!\gerador|indice\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110000111111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gerador|indice\(3),
	datad => VCC,
	cin => \gerador|indice[2]~13\,
	combout => \gerador|indice[3]~14_combout\,
	cout => \gerador|indice[3]~15\);

-- Location: FF_X31_Y5_N15
\gerador|indice[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[3]~14_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(3));

-- Location: LCCOMB_X31_Y5_N16
\gerador|indice[4]~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[4]~16_combout\ = (\gerador|indice\(4) & (\gerador|indice[3]~15\ $ (GND))) # (!\gerador|indice\(4) & (!\gerador|indice[3]~15\ & VCC))
-- \gerador|indice[4]~17\ = CARRY((\gerador|indice\(4) & !\gerador|indice[3]~15\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gerador|indice\(4),
	datad => VCC,
	cin => \gerador|indice[3]~15\,
	combout => \gerador|indice[4]~16_combout\,
	cout => \gerador|indice[4]~17\);

-- Location: FF_X31_Y5_N17
\gerador|indice[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[4]~16_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(4));

-- Location: LCCOMB_X31_Y5_N18
\gerador|indice[5]~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[5]~18_combout\ = (\gerador|indice\(5) & (!\gerador|indice[4]~17\)) # (!\gerador|indice\(5) & ((\gerador|indice[4]~17\) # (GND)))
-- \gerador|indice[5]~19\ = CARRY((!\gerador|indice[4]~17\) # (!\gerador|indice\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101001011111",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datad => VCC,
	cin => \gerador|indice[4]~17\,
	combout => \gerador|indice[5]~18_combout\,
	cout => \gerador|indice[5]~19\);

-- Location: FF_X31_Y5_N19
\gerador|indice[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[5]~18_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(5));

-- Location: LCCOMB_X31_Y5_N20
\gerador|indice[6]~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[6]~20_combout\ = (\gerador|indice\(6) & (\gerador|indice[5]~19\ $ (GND))) # (!\gerador|indice\(6) & (!\gerador|indice[5]~19\ & VCC))
-- \gerador|indice[6]~21\ = CARRY((\gerador|indice\(6) & !\gerador|indice[5]~19\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100001100001100",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datab => \gerador|indice\(6),
	datad => VCC,
	cin => \gerador|indice[5]~19\,
	combout => \gerador|indice[6]~20_combout\,
	cout => \gerador|indice[6]~21\);

-- Location: FF_X31_Y5_N21
\gerador|indice[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[6]~20_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(6));

-- Location: LCCOMB_X31_Y5_N22
\gerador|indice[7]~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|indice[7]~22_combout\ = \gerador|indice[6]~21\ $ (\gerador|indice\(7))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111111110000",
	sum_lutc_input => "cin")
-- pragma translate_on
PORT MAP (
	datad => \gerador|indice\(7),
	cin => \gerador|indice[6]~21\,
	combout => \gerador|indice[7]~22_combout\);

-- Location: FF_X31_Y5_N23
\gerador|indice[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|indice[7]~22_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|indice\(7));

-- Location: LCCOMB_X29_Y5_N16
\gerador|dac_out[0]~31\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out[0]~31_combout\ = !\gerador|indice\(7)

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111100001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gerador|indice\(7),
	combout => \gerador|dac_out[0]~31_combout\);

-- Location: FF_X29_Y5_N17
\gerador|dac_out[0]~1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|dac_out[0]~31_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[0]~1_q\);

-- Location: LCCOMB_X34_Y5_N28
\gerador|Mux7~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~19_combout\ = (\gerador|indice\(5) & (!\gerador|indice\(3) & ((\gerador|indice\(4)) # (!\gerador|indice\(1))))) # (!\gerador|indice\(5) & ((\gerador|indice\(4) & ((\gerador|indice\(3)) # (!\gerador|indice\(1)))) # (!\gerador|indice\(4) & 
-- (\gerador|indice\(1) $ (\gerador|indice\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010110011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux7~19_combout\);

-- Location: LCCOMB_X34_Y5_N22
\gerador|Mux7~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~20_combout\ = (\gerador|indice\(4) & (\gerador|indice\(5) & ((\gerador|indice\(1)) # (!\gerador|indice\(3))))) # (!\gerador|indice\(4) & ((\gerador|indice\(1) $ (\gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001110111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux7~20_combout\);

-- Location: LCCOMB_X34_Y5_N0
\gerador|Mux7~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~21_combout\ = (\gerador|indice\(1) & (\gerador|indice\(3) & (\gerador|indice\(4) $ (!\gerador|indice\(5))))) # (!\gerador|indice\(1) & (\gerador|indice\(5) & (\gerador|indice\(3) $ (!\gerador|indice\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001010010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(5),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux7~21_combout\);

-- Location: LCCOMB_X34_Y5_N30
\gerador|Mux7~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~22_combout\ = (\gerador|indice\(0) & (\gerador|indice\(2))) # (!\gerador|indice\(0) & ((\gerador|indice\(2) & (\gerador|Mux7~20_combout\)) # (!\gerador|indice\(2) & ((!\gerador|Mux7~21_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(2),
	datac => \gerador|Mux7~20_combout\,
	datad => \gerador|Mux7~21_combout\,
	combout => \gerador|Mux7~22_combout\);

-- Location: LCCOMB_X34_Y5_N12
\gerador|Mux7~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~23_combout\ = (\gerador|indice\(1) & (((!\gerador|indice\(3))) # (!\gerador|indice\(5)))) # (!\gerador|indice\(1) & ((\gerador|indice\(4)) # ((\gerador|indice\(5) & \gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111011111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux7~23_combout\);

-- Location: LCCOMB_X34_Y5_N14
\gerador|Mux7~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~24_combout\ = (\gerador|indice\(0) & ((\gerador|Mux7~22_combout\ & ((!\gerador|Mux7~23_combout\))) # (!\gerador|Mux7~22_combout\ & (\gerador|Mux7~19_combout\)))) # (!\gerador|indice\(0) & (((\gerador|Mux7~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100011111000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|Mux7~19_combout\,
	datac => \gerador|Mux7~22_combout\,
	datad => \gerador|Mux7~23_combout\,
	combout => \gerador|Mux7~24_combout\);

-- Location: LCCOMB_X35_Y5_N14
\gerador|Mux7~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~0_combout\ = (\gerador|indice\(5) & ((\gerador|indice\(2)) # ((\gerador|indice\(4)) # (!\gerador|indice\(0))))) # (!\gerador|indice\(5) & (\gerador|indice\(2) $ (\gerador|indice\(4) $ (\gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110100111011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux7~0_combout\);

-- Location: LCCOMB_X35_Y5_N26
\gerador|Mux7~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~4_combout\ = (\gerador|indice\(4) & (!\gerador|indice\(5) & ((!\gerador|indice\(0)) # (!\gerador|indice\(2))))) # (!\gerador|indice\(4) & (\gerador|indice\(0) & ((!\gerador|indice\(2)) # (!\gerador|indice\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001011100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux7~4_combout\);

-- Location: LCCOMB_X35_Y5_N4
\gerador|Mux7~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~1_combout\ = (\gerador|indice\(2) & ((\gerador|indice\(4)) # ((!\gerador|indice\(0) & !\gerador|indice\(5))))) # (!\gerador|indice\(2) & (((\gerador|indice\(0)) # (\gerador|indice\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111110111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux7~1_combout\);

-- Location: LCCOMB_X35_Y5_N10
\gerador|Mux7~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~2_combout\ = (\gerador|indice\(2) & ((\gerador|indice\(4)) # ((!\gerador|indice\(0) & !\gerador|indice\(5))))) # (!\gerador|indice\(2) & (\gerador|indice\(0) & (!\gerador|indice\(4))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010010010100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux7~2_combout\);

-- Location: LCCOMB_X35_Y5_N24
\gerador|Mux7~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~3_combout\ = (\gerador|indice\(1) & (\gerador|indice\(3))) # (!\gerador|indice\(1) & ((\gerador|indice\(3) & (!\gerador|Mux7~1_combout\)) # (!\gerador|indice\(3) & ((\gerador|Mux7~2_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001110110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|indice\(3),
	datac => \gerador|Mux7~1_combout\,
	datad => \gerador|Mux7~2_combout\,
	combout => \gerador|Mux7~3_combout\);

-- Location: LCCOMB_X35_Y5_N12
\gerador|Mux7~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~5_combout\ = (\gerador|indice\(1) & ((\gerador|Mux7~3_combout\ & ((\gerador|Mux7~4_combout\))) # (!\gerador|Mux7~3_combout\ & (\gerador|Mux7~0_combout\)))) # (!\gerador|indice\(1) & (((\gerador|Mux7~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|Mux7~0_combout\,
	datac => \gerador|Mux7~4_combout\,
	datad => \gerador|Mux7~3_combout\,
	combout => \gerador|Mux7~5_combout\);

-- Location: LCCOMB_X34_Y5_N18
\gerador|Mux7~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~16_combout\ = (\gerador|indice\(1) & ((\gerador|indice\(5)) # (\gerador|indice\(3) $ (\gerador|indice\(4))))) # (!\gerador|indice\(1) & ((\gerador|indice\(3)) # (\gerador|indice\(4) $ (\gerador|indice\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111011010111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(5),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux7~16_combout\);

-- Location: LCCOMB_X34_Y5_N26
\gerador|Mux7~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~12_combout\ = (\gerador|indice\(4) & (\gerador|indice\(3) $ (((!\gerador|indice\(1)))))) # (!\gerador|indice\(4) & ((\gerador|indice\(5)) # ((!\gerador|indice\(3) & \gerador|indice\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100101110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(5),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux7~12_combout\);

-- Location: LCCOMB_X34_Y5_N8
\gerador|Mux7~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~13_combout\ = (\gerador|indice\(5) & ((\gerador|indice\(1) & ((!\gerador|indice\(3)) # (!\gerador|indice\(4)))) # (!\gerador|indice\(1) & (\gerador|indice\(4) $ (!\gerador|indice\(3)))))) # (!\gerador|indice\(5) & (\gerador|indice\(3) & 
-- ((\gerador|indice\(1)) # (!\gerador|indice\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110110110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux7~13_combout\);

-- Location: LCCOMB_X34_Y5_N6
\gerador|Mux7~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~14_combout\ = (\gerador|indice\(1) & (((!\gerador|indice\(3) & !\gerador|indice\(5))) # (!\gerador|indice\(4)))) # (!\gerador|indice\(1) & ((\gerador|indice\(3)) # ((\gerador|indice\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(5),
	datad => \gerador|indice\(4),
	combout => \gerador|Mux7~14_combout\);

-- Location: LCCOMB_X34_Y5_N24
\gerador|Mux7~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~15_combout\ = (\gerador|indice\(0) & (\gerador|indice\(2))) # (!\gerador|indice\(0) & ((\gerador|indice\(2) & (\gerador|Mux7~13_combout\)) # (!\gerador|indice\(2) & ((!\gerador|Mux7~14_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(2),
	datac => \gerador|Mux7~13_combout\,
	datad => \gerador|Mux7~14_combout\,
	combout => \gerador|Mux7~15_combout\);

-- Location: LCCOMB_X34_Y5_N4
\gerador|Mux7~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~17_combout\ = (\gerador|indice\(0) & ((\gerador|Mux7~15_combout\ & (\gerador|Mux7~16_combout\)) # (!\gerador|Mux7~15_combout\ & ((!\gerador|Mux7~12_combout\))))) # (!\gerador|indice\(0) & (((\gerador|Mux7~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|Mux7~16_combout\,
	datac => \gerador|Mux7~12_combout\,
	datad => \gerador|Mux7~15_combout\,
	combout => \gerador|Mux7~17_combout\);

-- Location: LCCOMB_X30_Y5_N12
\gerador|Mux7~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~10_combout\ = (\gerador|indice\(0) & ((\gerador|indice\(2)) # ((!\gerador|indice\(5) & \gerador|indice\(4))))) # (!\gerador|indice\(0) & ((\gerador|indice\(2) $ (\gerador|indice\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100011111110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(4),
	combout => \gerador|Mux7~10_combout\);

-- Location: LCCOMB_X30_Y5_N4
\gerador|Mux7~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~6_combout\ = (\gerador|indice\(2) & (\gerador|indice\(5) & (\gerador|indice\(0)))) # (!\gerador|indice\(2) & (\gerador|indice\(4) & ((!\gerador|indice\(0)) # (!\gerador|indice\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001010110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(4),
	combout => \gerador|Mux7~6_combout\);

-- Location: LCCOMB_X30_Y5_N30
\gerador|Mux7~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~7_combout\ = (\gerador|indice\(5) & (\gerador|indice\(4) $ (\gerador|indice\(2) $ (\gerador|indice\(0))))) # (!\gerador|indice\(5) & (\gerador|indice\(4) & (\gerador|indice\(2) & !\gerador|indice\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000001001101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux7~7_combout\);

-- Location: LCCOMB_X30_Y5_N20
\gerador|Mux7~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~8_combout\ = (\gerador|indice\(4) & (!\gerador|indice\(0) & ((\gerador|indice\(5)) # (\gerador|indice\(2))))) # (!\gerador|indice\(4) & (\gerador|indice\(5) & ((\gerador|indice\(2)) # (\gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001011101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(4),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux7~8_combout\);

-- Location: LCCOMB_X30_Y5_N6
\gerador|Mux7~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~9_combout\ = (\gerador|indice\(3) & ((\gerador|indice\(1)) # ((!\gerador|Mux7~7_combout\)))) # (!\gerador|indice\(3) & (!\gerador|indice\(1) & ((\gerador|Mux7~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001101110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(1),
	datac => \gerador|Mux7~7_combout\,
	datad => \gerador|Mux7~8_combout\,
	combout => \gerador|Mux7~9_combout\);

-- Location: LCCOMB_X30_Y5_N10
\gerador|Mux7~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~11_combout\ = (\gerador|indice\(1) & ((\gerador|Mux7~9_combout\ & (!\gerador|Mux7~10_combout\)) # (!\gerador|Mux7~9_combout\ & ((\gerador|Mux7~6_combout\))))) # (!\gerador|indice\(1) & (((\gerador|Mux7~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux7~10_combout\,
	datab => \gerador|indice\(1),
	datac => \gerador|Mux7~6_combout\,
	datad => \gerador|Mux7~9_combout\,
	combout => \gerador|Mux7~11_combout\);

-- Location: LCCOMB_X34_Y5_N10
\gerador|Mux7~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~18_combout\ = (\gerador|indice\(6) & (\gerador|indice\(7))) # (!\gerador|indice\(6) & ((\gerador|indice\(7) & ((\gerador|Mux7~11_combout\))) # (!\gerador|indice\(7) & (\gerador|Mux7~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(6),
	datab => \gerador|indice\(7),
	datac => \gerador|Mux7~17_combout\,
	datad => \gerador|Mux7~11_combout\,
	combout => \gerador|Mux7~18_combout\);

-- Location: LCCOMB_X34_Y5_N16
\gerador|Mux7~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux7~25_combout\ = (\gerador|indice\(6) & ((\gerador|Mux7~18_combout\ & (\gerador|Mux7~24_combout\)) # (!\gerador|Mux7~18_combout\ & ((\gerador|Mux7~5_combout\))))) # (!\gerador|indice\(6) & (((\gerador|Mux7~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(6),
	datab => \gerador|Mux7~24_combout\,
	datac => \gerador|Mux7~5_combout\,
	datad => \gerador|Mux7~18_combout\,
	combout => \gerador|Mux7~25_combout\);

-- Location: FF_X34_Y5_N17
\gerador|dac_out[0]~0\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|Mux7~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[0]~0_q\);

-- Location: LCCOMB_X30_Y4_N28
\gerador|dac_out~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~21_combout\ = (\gerador|dac_out[0]~2_q\ & (\gerador|dac_out[0]~1_q\)) # (!\gerador|dac_out[0]~2_q\ & ((\gerador|dac_out[0]~0_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|dac_out[0]~2_q\,
	datab => \gerador|dac_out[0]~1_q\,
	datad => \gerador|dac_out[0]~0_q\,
	combout => \gerador|dac_out~21_combout\);

-- Location: LCCOMB_X29_Y5_N0
\gerador|Mux6~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~19_combout\ = (\gerador|indice\(5) & (\gerador|indice\(3) $ (((!\gerador|indice\(2)) # (!\gerador|indice\(1)))))) # (!\gerador|indice\(5) & (\gerador|indice\(3) & ((!\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux6~19_combout\);

-- Location: LCCOMB_X29_Y5_N4
\gerador|Mux6~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~23_combout\ = (\gerador|indice\(3) & (!\gerador|indice\(2) & ((\gerador|indice\(1)) # (!\gerador|indice\(5))))) # (!\gerador|indice\(3) & (\gerador|indice\(5) & (!\gerador|indice\(1) & \gerador|indice\(2))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010010100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux6~23_combout\);

-- Location: LCCOMB_X29_Y5_N26
\gerador|Mux6~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~20_combout\ = (\gerador|indice\(5) & (\gerador|indice\(1) $ (((!\gerador|indice\(2) & !\gerador|indice\(3)))))) # (!\gerador|indice\(5) & (!\gerador|indice\(2) & ((\gerador|indice\(1)) # (\gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100101010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux6~20_combout\);

-- Location: LCCOMB_X29_Y5_N24
\gerador|Mux6~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~21_combout\ = (\gerador|indice\(3) & ((\gerador|indice\(2) & ((\gerador|indice\(5)))) # (!\gerador|indice\(2) & ((!\gerador|indice\(5)) # (!\gerador|indice\(1)))))) # (!\gerador|indice\(3) & (\gerador|indice\(2) $ (((\gerador|indice\(1)) # 
-- (\gerador|indice\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011010101010110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux6~21_combout\);

-- Location: LCCOMB_X29_Y5_N18
\gerador|Mux6~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~22_combout\ = (\gerador|indice\(4) & (\gerador|indice\(0))) # (!\gerador|indice\(4) & ((\gerador|indice\(0) & (\gerador|Mux6~20_combout\)) # (!\gerador|indice\(0) & ((!\gerador|Mux6~21_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(0),
	datac => \gerador|Mux6~20_combout\,
	datad => \gerador|Mux6~21_combout\,
	combout => \gerador|Mux6~22_combout\);

-- Location: LCCOMB_X29_Y5_N6
\gerador|Mux6~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~24_combout\ = (\gerador|indice\(4) & ((\gerador|Mux6~22_combout\ & ((!\gerador|Mux6~23_combout\))) # (!\gerador|Mux6~22_combout\ & (\gerador|Mux6~19_combout\)))) # (!\gerador|indice\(4) & (((\gerador|Mux6~22_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|Mux6~19_combout\,
	datac => \gerador|Mux6~23_combout\,
	datad => \gerador|Mux6~22_combout\,
	combout => \gerador|Mux6~24_combout\);

-- Location: LCCOMB_X29_Y5_N30
\gerador|Mux6~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~4_combout\ = (!\gerador|indice\(2) & (!\gerador|indice\(1) & !\gerador|indice\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000000101",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux6~4_combout\);

-- Location: LCCOMB_X29_Y5_N28
\gerador|Mux6~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~0_combout\ = (\gerador|indice\(3) & (\gerador|indice\(1) $ (((!\gerador|indice\(2)))))) # (!\gerador|indice\(3) & (\gerador|indice\(1) & ((\gerador|indice\(0)) # (!\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100001100110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux6~0_combout\);

-- Location: LCCOMB_X29_Y5_N22
\gerador|Mux6~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~2_combout\ = (\gerador|indice\(0) & (((!\gerador|indice\(1))))) # (!\gerador|indice\(0) & ((\gerador|indice\(3) & ((\gerador|indice\(1)) # (!\gerador|indice\(2)))) # (!\gerador|indice\(3) & (\gerador|indice\(1) $ (\gerador|indice\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010110100111110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux6~2_combout\);

-- Location: LCCOMB_X30_Y5_N8
\gerador|Mux6~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~1_combout\ = (\gerador|indice\(2) & (((\gerador|indice\(3)) # (!\gerador|indice\(1))))) # (!\gerador|indice\(2) & ((\gerador|indice\(0) & ((\gerador|indice\(1)) # (!\gerador|indice\(3)))) # (!\gerador|indice\(0) & (\gerador|indice\(1) & 
-- !\gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110101001011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux6~1_combout\);

-- Location: LCCOMB_X29_Y5_N12
\gerador|Mux6~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~3_combout\ = (\gerador|indice\(4) & (\gerador|indice\(5))) # (!\gerador|indice\(4) & ((\gerador|indice\(5) & ((\gerador|Mux6~1_combout\))) # (!\gerador|indice\(5) & (!\gerador|Mux6~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110110001001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(5),
	datac => \gerador|Mux6~2_combout\,
	datad => \gerador|Mux6~1_combout\,
	combout => \gerador|Mux6~3_combout\);

-- Location: LCCOMB_X29_Y5_N8
\gerador|Mux6~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~5_combout\ = (\gerador|indice\(4) & ((\gerador|Mux6~3_combout\ & (\gerador|Mux6~4_combout\)) # (!\gerador|Mux6~3_combout\ & ((!\gerador|Mux6~0_combout\))))) # (!\gerador|indice\(4) & (((\gerador|Mux6~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111100110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux6~4_combout\,
	datab => \gerador|Mux6~0_combout\,
	datac => \gerador|indice\(4),
	datad => \gerador|Mux6~3_combout\,
	combout => \gerador|Mux6~5_combout\);

-- Location: LCCOMB_X32_Y5_N16
\gerador|Mux6~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~6_combout\ = (\gerador|indice\(2) & ((\gerador|indice\(0) & ((\gerador|indice\(1)) # (!\gerador|indice\(3)))) # (!\gerador|indice\(0) & (\gerador|indice\(1) & !\gerador|indice\(3))))) # (!\gerador|indice\(2) & (((!\gerador|indice\(1) & 
-- \gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000010110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux6~6_combout\);

-- Location: LCCOMB_X32_Y5_N24
\gerador|Mux6~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~10_combout\ = (\gerador|indice\(0) & ((\gerador|indice\(3) & (\gerador|indice\(2) $ (\gerador|indice\(1)))) # (!\gerador|indice\(3) & ((\gerador|indice\(2)) # (!\gerador|indice\(1)))))) # (!\gerador|indice\(0) & (((\gerador|indice\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111101111000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux6~10_combout\);

-- Location: LCCOMB_X32_Y5_N4
\gerador|Mux6~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~8_combout\ = (\gerador|indice\(1) & (\gerador|indice\(2) & \gerador|indice\(3)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux6~8_combout\);

-- Location: LCCOMB_X32_Y5_N6
\gerador|Mux6~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~7_combout\ = (\gerador|indice\(3) & ((\gerador|indice\(1)) # ((\gerador|indice\(0) & !\gerador|indice\(2))))) # (!\gerador|indice\(3) & ((\gerador|indice\(2) $ (\gerador|indice\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111101011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux6~7_combout\);

-- Location: LCCOMB_X32_Y5_N10
\gerador|Mux6~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~9_combout\ = (\gerador|indice\(4) & (\gerador|indice\(5))) # (!\gerador|indice\(4) & ((\gerador|indice\(5) & ((\gerador|Mux6~7_combout\))) # (!\gerador|indice\(5) & (\gerador|Mux6~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(5),
	datac => \gerador|Mux6~8_combout\,
	datad => \gerador|Mux6~7_combout\,
	combout => \gerador|Mux6~9_combout\);

-- Location: LCCOMB_X32_Y5_N26
\gerador|Mux6~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~11_combout\ = (\gerador|indice\(4) & ((\gerador|Mux6~9_combout\ & ((!\gerador|Mux6~10_combout\))) # (!\gerador|Mux6~9_combout\ & (!\gerador|Mux6~6_combout\)))) # (!\gerador|indice\(4) & (((\gerador|Mux6~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111100100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|Mux6~6_combout\,
	datac => \gerador|Mux6~10_combout\,
	datad => \gerador|Mux6~9_combout\,
	combout => \gerador|Mux6~11_combout\);

-- Location: LCCOMB_X30_Y5_N26
\gerador|Mux6~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~12_combout\ = (\gerador|indice\(5) & (((\gerador|indice\(3) & \gerador|indice\(1))) # (!\gerador|indice\(2)))) # (!\gerador|indice\(5) & (\gerador|indice\(1) $ (((\gerador|indice\(3) & \gerador|indice\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux6~12_combout\);

-- Location: LCCOMB_X30_Y5_N14
\gerador|Mux6~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~16_combout\ = (\gerador|indice\(3) & (\gerador|indice\(2) $ (((!\gerador|indice\(5)) # (!\gerador|indice\(1)))))) # (!\gerador|indice\(3) & ((\gerador|indice\(2) & (!\gerador|indice\(1) & !\gerador|indice\(5))) # (!\gerador|indice\(2) & 
-- ((\gerador|indice\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000011100011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux6~16_combout\);

-- Location: LCCOMB_X30_Y5_N22
\gerador|Mux6~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~14_combout\ = (\gerador|indice\(2) & (!\gerador|indice\(3) & ((\gerador|indice\(5)) # (!\gerador|indice\(1))))) # (!\gerador|indice\(2) & (!\gerador|indice\(5) & (\gerador|indice\(1) & \gerador|indice\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000010010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux6~14_combout\);

-- Location: LCCOMB_X30_Y5_N24
\gerador|Mux6~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~13_combout\ = (\gerador|indice\(5) & (((\gerador|indice\(3)) # (!\gerador|indice\(2))))) # (!\gerador|indice\(5) & (\gerador|indice\(3) $ (((\gerador|indice\(1)) # (\gerador|indice\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101101011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux6~13_combout\);

-- Location: LCCOMB_X30_Y5_N28
\gerador|Mux6~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~15_combout\ = (\gerador|indice\(0) & ((\gerador|indice\(4)) # ((!\gerador|Mux6~13_combout\)))) # (!\gerador|indice\(0) & (!\gerador|indice\(4) & (!\gerador|Mux6~14_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000100110101011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(4),
	datac => \gerador|Mux6~14_combout\,
	datad => \gerador|Mux6~13_combout\,
	combout => \gerador|Mux6~15_combout\);

-- Location: LCCOMB_X30_Y5_N16
\gerador|Mux6~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~17_combout\ = (\gerador|indice\(4) & ((\gerador|Mux6~15_combout\ & ((\gerador|Mux6~16_combout\))) # (!\gerador|Mux6~15_combout\ & (!\gerador|Mux6~12_combout\)))) # (!\gerador|indice\(4) & (((\gerador|Mux6~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux6~12_combout\,
	datab => \gerador|indice\(4),
	datac => \gerador|Mux6~16_combout\,
	datad => \gerador|Mux6~15_combout\,
	combout => \gerador|Mux6~17_combout\);

-- Location: LCCOMB_X29_Y5_N2
\gerador|Mux6~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~18_combout\ = (\gerador|indice\(7) & ((\gerador|indice\(6)) # ((\gerador|Mux6~11_combout\)))) # (!\gerador|indice\(7) & (!\gerador|indice\(6) & ((\gerador|Mux6~17_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(7),
	datab => \gerador|indice\(6),
	datac => \gerador|Mux6~11_combout\,
	datad => \gerador|Mux6~17_combout\,
	combout => \gerador|Mux6~18_combout\);

-- Location: LCCOMB_X29_Y5_N14
\gerador|Mux6~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~25_combout\ = (\gerador|indice\(6) & ((\gerador|Mux6~18_combout\ & (\gerador|Mux6~24_combout\)) # (!\gerador|Mux6~18_combout\ & ((\gerador|Mux6~5_combout\))))) # (!\gerador|indice\(6) & (((\gerador|Mux6~18_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux6~24_combout\,
	datab => \gerador|indice\(6),
	datac => \gerador|Mux6~5_combout\,
	datad => \gerador|Mux6~18_combout\,
	combout => \gerador|Mux6~25_combout\);

-- Location: FF_X29_Y5_N15
\gerador|dac_out[1]~3\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|Mux6~25_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[1]~3_q\);

-- Location: LCCOMB_X30_Y4_N26
\gerador|dac_out~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~22_combout\ = (\gerador|dac_out[0]~2_q\ & (\gerador|dac_out[0]~1_q\)) # (!\gerador|dac_out[0]~2_q\ & ((\gerador|dac_out[1]~3_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|dac_out[0]~2_q\,
	datab => \gerador|dac_out[0]~1_q\,
	datac => \gerador|dac_out[1]~3_q\,
	combout => \gerador|dac_out~22_combout\);

-- Location: LCCOMB_X30_Y6_N12
\gerador|Mux5~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~1_combout\ = (\gerador|indice\(1) & (\gerador|indice\(2) & ((\gerador|indice\(5)) # (\gerador|indice\(0))))) # (!\gerador|indice\(1) & (\gerador|indice\(5) & ((\gerador|indice\(0)) # (!\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100101010000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(2),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux5~1_combout\);

-- Location: LCCOMB_X31_Y6_N14
\gerador|Mux5~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~0_combout\ = (\gerador|indice\(5) & (\gerador|indice\(2) $ (((\gerador|indice\(0)) # (\gerador|indice\(1)))))) # (!\gerador|indice\(5) & (\gerador|indice\(2) & ((\gerador|indice\(0)) # (\gerador|indice\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011011011001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux5~0_combout\);

-- Location: LCCOMB_X32_Y5_N20
\gerador|Mux5~22\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~22_combout\ = (\gerador|indice\(5) & (\gerador|indice\(1) $ (((\gerador|indice\(4)) # (!\gerador|indice\(2)))))) # (!\gerador|indice\(5) & (((\gerador|indice\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111100001110100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux5~22_combout\);

-- Location: LCCOMB_X32_Y5_N2
\gerador|Mux5~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~23_combout\ = (\gerador|indice\(3) & (\gerador|Mux5~22_combout\ $ (((\gerador|indice\(5) & \gerador|indice\(1)))))) # (!\gerador|indice\(3) & (\gerador|indice\(5) & (\gerador|indice\(1) & \gerador|Mux5~22_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110101010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(1),
	datad => \gerador|Mux5~22_combout\,
	combout => \gerador|Mux5~23_combout\);

-- Location: LCCOMB_X31_Y6_N20
\gerador|Mux5~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~2_combout\ = (\gerador|indice\(4) & ((\gerador|Mux5~23_combout\ & (!\gerador|Mux5~1_combout\)) # (!\gerador|Mux5~23_combout\ & ((\gerador|Mux5~0_combout\))))) # (!\gerador|indice\(4) & (((\gerador|Mux5~23_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux5~1_combout\,
	datab => \gerador|indice\(4),
	datac => \gerador|Mux5~0_combout\,
	datad => \gerador|Mux5~23_combout\,
	combout => \gerador|Mux5~2_combout\);

-- Location: LCCOMB_X30_Y6_N14
\gerador|Mux5~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~13_combout\ = (\gerador|indice\(5) & ((\gerador|indice\(3) & ((\gerador|indice\(2)) # (!\gerador|indice\(0)))) # (!\gerador|indice\(3) & ((\gerador|indice\(0)))))) # (!\gerador|indice\(5) & (\gerador|indice\(3) $ (((\gerador|indice\(2) & 
-- !\gerador|indice\(0))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110011010011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(3),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux5~13_combout\);

-- Location: LCCOMB_X30_Y6_N16
\gerador|Mux5~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~17_combout\ = (\gerador|indice\(5) & (\gerador|indice\(2) $ (((\gerador|indice\(3)) # (\gerador|indice\(0)))))) # (!\gerador|indice\(5) & (\gerador|indice\(3) & (!\gerador|indice\(2) & !\gerador|indice\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101000101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(3),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux5~17_combout\);

-- Location: LCCOMB_X30_Y5_N2
\gerador|Mux5~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~14_combout\ = (\gerador|indice\(2) & (\gerador|indice\(5) & ((!\gerador|indice\(3))))) # (!\gerador|indice\(2) & (!\gerador|indice\(0) & ((\gerador|indice\(5)) # (\gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000001110001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(2),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux5~14_combout\);

-- Location: LCCOMB_X30_Y5_N0
\gerador|Mux5~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~15_combout\ = (\gerador|indice\(2) & (\gerador|indice\(0) & ((\gerador|indice\(3)) # (\gerador|indice\(5))))) # (!\gerador|indice\(2) & ((\gerador|indice\(0) & ((!\gerador|indice\(5)))) # (!\gerador|indice\(0) & (\gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100011010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux5~15_combout\);

-- Location: LCCOMB_X31_Y6_N12
\gerador|Mux5~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~16_combout\ = (\gerador|indice\(4) & ((\gerador|indice\(1)) # ((\gerador|Mux5~14_combout\)))) # (!\gerador|indice\(4) & (!\gerador|indice\(1) & ((\gerador|Mux5~15_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(1),
	datac => \gerador|Mux5~14_combout\,
	datad => \gerador|Mux5~15_combout\,
	combout => \gerador|Mux5~16_combout\);

-- Location: LCCOMB_X31_Y6_N26
\gerador|Mux5~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~18_combout\ = (\gerador|indice\(1) & ((\gerador|Mux5~16_combout\ & ((!\gerador|Mux5~17_combout\))) # (!\gerador|Mux5~16_combout\ & (!\gerador|Mux5~13_combout\)))) # (!\gerador|indice\(1) & (((\gerador|Mux5~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111101000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux5~13_combout\,
	datab => \gerador|indice\(1),
	datac => \gerador|Mux5~17_combout\,
	datad => \gerador|Mux5~16_combout\,
	combout => \gerador|Mux5~18_combout\);

-- Location: LCCOMB_X31_Y6_N30
\gerador|Mux5~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~10_combout\ = (\gerador|indice\(0) & (((\gerador|indice\(3)) # (!\gerador|indice\(2))))) # (!\gerador|indice\(0) & ((\gerador|indice\(5) & (\gerador|indice\(3) & !\gerador|indice\(2))) # (!\gerador|indice\(5) & ((\gerador|indice\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011000111101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux5~10_combout\);

-- Location: LCCOMB_X31_Y6_N22
\gerador|Mux5~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~6_combout\ = (\gerador|indice\(0) & (\gerador|indice\(3) $ (((!\gerador|indice\(2) & \gerador|indice\(5)))))) # (!\gerador|indice\(0) & ((\gerador|indice\(5) & ((\gerador|indice\(3)))) # (!\gerador|indice\(5) & (\gerador|indice\(2) & 
-- !\gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011110001000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(5),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux5~6_combout\);

-- Location: LCCOMB_X31_Y6_N8
\gerador|Mux5~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~7_combout\ = (\gerador|indice\(3) & (!\gerador|indice\(5) & ((\gerador|indice\(0)) # (!\gerador|indice\(2))))) # (!\gerador|indice\(3) & (\gerador|indice\(0) & ((\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100110000001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(5),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux5~7_combout\);

-- Location: LCCOMB_X31_Y6_N6
\gerador|Mux5~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~8_combout\ = (\gerador|indice\(0) & ((\gerador|indice\(3) & (!\gerador|indice\(5) & !\gerador|indice\(2))) # (!\gerador|indice\(3) & ((\gerador|indice\(2)))))) # (!\gerador|indice\(0) & (!\gerador|indice\(5) & ((\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101100100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux5~8_combout\);

-- Location: LCCOMB_X31_Y6_N24
\gerador|Mux5~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~9_combout\ = (\gerador|indice\(4) & (\gerador|indice\(1))) # (!\gerador|indice\(4) & ((\gerador|indice\(1) & (\gerador|Mux5~7_combout\)) # (!\gerador|indice\(1) & ((!\gerador|Mux5~8_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100100011011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(1),
	datac => \gerador|Mux5~7_combout\,
	datad => \gerador|Mux5~8_combout\,
	combout => \gerador|Mux5~9_combout\);

-- Location: LCCOMB_X31_Y6_N4
\gerador|Mux5~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~11_combout\ = (\gerador|indice\(4) & ((\gerador|Mux5~9_combout\ & (!\gerador|Mux5~10_combout\)) # (!\gerador|Mux5~9_combout\ & ((\gerador|Mux5~6_combout\))))) # (!\gerador|indice\(4) & (((\gerador|Mux5~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111011111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux5~10_combout\,
	datab => \gerador|indice\(4),
	datac => \gerador|Mux5~6_combout\,
	datad => \gerador|Mux5~9_combout\,
	combout => \gerador|Mux5~11_combout\);

-- Location: LCCOMB_X31_Y5_N2
\gerador|Mux5~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~4_combout\ = (\gerador|indice\(1) & ((\gerador|indice\(5)) # ((\gerador|indice\(0) & !\gerador|indice\(2))))) # (!\gerador|indice\(1) & ((\gerador|indice\(2)) # ((\gerador|indice\(5) & \gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110111101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux5~4_combout\);

-- Location: LCCOMB_X31_Y6_N10
\gerador|Mux5~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~3_combout\ = (\gerador|indice\(5) & (!\gerador|indice\(2) & ((!\gerador|indice\(1)) # (!\gerador|indice\(0))))) # (!\gerador|indice\(5) & (\gerador|indice\(2) $ (((\gerador|indice\(0) & \gerador|indice\(1))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001001101101100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux5~3_combout\);

-- Location: LCCOMB_X31_Y6_N28
\gerador|Mux5~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~5_combout\ = (\gerador|indice\(3) & ((\gerador|indice\(4)) # ((\gerador|Mux5~3_combout\)))) # (!\gerador|indice\(3) & (!\gerador|indice\(4) & (\gerador|Mux5~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(4),
	datac => \gerador|Mux5~4_combout\,
	datad => \gerador|Mux5~3_combout\,
	combout => \gerador|Mux5~5_combout\);

-- Location: LCCOMB_X31_Y6_N16
\gerador|Mux5~20\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~20_combout\ = (\gerador|Mux5~5_combout\ & ((\gerador|indice\(1)) # ((!\gerador|indice\(2) & !\gerador|indice\(5))))) # (!\gerador|Mux5~5_combout\ & (\gerador|indice\(2) & ((!\gerador|indice\(5)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100110100001010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(5),
	datad => \gerador|Mux5~5_combout\,
	combout => \gerador|Mux5~20_combout\);

-- Location: LCCOMB_X31_Y6_N2
\gerador|Mux5~21\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~21_combout\ = (\gerador|indice\(4) & (\gerador|Mux5~20_combout\ & ((!\gerador|indice\(1)) # (!\gerador|Mux5~5_combout\)))) # (!\gerador|indice\(4) & (\gerador|Mux5~5_combout\ & ((\gerador|Mux5~20_combout\) # (!\gerador|indice\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110111000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|Mux5~5_combout\,
	datac => \gerador|indice\(1),
	datad => \gerador|Mux5~20_combout\,
	combout => \gerador|Mux5~21_combout\);

-- Location: LCCOMB_X31_Y6_N18
\gerador|Mux5~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~12_combout\ = (\gerador|indice\(6) & ((\gerador|indice\(7)) # ((\gerador|Mux5~21_combout\)))) # (!\gerador|indice\(6) & (!\gerador|indice\(7) & (\gerador|Mux5~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(6),
	datab => \gerador|indice\(7),
	datac => \gerador|Mux5~11_combout\,
	datad => \gerador|Mux5~21_combout\,
	combout => \gerador|Mux5~12_combout\);

-- Location: LCCOMB_X31_Y6_N0
\gerador|Mux5~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux5~19_combout\ = (\gerador|indice\(7) & ((\gerador|Mux5~12_combout\ & ((\gerador|Mux5~18_combout\))) # (!\gerador|Mux5~12_combout\ & (\gerador|Mux5~2_combout\)))) # (!\gerador|indice\(7) & (((\gerador|Mux5~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(7),
	datab => \gerador|Mux5~2_combout\,
	datac => \gerador|Mux5~18_combout\,
	datad => \gerador|Mux5~12_combout\,
	combout => \gerador|Mux5~19_combout\);

-- Location: FF_X31_Y6_N1
\gerador|dac_out[2]~6\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|Mux5~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[2]~6_q\);

-- Location: LCCOMB_X30_Y4_N12
\gerador|dac_out~23\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~23_combout\ = (\gerador|dac_out[0]~2_q\ & (\gerador|dac_out[0]~1_q\)) # (!\gerador|dac_out[0]~2_q\ & ((\gerador|dac_out[2]~6_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gerador|dac_out[0]~1_q\,
	datac => \gerador|dac_out[0]~2_q\,
	datad => \gerador|dac_out[2]~6_q\,
	combout => \gerador|dac_out~23_combout\);

-- Location: LCCOMB_X27_Y5_N10
\gerador|Mux4~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~13_combout\ = (\gerador|indice\(5) & (!\gerador|indice\(0) & ((\gerador|indice\(4)) # (!\gerador|indice\(3))))) # (!\gerador|indice\(5) & (\gerador|indice\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010001110101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~13_combout\);

-- Location: LCCOMB_X27_Y5_N2
\gerador|Mux4~17\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~17_combout\ = (\gerador|indice\(4) & (((!\gerador|indice\(5)) # (!\gerador|indice\(3))))) # (!\gerador|indice\(4) & ((\gerador|indice\(0) & (\gerador|indice\(3) & \gerador|indice\(5))) # (!\gerador|indice\(0) & ((\gerador|indice\(3)) # 
-- (\gerador|indice\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101101110111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~17_combout\);

-- Location: LCCOMB_X27_Y5_N30
\gerador|Mux4~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~15_combout\ = (\gerador|indice\(3) & ((\gerador|indice\(0) & ((!\gerador|indice\(5)))) # (!\gerador|indice\(0) & ((\gerador|indice\(5)) # (!\gerador|indice\(4)))))) # (!\gerador|indice\(3) & ((\gerador|indice\(4) & ((\gerador|indice\(0)) # 
-- (!\gerador|indice\(5)))) # (!\gerador|indice\(4) & ((\gerador|indice\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011110111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~15_combout\);

-- Location: LCCOMB_X27_Y5_N24
\gerador|Mux4~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~14_combout\ = (\gerador|indice\(4) & ((\gerador|indice\(3) $ (!\gerador|indice\(0))) # (!\gerador|indice\(5)))) # (!\gerador|indice\(4) & (\gerador|indice\(3) $ (((\gerador|indice\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001001111101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(3),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~14_combout\);

-- Location: LCCOMB_X27_Y5_N20
\gerador|Mux4~16\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~16_combout\ = (\gerador|indice\(2) & ((\gerador|indice\(1)) # ((!\gerador|Mux4~14_combout\)))) # (!\gerador|indice\(2) & (!\gerador|indice\(1) & (\gerador|Mux4~15_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100010111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(1),
	datac => \gerador|Mux4~15_combout\,
	datad => \gerador|Mux4~14_combout\,
	combout => \gerador|Mux4~16_combout\);

-- Location: LCCOMB_X27_Y5_N4
\gerador|Mux4~18\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~18_combout\ = (\gerador|indice\(1) & ((\gerador|Mux4~16_combout\ & ((!\gerador|Mux4~17_combout\))) # (!\gerador|Mux4~16_combout\ & (\gerador|Mux4~13_combout\)))) # (!\gerador|indice\(1) & (((\gerador|Mux4~16_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011111110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux4~13_combout\,
	datab => \gerador|indice\(1),
	datac => \gerador|Mux4~17_combout\,
	datad => \gerador|Mux4~16_combout\,
	combout => \gerador|Mux4~18_combout\);

-- Location: LCCOMB_X30_Y5_N18
\gerador|Mux6~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~26_combout\ = (!\gerador|indice\(2) & !\gerador|indice\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000000001111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux6~26_combout\);

-- Location: LCCOMB_X29_Y5_N20
\gerador|Mux4~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~0_combout\ = (\gerador|indice\(5) & (((\gerador|indice\(0))))) # (!\gerador|indice\(5) & ((\gerador|indice\(2)) # ((\gerador|indice\(1) & \gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111000011101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~0_combout\);

-- Location: LCCOMB_X29_Y5_N10
\gerador|Mux4~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~1_combout\ = (\gerador|indice\(5) & (((\gerador|Mux6~4_combout\ & !\gerador|Mux4~0_combout\)))) # (!\gerador|indice\(5) & (\gerador|indice\(3) $ (((\gerador|Mux4~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001000111100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(5),
	datac => \gerador|Mux6~4_combout\,
	datad => \gerador|Mux4~0_combout\,
	combout => \gerador|Mux4~1_combout\);

-- Location: LCCOMB_X27_Y5_N26
\gerador|Mux4~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~2_combout\ = (\gerador|indice\(4) & (!\gerador|indice\(5) & (!\gerador|Mux6~26_combout\))) # (!\gerador|indice\(4) & (((\gerador|Mux4~1_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101011100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(5),
	datac => \gerador|Mux6~26_combout\,
	datad => \gerador|Mux4~1_combout\,
	combout => \gerador|Mux4~2_combout\);

-- Location: LCCOMB_X27_Y5_N28
\gerador|Mux4~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~6_combout\ = (\gerador|indice\(4) & ((\gerador|indice\(3) $ (!\gerador|indice\(5))))) # (!\gerador|indice\(4) & (!\gerador|indice\(5) & (\gerador|indice\(0) $ (\gerador|indice\(3)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000000011110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~6_combout\);

-- Location: LCCOMB_X27_Y5_N8
\gerador|Mux4~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~10_combout\ = (\gerador|indice\(5) & ((\gerador|indice\(4) & ((!\gerador|indice\(3)))) # (!\gerador|indice\(4) & ((\gerador|indice\(3)) # (!\gerador|indice\(0)))))) # (!\gerador|indice\(5) & ((\gerador|indice\(0) & ((\gerador|indice\(4)) # 
-- (!\gerador|indice\(3)))) # (!\gerador|indice\(0) & ((\gerador|indice\(3))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0110011110111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(3),
	combout => \gerador|Mux4~10_combout\);

-- Location: LCCOMB_X27_Y5_N22
\gerador|Mux4~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~7_combout\ = (\gerador|indice\(5) & (((!\gerador|indice\(4))))) # (!\gerador|indice\(5) & (\gerador|indice\(0) & ((\gerador|indice\(3)) # (!\gerador|indice\(4)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000111110001100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~7_combout\);

-- Location: LCCOMB_X27_Y5_N12
\gerador|Mux4~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~8_combout\ = (\gerador|indice\(3) & (((\gerador|indice\(0) & !\gerador|indice\(5))) # (!\gerador|indice\(4)))) # (!\gerador|indice\(3) & ((\gerador|indice\(4) & ((\gerador|indice\(0)) # (!\gerador|indice\(5)))) # (!\gerador|indice\(4) & 
-- ((\gerador|indice\(5))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100111111011010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(5),
	combout => \gerador|Mux4~8_combout\);

-- Location: LCCOMB_X27_Y5_N18
\gerador|Mux4~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~9_combout\ = (\gerador|indice\(2) & ((\gerador|indice\(1)) # ((\gerador|Mux4~7_combout\)))) # (!\gerador|indice\(2) & (!\gerador|indice\(1) & ((!\gerador|Mux4~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010111001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(1),
	datac => \gerador|Mux4~7_combout\,
	datad => \gerador|Mux4~8_combout\,
	combout => \gerador|Mux4~9_combout\);

-- Location: LCCOMB_X27_Y5_N14
\gerador|Mux4~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~11_combout\ = (\gerador|indice\(1) & ((\gerador|Mux4~9_combout\ & ((\gerador|Mux4~10_combout\))) # (!\gerador|Mux4~9_combout\ & (\gerador|Mux4~6_combout\)))) # (!\gerador|indice\(1) & (((\gerador|Mux4~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|Mux4~6_combout\,
	datac => \gerador|Mux4~10_combout\,
	datad => \gerador|Mux4~9_combout\,
	combout => \gerador|Mux4~11_combout\);

-- Location: LCCOMB_X32_Y5_N12
\gerador|Mux6~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux6~27_combout\ = (\gerador|indice\(3) & \gerador|indice\(2))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101000000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux6~27_combout\);

-- Location: LCCOMB_X32_Y5_N18
\gerador|Mux4~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~3_combout\ = (\gerador|indice\(5) & (\gerador|indice\(2) & ((\gerador|indice\(1)) # (\gerador|indice\(0))))) # (!\gerador|indice\(5) & (((\gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101110000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux4~3_combout\);

-- Location: LCCOMB_X32_Y5_N0
\gerador|Mux4~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~4_combout\ = (\gerador|indice\(5) & (\gerador|indice\(3) $ (((\gerador|Mux4~3_combout\))))) # (!\gerador|indice\(5) & (((\gerador|Mux6~8_combout\ & \gerador|Mux4~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010010001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(5),
	datac => \gerador|Mux6~8_combout\,
	datad => \gerador|Mux4~3_combout\,
	combout => \gerador|Mux4~4_combout\);

-- Location: LCCOMB_X32_Y5_N22
\gerador|Mux4~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~5_combout\ = (\gerador|indice\(4) & (((\gerador|Mux4~4_combout\)))) # (!\gerador|indice\(4) & (!\gerador|Mux6~27_combout\ & (\gerador|indice\(5))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux6~27_combout\,
	datab => \gerador|indice\(5),
	datac => \gerador|indice\(4),
	datad => \gerador|Mux4~4_combout\,
	combout => \gerador|Mux4~5_combout\);

-- Location: LCCOMB_X27_Y5_N16
\gerador|Mux4~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~12_combout\ = (\gerador|indice\(7) & ((\gerador|indice\(6)) # ((\gerador|Mux4~5_combout\)))) # (!\gerador|indice\(7) & (!\gerador|indice\(6) & (\gerador|Mux4~11_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011101010011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(7),
	datab => \gerador|indice\(6),
	datac => \gerador|Mux4~11_combout\,
	datad => \gerador|Mux4~5_combout\,
	combout => \gerador|Mux4~12_combout\);

-- Location: LCCOMB_X27_Y5_N0
\gerador|Mux4~19\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux4~19_combout\ = (\gerador|indice\(6) & ((\gerador|Mux4~12_combout\ & (\gerador|Mux4~18_combout\)) # (!\gerador|Mux4~12_combout\ & ((\gerador|Mux4~2_combout\))))) # (!\gerador|indice\(6) & (((\gerador|Mux4~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101110110100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(6),
	datab => \gerador|Mux4~18_combout\,
	datac => \gerador|Mux4~2_combout\,
	datad => \gerador|Mux4~12_combout\,
	combout => \gerador|Mux4~19_combout\);

-- Location: FF_X27_Y5_N1
\gerador|dac_out[3]~9\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|Mux4~19_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[3]~9_q\);

-- Location: LCCOMB_X30_Y4_N22
\gerador|dac_out~24\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~24_combout\ = (\gerador|dac_out[0]~2_q\ & (\gerador|dac_out[0]~1_q\)) # (!\gerador|dac_out[0]~2_q\ & ((\gerador|dac_out[3]~9_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gerador|dac_out[0]~1_q\,
	datac => \gerador|dac_out[0]~2_q\,
	datad => \gerador|dac_out[3]~9_q\,
	combout => \gerador|dac_out~24_combout\);

-- Location: LCCOMB_X32_Y5_N8
\gerador|Mux3~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~0_combout\ = (\gerador|indice\(3) & (\gerador|indice\(2) & ((\gerador|indice\(1)) # (\gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux3~0_combout\);

-- Location: LCCOMB_X36_Y5_N10
\gerador|Mux3~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~1_combout\ = (\gerador|indice\(5) & ((\gerador|indice\(4) & ((!\gerador|Mux3~0_combout\))) # (!\gerador|indice\(4) & (\gerador|Mux6~27_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100000011100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|Mux6~27_combout\,
	datac => \gerador|indice\(5),
	datad => \gerador|Mux3~0_combout\,
	combout => \gerador|Mux3~1_combout\);

-- Location: LCCOMB_X36_Y5_N24
\gerador|Mux3~10\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~10_combout\ = (\gerador|indice\(2) & (((!\gerador|indice\(1))) # (!\gerador|indice\(5)))) # (!\gerador|indice\(2) & ((\gerador|indice\(1)) # ((\gerador|indice\(5) & \gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111111001111100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(2),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux3~10_combout\);

-- Location: LCCOMB_X36_Y5_N26
\gerador|Mux3~13\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~13_combout\ = (\gerador|indice\(5) & ((\gerador|indice\(1) & ((\gerador|indice\(2)) # (!\gerador|indice\(0)))) # (!\gerador|indice\(1) & ((\gerador|indice\(0)))))) # (!\gerador|indice\(5) & (\gerador|indice\(2)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111011100100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(2),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux3~13_combout\);

-- Location: LCCOMB_X36_Y5_N30
\gerador|Mux3~11\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~11_combout\ = (\gerador|indice\(5) & (((!\gerador|indice\(0) & !\gerador|indice\(2))) # (!\gerador|indice\(1))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0011000001110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(0),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(5),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux3~11_combout\);

-- Location: LCCOMB_X36_Y5_N28
\gerador|Mux3~12\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~12_combout\ = (\gerador|indice\(4) & ((\gerador|indice\(3)) # (\gerador|indice\(2) $ (!\gerador|Mux3~11_combout\)))) # (!\gerador|indice\(4) & (!\gerador|indice\(2) & (\gerador|Mux3~11_combout\ & !\gerador|indice\(3))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010101010010010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(2),
	datac => \gerador|Mux3~11_combout\,
	datad => \gerador|indice\(3),
	combout => \gerador|Mux3~12_combout\);

-- Location: LCCOMB_X36_Y5_N8
\gerador|Mux3~14\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~14_combout\ = (\gerador|indice\(3) & ((\gerador|Mux3~12_combout\ & ((\gerador|Mux3~13_combout\))) # (!\gerador|Mux3~12_combout\ & (\gerador|Mux3~10_combout\)))) # (!\gerador|indice\(3) & (((\gerador|Mux3~12_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111010110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|Mux3~10_combout\,
	datac => \gerador|Mux3~13_combout\,
	datad => \gerador|Mux3~12_combout\,
	combout => \gerador|Mux3~14_combout\);

-- Location: LCCOMB_X36_Y5_N4
\gerador|Mux3~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~2_combout\ = (\gerador|indice\(3)) # ((\gerador|indice\(2)) # ((\gerador|indice\(1) & \gerador|indice\(0))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111011101110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(2),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(0),
	combout => \gerador|Mux3~2_combout\);

-- Location: LCCOMB_X36_Y5_N14
\gerador|Mux3~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~3_combout\ = (!\gerador|indice\(5) & ((\gerador|indice\(4) & ((\gerador|Mux6~26_combout\))) # (!\gerador|indice\(4) & (\gerador|Mux3~2_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101010000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|Mux3~2_combout\,
	datac => \gerador|indice\(4),
	datad => \gerador|Mux6~26_combout\,
	combout => \gerador|Mux3~3_combout\);

-- Location: LCCOMB_X36_Y5_N0
\gerador|Mux3~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~6_combout\ = (\gerador|indice\(4) & (!\gerador|indice\(5) & ((\gerador|indice\(2))))) # (!\gerador|indice\(4) & (\gerador|indice\(1) & (\gerador|indice\(5) $ (!\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101100000000100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux3~6_combout\);

-- Location: LCCOMB_X36_Y5_N12
\gerador|Mux3~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~4_combout\ = (\gerador|indice\(5) & (!\gerador|indice\(2))) # (!\gerador|indice\(5) & ((\gerador|indice\(0) & ((!\gerador|indice\(1)))) # (!\gerador|indice\(0) & ((\gerador|indice\(1)) # (!\gerador|indice\(2))))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0010011101110011",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(2),
	datac => \gerador|indice\(0),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux3~4_combout\);

-- Location: LCCOMB_X36_Y5_N22
\gerador|Mux3~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~5_combout\ = (\gerador|indice\(4) & ((\gerador|indice\(1) & ((\gerador|Mux3~4_combout\) # (!\gerador|indice\(2)))) # (!\gerador|indice\(1) & (\gerador|indice\(2))))) # (!\gerador|indice\(4) & (((\gerador|Mux3~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111101100000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|indice\(2),
	datac => \gerador|indice\(4),
	datad => \gerador|Mux3~4_combout\,
	combout => \gerador|Mux3~5_combout\);

-- Location: LCCOMB_X36_Y5_N18
\gerador|Mux3~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~7_combout\ = (\gerador|indice\(3) & (!\gerador|indice\(1) & ((!\gerador|Mux3~4_combout\)))) # (!\gerador|indice\(3) & (((\gerador|indice\(5) & \gerador|Mux3~4_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101000000100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(1),
	datac => \gerador|indice\(5),
	datad => \gerador|Mux3~4_combout\,
	combout => \gerador|Mux3~7_combout\);

-- Location: LCCOMB_X36_Y5_N16
\gerador|Mux3~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~8_combout\ = (\gerador|indice\(3) & ((\gerador|Mux3~7_combout\ & ((!\gerador|Mux3~5_combout\))) # (!\gerador|Mux3~7_combout\ & (\gerador|Mux3~6_combout\)))) # (!\gerador|indice\(3) & (((\gerador|Mux3~5_combout\) # 
-- (\gerador|Mux3~7_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0101111111011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|Mux3~6_combout\,
	datac => \gerador|Mux3~5_combout\,
	datad => \gerador|Mux3~7_combout\,
	combout => \gerador|Mux3~8_combout\);

-- Location: LCCOMB_X36_Y5_N2
\gerador|Mux3~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~9_combout\ = (\gerador|indice\(6) & ((\gerador|indice\(7)) # ((\gerador|Mux3~3_combout\)))) # (!\gerador|indice\(6) & (!\gerador|indice\(7) & ((\gerador|Mux3~8_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1011100110101000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(6),
	datab => \gerador|indice\(7),
	datac => \gerador|Mux3~3_combout\,
	datad => \gerador|Mux3~8_combout\,
	combout => \gerador|Mux3~9_combout\);

-- Location: LCCOMB_X36_Y5_N20
\gerador|Mux3~15\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux3~15_combout\ = (\gerador|indice\(7) & ((\gerador|Mux3~9_combout\ & ((\gerador|Mux3~14_combout\))) # (!\gerador|Mux3~9_combout\ & (\gerador|Mux3~1_combout\)))) # (!\gerador|indice\(7) & (((\gerador|Mux3~9_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001110001000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|Mux3~1_combout\,
	datab => \gerador|indice\(7),
	datac => \gerador|Mux3~14_combout\,
	datad => \gerador|Mux3~9_combout\,
	combout => \gerador|Mux3~15_combout\);

-- Location: FF_X36_Y5_N21
\gerador|dac_out[4]~12\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|Mux3~15_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[4]~12_q\);

-- Location: LCCOMB_X30_Y4_N16
\gerador|dac_out~25\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~25_combout\ = (\gerador|dac_out[0]~2_q\ & (\gerador|dac_out[0]~1_q\)) # (!\gerador|dac_out[0]~2_q\ & ((\gerador|dac_out[4]~12_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gerador|dac_out[0]~1_q\,
	datac => \gerador|dac_out[0]~2_q\,
	datad => \gerador|dac_out[4]~12_q\,
	combout => \gerador|dac_out~25_combout\);

-- Location: LCCOMB_X31_Y5_N30
\gerador|Mux2~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~1_combout\ = (\gerador|indice\(3) & (((!\gerador|indice\(1) & !\gerador|indice\(0))) # (!\gerador|indice\(2)))) # (!\gerador|indice\(3) & ((\gerador|indice\(1)) # ((\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111111111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux2~1_combout\);

-- Location: LCCOMB_X31_Y5_N28
\gerador|Mux2~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~0_combout\ = (\gerador|indice\(1) & (((\gerador|indice\(2))))) # (!\gerador|indice\(1) & ((\gerador|indice\(0)) # ((\gerador|indice\(3) & !\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110111001010100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(1),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(3),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux2~0_combout\);

-- Location: LCCOMB_X31_Y5_N24
\gerador|Mux2~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~2_combout\ = (\gerador|indice\(5) & (\gerador|indice\(4))) # (!\gerador|indice\(5) & (\gerador|Mux2~1_combout\ $ (((\gerador|indice\(4)) # (\gerador|Mux2~0_combout\)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110110011100",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(4),
	datac => \gerador|Mux2~1_combout\,
	datad => \gerador|Mux2~0_combout\,
	combout => \gerador|Mux2~2_combout\);

-- Location: LCCOMB_X31_Y5_N6
\gerador|Mux2~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~3_combout\ = (\gerador|Mux2~2_combout\ & (\gerador|indice\(5) $ ((!\gerador|indice\(7))))) # (!\gerador|Mux2~2_combout\ & (\gerador|indice\(5) & (!\gerador|indice\(7) & !\gerador|Mux6~27_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100100000010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|indice\(7),
	datac => \gerador|Mux6~27_combout\,
	datad => \gerador|Mux2~2_combout\,
	combout => \gerador|Mux2~3_combout\);

-- Location: LCCOMB_X31_Y5_N0
\gerador|Mux2~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~4_combout\ = (\gerador|indice\(7) & ((\gerador|indice\(6)) # ((\gerador|Mux3~0_combout\ & \gerador|Mux2~3_combout\)))) # (!\gerador|indice\(7) & (!\gerador|indice\(6) & ((!\gerador|Mux2~3_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010100010011001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(7),
	datab => \gerador|indice\(6),
	datac => \gerador|Mux3~0_combout\,
	datad => \gerador|Mux2~3_combout\,
	combout => \gerador|Mux2~4_combout\);

-- Location: LCCOMB_X32_Y5_N30
\gerador|Mux2~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~5_combout\ = (\gerador|indice\(1) & (\gerador|indice\(0) & ((\gerador|indice\(3)) # (!\gerador|indice\(2))))) # (!\gerador|indice\(1) & (((\gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000110011110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(2),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux2~5_combout\);

-- Location: LCCOMB_X32_Y5_N28
\gerador|Mux2~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~6_combout\ = (\gerador|indice\(3) & (\gerador|indice\(2) $ (((!\gerador|indice\(1)) # (!\gerador|indice\(0)))))) # (!\gerador|indice\(3) & (((\gerador|indice\(1) & \gerador|indice\(2)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101000000101010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(1),
	datad => \gerador|indice\(2),
	combout => \gerador|Mux2~6_combout\);

-- Location: LCCOMB_X32_Y5_N14
\gerador|Mux2~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~7_combout\ = (\gerador|indice\(5) & (\gerador|Mux2~6_combout\ $ (((!\gerador|indice\(4) & \gerador|Mux2~5_combout\))))) # (!\gerador|indice\(5) & (\gerador|indice\(4)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1010111001100010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(5),
	datac => \gerador|Mux2~5_combout\,
	datad => \gerador|Mux2~6_combout\,
	combout => \gerador|Mux2~7_combout\);

-- Location: LCCOMB_X31_Y5_N26
\gerador|Mux2~8\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~8_combout\ = (\gerador|Mux2~7_combout\ & (((!\gerador|indice\(5) & !\gerador|Mux6~26_combout\)) # (!\gerador|Mux2~4_combout\))) # (!\gerador|Mux2~7_combout\ & (\gerador|indice\(5)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101011111010",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(5),
	datab => \gerador|Mux6~26_combout\,
	datac => \gerador|Mux2~7_combout\,
	datad => \gerador|Mux2~4_combout\,
	combout => \gerador|Mux2~8_combout\);

-- Location: LCCOMB_X31_Y5_N4
\gerador|Mux2~9\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux2~9_combout\ = (\gerador|indice\(6) & (!\gerador|Mux2~8_combout\ & ((\gerador|Mux2~4_combout\) # (!\gerador|Mux3~2_combout\)))) # (!\gerador|indice\(6) & (\gerador|Mux2~4_combout\))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0100010011001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(6),
	datab => \gerador|Mux2~4_combout\,
	datac => \gerador|Mux3~2_combout\,
	datad => \gerador|Mux2~8_combout\,
	combout => \gerador|Mux2~9_combout\);

-- Location: FF_X31_Y5_N5
\gerador|dac_out[5]~15\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|Mux2~9_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[5]~15_q\);

-- Location: LCCOMB_X30_Y4_N10
\gerador|dac_out~26\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~26_combout\ = (\gerador|dac_out[0]~2_q\ & (\gerador|dac_out[0]~1_q\)) # (!\gerador|dac_out[0]~2_q\ & ((\gerador|dac_out[5]~15_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1101100011011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|dac_out[0]~2_q\,
	datab => \gerador|dac_out[0]~1_q\,
	datac => \gerador|dac_out[5]~15_q\,
	combout => \gerador|dac_out~26_combout\);

-- Location: LCCOMB_X35_Y5_N6
\gerador|Mux1~0\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~0_combout\ = (\gerador|indice\(2) & (((!\gerador|indice\(4) & \gerador|indice\(1))))) # (!\gerador|indice\(2) & (\gerador|indice\(4) & ((!\gerador|indice\(1)) # (!\gerador|indice\(0)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001101001010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux1~0_combout\);

-- Location: LCCOMB_X35_Y5_N30
\gerador|Mux1~2\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~2_combout\ = (\gerador|indice\(4) & (\gerador|indice\(7) & (\gerador|indice\(3) & !\gerador|Mux1~0_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000000010000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(7),
	datac => \gerador|indice\(3),
	datad => \gerador|Mux1~0_combout\,
	combout => \gerador|Mux1~2_combout\);

-- Location: LCCOMB_X35_Y5_N22
\gerador|Mux1~4\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~4_combout\ = (\gerador|indice\(2) & (!\gerador|indice\(4) & ((\gerador|indice\(0)) # (\gerador|indice\(1))))) # (!\gerador|indice\(2) & (((\gerador|indice\(4) & !\gerador|indice\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0000101001011000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(0),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(1),
	combout => \gerador|Mux1~4_combout\);

-- Location: LCCOMB_X35_Y5_N16
\gerador|Mux1~3\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~3_combout\ = (\gerador|indice\(4) & ((\gerador|indice\(3)) # ((\gerador|indice\(2) & \gerador|indice\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1110000011000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(3),
	datac => \gerador|indice\(4),
	datad => \gerador|indice\(7),
	combout => \gerador|Mux1~3_combout\);

-- Location: LCCOMB_X35_Y5_N8
\gerador|Mux1~5\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~5_combout\ = (\gerador|Mux1~3_combout\) # ((!\gerador|indice\(3) & (!\gerador|indice\(7) & !\gerador|Mux1~4_combout\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111111100000001",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(3),
	datab => \gerador|indice\(7),
	datac => \gerador|Mux1~4_combout\,
	datad => \gerador|Mux1~3_combout\,
	combout => \gerador|Mux1~5_combout\);

-- Location: LCCOMB_X35_Y5_N0
\gerador|Mux1~1\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~1_combout\ = ((\gerador|indice\(7) & ((!\gerador|Mux1~0_combout\))) # (!\gerador|indice\(7) & (!\gerador|indice\(2)))) # (!\gerador|indice\(3))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0001111111011111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(7),
	datac => \gerador|indice\(3),
	datad => \gerador|Mux1~0_combout\,
	combout => \gerador|Mux1~1_combout\);

-- Location: LCCOMB_X35_Y5_N18
\gerador|Mux1~6\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~6_combout\ = (\gerador|indice\(5) & (!\gerador|indice\(4) & ((\gerador|Mux1~1_combout\)))) # (!\gerador|indice\(5) & (((\gerador|Mux1~5_combout\))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "0111010000110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(5),
	datac => \gerador|Mux1~5_combout\,
	datad => \gerador|Mux1~1_combout\,
	combout => \gerador|Mux1~6_combout\);

-- Location: LCCOMB_X35_Y5_N28
\gerador|Mux1~7\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|Mux1~7_combout\ = (\gerador|Mux1~2_combout\ & (\gerador|indice\(6) $ ((!\gerador|indice\(7))))) # (!\gerador|Mux1~2_combout\ & (\gerador|Mux1~6_combout\ & (\gerador|indice\(6) $ (!\gerador|indice\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1001100110010000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(6),
	datab => \gerador|indice\(7),
	datac => \gerador|Mux1~2_combout\,
	datad => \gerador|Mux1~6_combout\,
	combout => \gerador|Mux1~7_combout\);

-- Location: FF_X35_Y5_N29
\gerador|dac_out[6]~18\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|Mux1~7_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out[6]~18_q\);

-- Location: LCCOMB_X30_Y4_N20
\gerador|dac_out~27\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~27_combout\ = (\gerador|dac_out[0]~2_q\ & (\gerador|dac_out[0]~1_q\)) # (!\gerador|dac_out[0]~2_q\ & ((\gerador|dac_out[6]~18_q\)))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1100111111000000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	datab => \gerador|dac_out[0]~1_q\,
	datac => \gerador|dac_out[0]~2_q\,
	datad => \gerador|dac_out[6]~18_q\,
	combout => \gerador|dac_out~27_combout\);

-- Location: LCCOMB_X35_Y5_N2
\gerador|dac_out~28\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~28_combout\ = (\gerador|indice\(2) & (((\gerador|indice\(3) & \gerador|indice\(1))) # (!\gerador|indice\(6)))) # (!\gerador|indice\(2) & (!\gerador|indice\(6) & ((\gerador|indice\(3)) # (\gerador|indice\(1)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000111100001110",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(2),
	datab => \gerador|indice\(3),
	datac => \gerador|indice\(6),
	datad => \gerador|indice\(1),
	combout => \gerador|dac_out~28_combout\);

-- Location: LCCOMB_X35_Y5_N20
\gerador|dac_out~29\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~29_combout\ = (\gerador|indice\(4) & ((\gerador|indice\(6)) # ((!\gerador|indice\(7) & \gerador|dac_out~28_combout\)))) # (!\gerador|indice\(4) & (\gerador|indice\(6) & ((\gerador|dac_out~28_combout\) # (!\gerador|indice\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1111001010110000",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \gerador|indice\(4),
	datab => \gerador|indice\(7),
	datac => \gerador|indice\(6),
	datad => \gerador|dac_out~28_combout\,
	combout => \gerador|dac_out~29_combout\);

-- Location: LCCOMB_X34_Y5_N20
\gerador|dac_out~30\ : fiftyfivenm_lcell_comb
-- Equation(s):
-- \gerador|dac_out~30_combout\ = (\SW[9]~input_o\ & ((\gerador|indice\(5) & (\gerador|dac_out~29_combout\ & \gerador|indice\(7))) # (!\gerador|indice\(5) & (!\gerador|dac_out~29_combout\ & !\gerador|indice\(7))))) # (!\SW[9]~input_o\ & 
-- (((!\gerador|indice\(7)))))

-- pragma translate_off
GENERIC MAP (
	lut_mask => "1000000001010111",
	sum_lutc_input => "datac")
-- pragma translate_on
PORT MAP (
	dataa => \SW[9]~input_o\,
	datab => \gerador|indice\(5),
	datac => \gerador|dac_out~29_combout\,
	datad => \gerador|indice\(7),
	combout => \gerador|dac_out~30_combout\);

-- Location: FF_X34_Y5_N21
\gerador|dac_out[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \gerador|clk_ativo~clkctrl_outclk\,
	d => \gerador|dac_out~30_combout\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \gerador|dac_out\(7));

-- Location: IOIBUF_X18_Y0_N1
\SW[1]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(1),
	o => \SW[1]~input_o\);

-- Location: IOIBUF_X69_Y0_N22
\SW[2]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(2),
	o => \SW[2]~input_o\);

-- Location: IOIBUF_X0_Y9_N8
\SW[3]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(3),
	o => \SW[3]~input_o\);

-- Location: IOIBUF_X54_Y0_N22
\SW[4]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(4),
	o => \SW[4]~input_o\);

-- Location: IOIBUF_X46_Y54_N1
\SW[5]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(5),
	o => \SW[5]~input_o\);

-- Location: IOIBUF_X60_Y54_N22
\SW[6]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(6),
	o => \SW[6]~input_o\);

-- Location: IOIBUF_X0_Y36_N1
\SW[7]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(7),
	o => \SW[7]~input_o\);

-- Location: IOIBUF_X49_Y0_N22
\SW[8]~input\ : fiftyfivenm_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	listen_to_nsleep_signal => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_SW(8),
	o => \SW[8]~input_o\);

-- Location: UNVM_X0_Y40_N40
\~QUARTUS_CREATED_UNVM~\ : fiftyfivenm_unvm
-- pragma translate_off
GENERIC MAP (
	addr_range1_end_addr => -1,
	addr_range1_offset => -1,
	addr_range2_end_addr => -1,
	addr_range2_offset => -1,
	addr_range3_offset => -1,
	is_compressed_image => "false",
	is_dual_boot => "false",
	is_eram_skip => "false",
	max_ufm_valid_addr => -1,
	max_valid_addr => -1,
	min_ufm_valid_addr => -1,
	min_valid_addr => -1,
	part_name => "quartus_created_unvm",
	reserve_block => "true")
-- pragma translate_on
PORT MAP (
	nosc_ena => \~QUARTUS_CREATED_GND~I_combout\,
	xe_ye => \~QUARTUS_CREATED_GND~I_combout\,
	se => \~QUARTUS_CREATED_GND~I_combout\,
	busy => \~QUARTUS_CREATED_UNVM~~busy\);

-- Location: ADCBLOCK_X43_Y52_N0
\~QUARTUS_CREATED_ADC1~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 1,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC1~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC1~~eoc\);

-- Location: ADCBLOCK_X43_Y51_N0
\~QUARTUS_CREATED_ADC2~\ : fiftyfivenm_adcblock
-- pragma translate_off
GENERIC MAP (
	analog_input_pin_mask => 0,
	clkdiv => 1,
	device_partname_fivechar_prefix => "none",
	is_this_first_or_second_adc => 2,
	prescalar => 0,
	pwd => 1,
	refsel => 0,
	reserve_block => "true",
	testbits => 66,
	tsclkdiv => 1,
	tsclksel => 0)
-- pragma translate_on
PORT MAP (
	soc => \~QUARTUS_CREATED_GND~I_combout\,
	usr_pwd => VCC,
	tsen => \~QUARTUS_CREATED_GND~I_combout\,
	chsel => \~QUARTUS_CREATED_ADC2~_CHSEL_bus\,
	eoc => \~QUARTUS_CREATED_ADC2~~eoc\);

ww_HEX5(0) <= \HEX5[0]~output_o\;

ww_HEX5(1) <= \HEX5[1]~output_o\;

ww_HEX5(2) <= \HEX5[2]~output_o\;

ww_HEX5(3) <= \HEX5[3]~output_o\;

ww_HEX5(4) <= \HEX5[4]~output_o\;

ww_HEX5(5) <= \HEX5[5]~output_o\;

ww_HEX5(6) <= \HEX5[6]~output_o\;

ww_HEX4(0) <= \HEX4[0]~output_o\;

ww_HEX4(1) <= \HEX4[1]~output_o\;

ww_HEX4(2) <= \HEX4[2]~output_o\;

ww_HEX4(3) <= \HEX4[3]~output_o\;

ww_HEX4(4) <= \HEX4[4]~output_o\;

ww_HEX4(5) <= \HEX4[5]~output_o\;

ww_HEX4(6) <= \HEX4[6]~output_o\;

ww_HEX3(0) <= \HEX3[0]~output_o\;

ww_HEX3(1) <= \HEX3[1]~output_o\;

ww_HEX3(2) <= \HEX3[2]~output_o\;

ww_HEX3(3) <= \HEX3[3]~output_o\;

ww_HEX3(4) <= \HEX3[4]~output_o\;

ww_HEX3(5) <= \HEX3[5]~output_o\;

ww_HEX3(6) <= \HEX3[6]~output_o\;

ww_HEX2(0) <= \HEX2[0]~output_o\;

ww_HEX2(1) <= \HEX2[1]~output_o\;

ww_HEX2(2) <= \HEX2[2]~output_o\;

ww_HEX2(3) <= \HEX2[3]~output_o\;

ww_HEX2(4) <= \HEX2[4]~output_o\;

ww_HEX2(5) <= \HEX2[5]~output_o\;

ww_HEX2(6) <= \HEX2[6]~output_o\;

ww_GPIO(0) <= \GPIO[0]~output_o\;

ww_GPIO(1) <= \GPIO[1]~output_o\;

ww_GPIO(2) <= \GPIO[2]~output_o\;

ww_GPIO(3) <= \GPIO[3]~output_o\;

ww_GPIO(4) <= \GPIO[4]~output_o\;

ww_GPIO(5) <= \GPIO[5]~output_o\;

ww_GPIO(6) <= \GPIO[6]~output_o\;

ww_GPIO(7) <= \GPIO[7]~output_o\;
END structure;


