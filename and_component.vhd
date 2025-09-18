LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY and_component IS
PORT(
		x, y : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
);
END and_component;

ARCHITECTURE logica OF and_component IS

BEGIN
	-- S representa o sinal de resultado da operação AND entre os sinais X e Y
	s <= x and y;
	
END logica;