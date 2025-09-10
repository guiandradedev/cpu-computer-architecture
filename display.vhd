library ieee;
use ieee.std_logic_1164.all;

entity Display is
    port (
        DData  : in  std_logic_vector(3 downto 0);
        DHEX : out std_logic_vector(6 downto 0)
    );
end entity Display;

architecture logica of Display is
begin
-- Switch case que representa a saida no display de 7 segmentos a depender do valor de entrada em binário
-- O caracter 0 representa o nível lógico alto no display de 7 segmentos, então no caso do digito "0000" o unico segmento que não está ativo é o do meio para representar o 0
	with DData select
		DHEX <= 
				"0000001" when "0000", -- 0
				"1001111" when "0001", -- 1
            "0010010" when "0010", -- 2
            "0000110" when "0011", -- 3
            "1001100" when "0100", -- 4
            "0100100" when "0101", -- 5
            "0100000" when "0110", -- 6
            "0001111" when "0111", -- 7
            "0000000" when "1000", -- 8
            "0000100" when "1001", -- 9
            "0001000" when "1010", -- A
            "1100000" when "1011", -- B
            "0110001" when "1100", -- C
            "1000010" when "1101", -- D
            "0110000" when "1110", -- E
            "0111000" when "1111", -- F
            "1111111" when others; -- off
end architecture logica;
