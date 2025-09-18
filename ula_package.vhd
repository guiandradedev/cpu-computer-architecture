LIBRARY ieee ;
USE ieee.std_logic_1164.all;
USE ieee.std_logic_signed.all;

PACKAGE ula_package IS

	COMPONENT full_adder
	PORT (
		a, b, cin : IN STD_LOGIC;
		soma, cout: OUT STD_LOGIC
	);
	END COMPONENT;

	COMPONENT and_component
	PORT (
		x, y : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT or_component
	PORT (
		x, y : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT not_component
	PORT (
		x    : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
	END COMPONENT;
	
	COMPONENT somador_component
	PORT (
		cin  : IN STD_LOGIC;
		x,y  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
		cout, overflow : OUT STD_LOGIC
	);
	END COMPONENT;
	
	COMPONENT comparador_component
	PORT (
		x,y  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		lst, grt, equ : OUT STD_LOGIC
	);
	END COMPONENT;
	
	COMPONENT Display
		PORT(
			DData   : in  std_logic_vector(3 downto 0);
			DHEX : out std_logic_vector(6 downto 0)
		);
   END COMPONENT;
	
	COMPONENT ULA
		PORT(
			A, B, opcode         : in STD_LOGIC_VECTOR(3 downto 0);
			Result               : out STD_LOGIC_VECTOR(3 downto 0);
			Cout, Zero, Overflow : out STD_LOGIC;
			Equ, Lst, Grt        : out STD_LOGIC
		);
   END COMPONENT;
	
	COMPONENT multiplicador_component
		PORT(
			x,y  : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			s    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
		);
   END COMPONENT;	
	
	COMPONENT buffer_tri
		PORT(
			entrada  : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
			saida    : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
			gate     : IN STD_LOGIC
		);
   END COMPONENT;	
	
		
	COMPONENT buffer_tri_1_bit
		PORT(
			entrada  : IN STD_LOGIC;
			saida    : OUT STD_LOGIC;
			gate     : IN STD_LOGIC
		);
   END COMPONENT;	
	
	COMPONENT Registrador4bits
		PORT(
			D				 : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
			CLOCK_50     : IN STD_LOGIC;
			reset, en    : IN STD_LOGIC;
			Q            : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
		);
	END COMPONENT;		
	
	COMPONENT ControlUnit
		PORT(
			instruction : IN STD_LOGIC_VECTOR(7 DOWNTO 0); -- Instrução + R1 + R2
			data : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
			reset : IN STD_LOGIC; -- Reset dos dados
			En    : IN STD_LOGIC; -- Confirmar operação
			R1_in, R1_out, R2_in, R2_out, R3_in, R3_out : OUT std_logic; -- Gate dos registradores de proposito geral
			A_in, A_out, G_in, G_out, Extern : OUT std_logic; -- Gate dos registradores de propósito específico + Data
			Done : OUT STD_LOGIC; -- Sinal de conclusão
			opcode : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
			CLOCK_50 : IN std_logic;
			in_execution : OUT STD_LOGIC;
			Reg_ula_in : OUT std_logic
		);
	END COMPONENT;
	
END ula_package;
