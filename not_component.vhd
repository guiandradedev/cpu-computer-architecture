LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY not_component IS
PORT(
		x    : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
);
END not_component;

ARCHITECTURE logica OF not_component IS

BEGIN
	-- S representa o sinal de resultado da operação NOT entre os sinais X e Y
	s <= not x;
	
END logica;