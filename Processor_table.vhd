library ieee;
use ieee.std_logic_1164.all;
use ieee.std_logic_unsigned.all;

entity Processor_table is
end Processor_table;

architecture testbench of Processor_table is
	-- Define os sinais que serão enviados pro port map
    signal KEY   : std_logic_vector(3 downto 0) := (others => '0');
    signal SW    : std_logic_vector(17 downto 0) := (others => '0');
    signal LEDR  : std_logic_vector(17 downto 0);
	 signal LEDG  : std_logic_vector(7 downto 0);
    signal HEX0  : std_logic_vector(6 downto 0);
	 signal HEX1  : std_logic_vector(6 downto 0);
	 signal HEX2  : std_logic_vector(6 downto 0);
	 signal HEX3  : std_logic_vector(6 downto 0);
    signal HEX4  : std_logic_vector(6 downto 0);
    signal HEX5  : std_logic_vector(6 downto 0);
	 signal HEX6  : std_logic_vector(6 downto 0);
	 signal HEX7  : std_logic_vector(6 downto 0);
	 signal CLOCK_50: std_logic;
begin

	-- Inicializa o processador
    uut: entity work.main
        port map (
            KEY => KEY,
            SW => SW,
            LEDR => LEDR,
				LEDG => LEDG,
            HEX0 => HEX0,
				HEX1 => HEX1,
            HEX2 => HEX2,
				HEX3 => HEX3,
            HEX4 => HEX4,
				HEX5 => HEX5,
				HEX6 => HEX6,
				HEX7 => HEX7,
				CLOCK_50 => CLOCK_50
        );		  
end architecture testbench;
