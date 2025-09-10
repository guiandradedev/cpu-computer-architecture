LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY main IS
PORT(
    KEY      : in std_logic_vector(3 downto 0) := (others => '0');
    SW       : in std_logic_vector(17 downto 0) := (others => '0');
    LEDR     : out std_logic_vector(17 downto 0);
    HEX0     : out std_logic_vector(6 downto 0);
    HEX2     : out std_logic_vector(6 downto 0);
    HEX4     : out std_logic_vector(6 downto 0);
	HEX6     : out std_logic_vector(6 downto 0);
	CLOCK_50 : instd_logic
);
END main;

ARCHITECTURE logica OF main IS
 signal R1_in, R1_out, R2_in, R2_out, R3_in, R3_out : std_logic;
 signal R1, R2, R3 : std_logic_vector(3 downto 0);
 signal buss : std_logic_vector(3 downto 0);
 signal opcode : std_logic_vector(3 downto 0);
 signal reset : std_logic;
BEGIN

	out1: buffer_tri PORT MAP (R1, BUSS, R1_out);
	out2: buffer_tri PORT MAP (R2, BUSS, R2_out);
	out3: buffer_tri PORT MAP (R3, BUSS, R3_out);
		
	reg1: Registrador4bits PORT MAP(BUSS, CLOCK_50, reset, R1_in, R1);
	reg2: Registrador4bits PORT MAP(BUSS, CLOCK_50, reset, R2_in, R2);
	reg3: Registrador4bits PORT MAP(BUSS, CLOCK_50, reset, R3_in, R3);
	

	
END logica;