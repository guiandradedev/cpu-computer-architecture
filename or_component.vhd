LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY or_component IS
PORT(
		x, y : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
);
END or_component;

ARCHITECTURE logica OF or_component IS

BEGIN
	-- S representa o sinal de resultado da operação OR entre os sinais X e Y
	s <= x or y;
	
END logica;