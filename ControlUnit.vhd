LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY ControlUnit IS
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
END ControlUnit;

ARCHITECTURE logica OF ControlUnit IS
TYPE state_type IS (IDLE,LOAD,DECODE_OP1,DECODE_OP2,INSERT_B,CALC_ULA,SWAP2,SWAP3);
SIGNAL state : state_type := IDLE;
SIGNAL operator1, operator2 : STD_LOGIC_VECTOR(1 DOWNTO 0);
BEGIN
	
	-- Separa o opcode e os registradores da instrucao original
	opcode <= instruction(7 downto 4);
	operator1 <= instruction(3 downto 2);
	operator2 <= instruction(1 downto 0);
	
	PROCESS(CLOCK_50, reset)
	BEGIN
		 IF reset = '1' THEN
			  state <= IDLE;
			  
			  -- Zera todos os sinais
			  R1_in <= '0';
			  R1_out <= '0';
			  R2_in <= '0';
			  R2_out <= '0';
			  R3_in <= '0';
			  R3_out <= '0';
			  A_in <= '0';
			  A_out <= '0';
			  G_in <= '0';
			  G_out <= '0';
			  Extern <= '0';
			  Done <= '0';
			  in_execution <= '0';
			  Reg_ula_in <= '0';

		 ELSIF rising_edge(CLOCK_50) THEN
				-- Começa zerando os sinais possívelmente utilizados no ciclo de clock anterior
			  R1_in <= '0';
			  R1_out <= '0';
			  R2_in <= '0';
			  R2_out <= '0';
			  R3_in <= '0';				
			  R3_out <= '0';
			  A_in <= '0';
			  A_out <= '0';
			  G_in <= '0';
			  G_out <= '0';
			  Extern <= '0';
			  Done <= '0';
			  Reg_ula_in <= '0';
				
			  CASE state IS
					WHEN IDLE =>
						in_execution <= '0';
						 Done <= '0';
						 IF En = '1' THEN
				    		 in_execution <= '1';
							  IF opcode = "0001" OR opcode = "0010" OR opcode = "0011" OR opcode = "0100" OR opcode = "0101" OR opcode = "0110" OR opcode="0111" OR opcode="1001" THEN
									state <= DECODE_OP1;
							  ELSIF opcode = "1000" THEN
									state <= LOAD;
							  ELSE
	  							    in_execution <= '0';
									state <= IDLE;
							  END IF;
						 END IF;

					WHEN LOAD =>
						Done <= '1';
						Extern <= '1';
						state <= IDLE;
						in_execution <= '0';
						 
						 IF operator1 = "00" THEN
							  R1_in <= '1';
						 ELSIF operator1 = "01" THEN
							  R2_in <= '1';
						 ELSE
							  R3_in <= '1';
							  
							  -- SE OP = 01 OU 11 CAI NO R3
						 END IF;
						 
					WHEN DECODE_OP1 =>
						 -- Todas as operações da ULA fazem Rx ** Ry = Rx, ou seja, resultado sempre volta pra Rx
						 
						 -- Carrega o primeiro operador
						 IF operator1 = "00" THEN
							  R1_out <= '1';
						 ELSIF operator1 = "01" THEN
							  R2_out <= '1';
						 ELSE
								R3_out <= '1';
						 END IF;
						 
						 -- Libera a entrada no A
						 A_in <= '1';
						 
						 -- Se for SWAP, vai pra ramificação de SWAP, caso contrario continua na ULA
						 IF opcode = "1001" THEN
							state <= SWAP2;
	    				ELSE 
    						 state <= DECODE_OP2;
						 END IF;
						
					WHEN DECODE_OP2 =>			
						-- Libera o segundo registrador Ry
						 IF operator2 = "00" THEN
							  R1_out <= '1';
						 ELSIF operator2 = "01" THEN
							  R2_out <= '1';
						 ELSE
								R3_out <= '1';
						 END IF;
						 
						 -- Define que vai entrar no registrador RegUla 
						 reg_ula_in <= '1';
						 state <= INSERT_B;
					
					WHEN INSERT_B =>
						-- Insere o resultado da ULA no registrador G
						G_in <= '1';	
						 
						 -- Se opcode for COMP, verifica se o enable está ativo (botão pressionado) e enquanto estiver ativo realiza um "loop" no estado, voltando para o IDLE
						 -- Caso não seja COMP, permite a entrada do resultado da ULA no registrador G e continua as operações da ULA
						 IF opcode = "0111" THEN
							IF En = '0' THEN	
								in_execution <= '0';
								state <= IDLE;
								Done <= '1';
							ELSE
								state <= INSERT_B;
							END IF;
						 ELSE		
							-- Se for outro opcode da ULA e o enable estiver desativado, vai para o próximo estado da ULA onde salva no registrador
							-- Caso contrário, realiza um loop no INSERT_B para ver os sinais de overflow e cout
							-- Observação: Ao pressionar o botão o resultado ainda não chegou no registrador, mas os sinais de cout e overflow aparecem.
							IF En = '0' THEN								
								state <= CALC_ULA;
							ELSE 
							 state <= INSERT_B;
							END IF;
						END IF;
						
					WHEN CALC_ULA =>					
							-- Libera a entrada do resultado da ULA armazenado em G para o registrador Rx utilizado
						 IF operator1 = "00" THEN
							  R1_in <= '1';
						 ELSIF operator1 = "01" THEN
							  R2_in <= '1';
						 ELSE
								R3_in <= '1';
						 END IF;
						 
						 
							-- Libera a saida de G no registrador e finaliza a operação da ULA
						   Done <= '1';
 						   G_out <= '1';
							in_execution <= '0';
							state <= IDLE;

  				 WHEN SWAP2 =>
						-- Envia o resultado da ULA para o registrador G, no caso sendo o primeiro operador Rx
						-- sendo assim, G = Rx + 0 = Rx
						G_in <= '1';
						
						-- Manda o segundo registrador pro primeiro
						 IF operator2 = "00" THEN
							  R1_out <= '1';
						 ELSIF operator2 = "01" THEN
							  R2_out <= '1';
						 ELSE
								R3_out <= '1';
						 END IF;
						 
							-- Permite a entrada do registrador
						 IF operator1 = "00" THEN
							  R1_in <= '1';
						 ELSIF operator1 = "01" THEN
							  R2_in <= '1';
						 ELSE
								R3_in <= '1';
						 END IF;
						 state <= SWAP3;
				WHEN SWAP3 =>
						-- Coloca o G (Rx) em Ry
						G_out <= '1';
						 
						 IF operator2 = "00" THEN
							  R1_in <= '1';
						 ELSIF operator2 = "01" THEN
							  R2_in <= '1';
						 ELSE
								R3_in <= '1';
						 END IF;
						 in_execution <= '0';
						state <= IDLE;
						Done <= '1';
						 
--						A + 0 = G
--						B + 0 = A
--						G + 0 = B

					WHEN OTHERS =>
						 state <= IDLE;

			  END CASE;
		 END IF;
	END PROCESS;


	
END logica;