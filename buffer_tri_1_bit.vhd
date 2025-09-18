LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY buffer_tri_1_bit IS
	PORT(
		entrada  : IN STD_LOGIC;
		saida    : OUT STD_LOGIC;
		gate     : IN STD_LOGIC
	);
END buffer_tri_1_bit;

ARCHITECTURE logica OF buffer_tri_1_bit IS
BEGIN
	-- Se o gate for 1, mostra o valor do sinal, caso seja 0 é alta impedância (sinal 0)
	saida <= entrada when gate = '1' else 'Z';
END logica;