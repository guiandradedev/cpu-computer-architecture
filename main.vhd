LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY main IS
PORT(
    KEY      : in STD_LOGIC_VECTOR(3 downto 0) := (others => '0');
    SW       : in STD_LOGIC_VECTOR(17 downto 0) := (others => '0');
    LEDR     : out STD_LOGIC_VECTOR(17 downto 0);
	LEDG     : out STD_LOGIC_VECTOR(7 downto 0);
    HEX0     : out STD_LOGIC_VECTOR(0 to 6);
    HEX1     : out STD_LOGIC_VECTOR(0 to 6);
    HEX2     : out STD_LOGIC_VECTOR(0 to 6);
	HEX3     : out STD_LOGIC_VECTOR(0 to 6);
    HEX4     : out STD_LOGIC_VECTOR(0 to 6);
	HEX5     : out STD_LOGIC_VECTOR(0 to 6);
	HEX6     : out STD_LOGIC_VECTOR(0 to 6);
	HEX7     : out STD_LOGIC_VECTOR(0 to 6);
	CLOCK_50 : in STD_LOGIC
);
END main;

ARCHITECTURE logica OF main IS

-- Registradores de propósito específico
SIGNAL A_in, G_in, G_out, B_in : STD_LOGIC;
SIGNAL A, G, B : STD_LOGIC_VECTOR(3 downto 0);

SIGNAL BUSS, RESULT_ULA : STD_LOGIC_VECTOR(3 downto 0);      -- Barramentos

SIGNAL Reset, Enable, Extern, Done, InExecution : STD_LOGIC; -- Sinais de controle de execução
SIGNAL Cout, Lst, Grt, Equ, Overflow, Zero: STD_LOGIC;       -- Sinais de resposta

-- Instrução
SIGNAL instruction : STD_LOGIC_VECTOR(7 downto 0);           -- Instrução inteira
SIGNAL opcode : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL RegSrc, RegDest : STD_LOGIC_VECTOR(1 DOWNTO 0);       -- Separação dos operandos rs, rd
SIGNAL Data : STD_LOGIC_VECTOR(3 downto 0);                  -- Dados de input do usuário, parte da instrução
SIGNAL RegWrite, RegRead : STD_LOGIC; -- Sinal da UC para leitura e escrita 

-- Divisor de clock
CONSTANT max: INTEGER := 50000;                              -- Ciclo do clock (é ajustável)
CONSTANT half: INTEGER := max/2;                             -- Meio Ciclo
SIGNAL clockticks: INTEGER RANGE 0 TO max;                   -- Conta cada ciclo do clock de entrada
SIGNAL clock: STD_LOGIC;                                     -- Clock instanciado

BEGIN
	-- Separando os operandos da instrução
	-- Formato de instrução: OOOOR1R2DDDD
	instruction <= SW(17 downto 10);
	opcode <= instruction(7 downto 4);
	RegSrc <= instruction(3 DOWNTO 2);
	RegDest <= instruction(1 DOWNTO 0);

	-- Inicializando demais sinais
	data <= SW(9 downto 6);
	Enable <= NOT KEY(3);
	Reset <= NOT KEY(2);
	LEDR(17 downto 10) <= not instruction;
	
	-- Instância dos componentes
	RB_instance : RegisterBank PORT MAP(clock, Reset, RegSrc, RegDest, BUSS, RegWrite, RegRead, BUSS, HEX0, HEX1, HEX2);
	UC_instancia: ControlUnit PORT MAP(opcode, Reset, Enable,clock,RegRead,RegWrite,A_in, B_in, G_in, G_out, extern, Done, InExecution);
	ULA_instancia: ULA PORT MAP(A, B, opcode, RESULT_ULA, Cout, Zero, Overflow, Equ, Lst, Grt);
	
	-- Regs de propósito especifico
		-- Buffers
	reg_outg: buffer_tri PORT MAP (G   , BUSS, G_out);
	out_data: buffer_tri PORT MAP (Data, BUSS, Extern);
		-- Registradores
	reg_b_in : Registrador4bits PORT MAP(BUSS, clock, Reset, B_in , B);
	reg_a_in : Registrador4bits PORT MAP(BUSS, clock, Reset, A_in , A);
	reg_g_in : Registrador4bits PORT MAP(RESULT_ULA, clock, Reset, G_in , G);

	-- Exibicao dos flags
	LEDG(0) <= Cout;
	LEDG(1) <= Zero;
	LEDG(2) <= Overflow;
	LEDG(3) <= Equ;
	LEDG(4) <= Grt;
	LEDG(5) <= Lst;
	LEDG(6) <= Done;

	-- Display dos registradores
		--	HEX0 = REG1
		--	HEX1 = REG2
		--	HEX2 = REG3
		-- Ambos no RegisterBank
	disp3: Display port map(A, HEX3);
	disp4: Display port map(DATA, HEX4);
	disp5: Display port map(BUSS, HEX5);
	disp6: Display port map(opcode, HEX6);
	disp7: Display port map(G, HEX7);
	
	ClockDivide: PROCESS
			BEGIN
		WAIT UNTIL CLOCK_50'EVENT and CLOCK_50 = '1'; -- Na subida do clock,
		IF clockticks < max THEN
			 clockticks <= clockticks + 1; -- Soma o contador clockticks até o máximo estipulado pelo usuário
		ELSE
			 clockticks <= 0;                    -- Quando chega no máximo zera
		END IF;
		IF clockticks < half THEN            -- Half representa a metade do ciclo, quando chega liga o clock
			 clock <= '0';
		ELSE
			 clock <= '1';
		END IF;
  END PROCESS;


	
END logica;