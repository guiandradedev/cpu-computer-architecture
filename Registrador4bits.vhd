LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY Registrador4bits IS
	PORT(
		D				 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		CLOCK_50     : IN STD_LOGIC;
		reset, en    : IN STD_LOGIC;
		Q            : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END Registrador4bits;

ARCHITECTURE logica OF Registrador4bits IS
BEGIN
	PROCESS(CLOCK_50, reset)
	BEGIN
		-- Se o reset tiver ativo, zera o registrador
		IF reset = '1' THEN
			Q <= (OTHERS => '0');
		ELSIF rising_edge(CLOCK_50) AND en = '1' THEN
--				ELSIF (CLOCK_50'EVENT AND CLOCK_50 = '1') THEN
		-- Se o reset não tiver ativo e tiver subida do clock, o registrador recebe os valores do data, no caso do componente, D
			Q <= D;
		END IF;
	END PROCESS;
END logica;