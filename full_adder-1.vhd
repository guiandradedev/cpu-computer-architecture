LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY full_adder IS
PORT(
	a, b, cin : IN STD_LOGIC;
	soma, cout: OUT STD_LOGIC
);
END full_adder;

ARCHITECTURE logica OF full_adder IS
	
COMPONENT half_adder IS
PORT(
	x, y : IN STD_LOGIC;
	sum, carry : OUT STD_LOGIC
);
END COMPONENT half_adder;

SIGNAL cout1, cout2, soma1 : STD_LOGIC;

BEGIN
	soma_1 : half_adder PORT MAP (a, b, soma1, cout1);
	soma2 : half_adder PORT MAP (soma1, cin, soma, cout2);
	cout <= cout1 or cout2;

END logica;