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
			A, B, opcode       : in std_logic_vector(3 downto 0);
			result             : out std_logic_vector(3 downto 0);
			cout, lst, zero    : out std_logic;
			equ, overflow, grt : out std_logic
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
			opcode : IN STD_LOGIC_VECTOR(3 DOWNTO 0);      -- Instrução (apenas os 4 bits de opcode, 7 downto 4)
			reset : IN STD_LOGIC;                          -- Reset dos dados
			En    : IN STD_LOGIC;                          -- Confirmar operação
			CLOCK_50 : IN std_logic;
			RegRead, RegWrite : OUT STD_LOGIC;              -- Sinais de controle do banco de registradores
			A_in, B_in, G_in, G_out, Extern : OUT std_logic; -- Gate dos registradores de propósito específico + Data
			Done, InExecution : OUT STD_LOGIC               -- Sinal de conclusão e execução
		);
	END COMPONENT;
	
	COMPONENT RegDecoder
		PORT(
			RegWord   : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			RegSelect : OUT STD_LOGIC_VECTOR(1 TO 3)
		);
	END COMPONENT;		
	
	COMPONENT RegisterBank
		PORT(
			Clock, Reset           : IN STD_LOGIC;
			RegSrc, RegDest   : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
			WriteData         : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
			RegWrite, RegRead : IN STD_LOGIC;
			RegData           : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
			DispR1, DispR2, DispR3 : OUT STD_LOGIC_VECTOR(0 TO 6)
		);
	END COMPONENT;		
	
END ula_package;
