LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY ULA IS
PORT(
	A, B, opcode         : in STD_LOGIC_VECTOR(3 downto 0);
	Result               : out STD_LOGIC_VECTOR(3 downto 0);
	Cout, Zero, Overflow : out STD_LOGIC;
	Equ, Lst, Grt        : out STD_LOGIC
);
END entity ULA;

ARCHITECTURE logic OF ULA IS
SIGNAL op_and, op_or, op_compare : STD_LOGIC_VECTOR(3 DOWNTO 0);    -- Resultados dos componentes da ULA
SIGNAL op_somador, op_not, op_mult : STD_LOGIC_VECTOR(3 DOWNTO 0);  -- Resultados dos componentes da ULA
SIGNAL second_operator : STD_LOGIC_VECTOR(3 DOWNTO 0);              -- Sinal auxiliar para SWAP
SIGNAL Equ_comp, Grt_comp, Lst_comp : STD_LOGIC;                    -- Retorno dos flags da ULA
SIGNAL Cout_ula, Overflow_ula, addSub : STD_LOGIC;                  -- Retorno dos flags da ULA
BEGIN
		
	-- Se for o SWAP, ja define o segundo valor como 0 para realizar a troca de registradores
	WITH opcode SELECT 
		second_operator <= "0000" WHEN "1001",
							B    WHEN OTHERS;
	
	-- Se for SUB, define o Carry In (addSub) para realizar subtração.
	WITH opcode SELECT 
		addSub <= '1' WHEN "0101",
				  '0' WHEN OTHERS;
					
	-- Executando as funções
	f1: and_component PORT MAP(A, B, op_and);
	f2: or_component PORT MAP(A, B, op_or);
	f3: not_component PORT MAP(A,op_not);
	f4: somador_component PORT MAP(addSub, A, second_operator, op_somador, Cout_ula, Overflow_ula);
	f5: comparador_component PORT MAP(A, B, Lst_comp, Grt_comp, Equ_comp);	
	f6: multiplicador_component PORT MAP(
		 x => A(1 downto 0),
		 y => B(1 downto 0),
		 s => op_mult
	); 		
	
	-- Multiplexadores
	WITH opcode SELECT 
		Result <= op_and    WHEN "0001",
				  op_or       WHEN "0010",
				  op_not      WHEN "0011",
				  op_somador  WHEN "0100",
				  op_somador  WHEN "0101",
				  op_somador  WHEN "1001",
				  op_mult     WHEN "0110",
				  "0000"      WHEN OTHERS;
					
	-- Define que o sinal do comparador só vai aparecer se op = '0111'
	WITH opcode SELECT
		Equ <= Equ_comp WHEN "0111",
				'0'     WHEN others;
	WITH opcode SELECT
		Grt <= Grt_comp WHEN "0111",
				'0'     WHEN others;
	WITH opcode SELECT
		Lst <= Lst_comp WHEN "0111",
				'0'     WHEN others;
				  
	-- Define que os sinais de Cout e Overflow só aparecem quando for add ou sub
	WITH opcode SELECT
		Cout <= Cout_ula WHEN "0100",
				Cout_ula WHEN "0101",
				'0'      WHEN others;
	WITH opcode SELECT
	Overflow <= Overflow_ula WHEN "0100",
				Overflow_ula WHEN "0101",
			  	'0'          WHEN others;
				  

	-- Se o resultado for 0, já define que o sinal de zero é ativo
	Zero <= '1' when Result = "0000" AND NOT opcode = "0000" else '0';
			  
END logic;