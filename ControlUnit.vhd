LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY ControlUnit IS
PORT(
	opcode : IN STD_LOGIC_VECTOR(3 DOWNTO 0);       -- Instrução (apenas os 4 bits de opcode, 7 downto 4)
	reset : IN STD_LOGIC;                           -- Reset dos dados
	En    : IN STD_LOGIC;                           -- Confirmar operação
	CLOCK : IN std_logic;
	RegRead, RegWrite : OUT STD_LOGIC;              -- Sinais de controle do banco de registradores
	A_in, B_in, G_in, G_out, Extern : OUT std_logic; -- Gate dos registradores de propósito específico + Data
	Done, InExecution : OUT STD_LOGIC               -- Sinal de conclusão e execução
);
END ControlUnit;

ARCHITECTURE logica OF ControlUnit IS
TYPE state_type IS (IDLE,LOAD,DECODE_OP1, DECODE_OP2, RESULT, SWAP, RESULT_SWAP);
SIGNAL state : state_type := IDLE;
BEGIN
	PROCESS(CLOCK, reset)
	BEGIN
		IF reset = '1' THEN
			-- Reseta os sinais
			state <= IDLE;
			
			A_in <= '0';
			G_in <= '0';
			G_out <= '0';
			Extern <= '0';
			Done <= '0';
			RegRead <= '0';
			RegWrite <= '0';
			InExecution <= '0';

		ELSIF rising_edge(CLOCK) THEN
			-- Reseta os sinais
			A_in <= '0';
			G_in <= '0';
			G_out <= '0';
			Extern <= '0';
			Done <= '0';
			RegRead <= '0';
			RegWrite <= '0';

			CASE state IS
				WHEN IDLE =>
						Done <= '0';

						IF En = '1' THEN
							-- Se o botão estiver ativo, permite a troca de estados

							InExecution <= '1';
							
							IF  opcode = "0001" OR opcode = "0001" 
							OR opcode = "0001" OR opcode = "0001"
							OR opcode = "0001" OR opcode = "0001" 
							OR opcode = "0001" OR opcode = "1001" 
							THEN
								state <= DECODE_OP1;
							ELSIF opcode = "1000" THEN
								state <= LOAD;
							ELSIF opcode = "1001" THEN
								state <= SWAP;
							ELSE
								state <= IDLE;
							END IF;
						END IF;

				WHEN LOAD =>
					-- Coloca no registrador
					RegWrite <= '1';
					Extern <= '1';
					Done <= '1';
					
				WHEN DECODE_OP1 =>
					-- Lê o primeiro registrador da instrução na memória
					RegRead <= '1';
					A_in <= '1';
					
					-- Ramificação de estados
					IF opcode = "1001" THEN
						state <= SWAP;
					ELSIF opcode = "0011" THEN
						-- Caso seja NOT, pula a etapa de decodificação do segundo operando e já salva no registrador
						state <= RESULT;
					ELSE
						-- Caso não seja SWAP nem NOT, decodifica o segundo operador
						state <= DECODE_OP2;
					END IF;
				
				WHEN DECODE_OP2 =>
					-- Lê o primeiro registrador da instrução na memória
					RegRead <= '1';
					B_in <= '1';
					
					IF NOT opcode = "0111" THEN
						state <= RESULT;
					ELSE
						-- Se for CMP
						state <= IDLE;
						Done <= '1';
					END IF;
				
				WHEN RESULT =>
					G_in <= '1';
					G_out <= '1';
					RegWrite <= '1';
					Done <= '1';
					state <= IDLE;
						

						
						
--					WHEN SWAP =>
--						 RegRead <= '1';
--						 RegWrite <= '1';
--
--  				 WHEN SWAP2 =>
--						 G_out <= '1';
--						 RegWrite <= '1';
					

				WHEN OTHERS =>
						state <= IDLE;

			END CASE;
		END IF;
	END PROCESS;


	
END logica;