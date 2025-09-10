LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY RegDecoder IS
	PORT(
		RegWord   : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		RegSelect : OUT STD_LOGIC_VECTOR(1 TO 3)
	);
END RegDecoder;

ARCHITECTURE logica OF RegDecoder IS
BEGIN
	WITH RegWord SELECT
		RegSelect <= "100" WHEN "00", -- Reg 1
	                "010" WHEN "01", -- Reg 2
						 "001" WHEN "10", -- Reg 3
						 "000" WHEN OTHERS; 

END logica;