LIBRARY ieee;
USE ieee.std_logic_1164.all;

ENTITY half_adder IS
PORT(
	x, y : IN STD_LOGIC;
	sum, carry : OUT STD_LOGIC
);
END half_adder;

ARCHITECTURE sum OF half_adder IS
BEGIN
	sum <= (NOT x AND y) OR (NOT y AND x);
	carry <= x AND y;
END sum;