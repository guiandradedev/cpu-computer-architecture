LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY buffer_tri IS
	PORT(
		entrada  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		saida    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
		gate     : IN STD_LOGIC
	);
END buffer_tri;

ARCHITECTURE logica OF buffer_tri IS
BEGIN
	-- Se o gate do buffer (sinal de autorização) for 1, a saída é a própria entrada, caso contrario é alta impedância, 0.
	saida <= entrada when gate = '1' else (others => 'Z');
END logica;