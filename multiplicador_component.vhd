LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY multiplicador_component IS
PORT(
		x,y  : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
);
END multiplicador_component;

ARCHITECTURE logica OF multiplicador_component IS
SIGNAL aux : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL cout : STD_LOGIC;
BEGIN
	
	 -- Calcula os produtos parciais (AND bit a bit entre x e y)
	aux(0) <= x(0) and y(0); -- LSB
	aux(1) <= x(0) and y(1);
	aux(2) <= x(1) and y(0);
	aux(3) <= x(1) and y(1); -- MSB (sem as somas)
	
	-- Soma de bits para a multiplicação
	s(0) <= aux(0);
	stage0: full_adder PORT MAP (aux(1), aux(2), '0', s(1), cout);
	stage1: full_adder PORT MAP (aux(3), cout,'0',s(2),s(3));
	
	
END logica;