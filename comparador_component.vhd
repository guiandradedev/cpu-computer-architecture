LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY comparador_component IS
PORT(
		x,y  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		lst, grt, equ : OUT STD_LOGIC
);
END comparador_component;

ARCHITECTURE logica OF comparador_component IS
SIGNAL cout : STD_LOGIC;
SIGNAL aux1, aux2 : STD_LOGIC_VECTOR(3 DOWNTO 0);
BEGIN
	-- Compara bit a bit para ver se são iguais
  aux1(0) <= x(0) xnor y(0);
  aux1(1) <= x(1) xnor y(1);
  aux1(2) <= x(2) xnor y(2);
  aux1(3) <= x(3) xnor y(3);
  
  -- Determina se x > y
  aux2(0) <= x(3) and not y(3);
  aux2(1) <= aux1(3) and x(2) and not y(2);
  aux2(2) <= aux1(3) and aux1(2) and x(1) and not y(1);
  aux2(3) <= aux1(3) and aux1(2) and aux1(1) and x(0) and not y(0);
  
  -- Se qualquer uma das condições acima for verdade, é maior
  grt <= aux2(0) or aux2(1) or aux2(2) or aux2(3);
  
  -- Se todas as condições acima forem verdade, é igual
  equ <= aux1(0) and aux1(1) and aux1(2) and aux1(3);
  
  -- Se nenhuma das condições acima for verdade, é menor
  lst <= grt nor equ;
END logica;