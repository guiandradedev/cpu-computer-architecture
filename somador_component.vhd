LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY somador_component IS
PORT(
		cin  : IN STD_LOGIC;
		x,y  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
		cout, overflow : OUT STD_LOGIC
);
END somador_component;

ARCHITECTURE logica OF somador_component IS
SIGNAL n : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL c : STD_LOGIC_VECTOR(1 TO 3);
BEGIN
	
	-- Caso cin seja 1, diz ao somador que se trata de um subtrator
	n(3) <= cin xor y(3);
	n(2) <= cin xor y(2);
	n(1) <= cin xor y(1);
	n(0) <= cin xor y(0);
	
	-- Realiza a soma bit a bit com os full_adders
	stage0: full_adder PORT MAP ( Cin, x(0), n(0), s(0), c(1) );
	stage1: full_adder PORT MAP ( c(1), x(1), n(1), s(1), c(2) );
	stage2: full_adder PORT MAP ( c(2), x(2), n(2), s(2), c(3) );
	stage3: full_adder PORT MAP ( c(3), x(3), n(3), s(3), cout );
	
	-- Calculo do overflow pega o cout gerado com o penúltimo carry
	overflow <= cout XOR c(3);
	
	
END logica;