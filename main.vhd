LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY main IS
PORT(
    KEY      : in std_logic_vector(3 downto 0) := (others => '0');
    SW       : in std_logic_vector(17 downto 0) := (others => '0');
    LEDR     : out std_logic_vector(17 downto 0);
	 LEDG     : out std_logic_vector(8 downto 0);
    HEX0     : out std_logic_vector(0 to 6);
    HEX1     : out std_logic_vector(0 to 6);
    HEX2     : out std_logic_vector(0 to 6);
--	 HEX3     : out std_logic_vector(0 to 6);
    HEX4     : out std_logic_vector(0 to 6);
	 HEX5     : out std_logic_vector(0 to 6);
	 HEX6     : out std_logic_vector(0 to 6);
	 HEX7     : out std_logic_vector(0 to 6);
	 CLOCK_50 : in std_logic
);
END main;

ARCHITECTURE logica OF main IS

signal R1_in, R1_out, R2_in, R2_out, R3_in, R3_out, A_in, A_out, G_in, G_out : std_logic;
signal reg_ula_in : std_logic := '0';
signal R1, R2, R3, A, G, RegULA : std_logic_vector(3 downto 0);
signal BUSS : std_logic_vector(3 downto 0);
signal opcode, RESULT_ULA : std_logic_vector(3 downto 0);
signal instruction : std_logic_vector(7 downto 0);
signal Data : std_logic_vector(3 downto 0);
signal reset, enable, Extern : std_logic;
SIGNAL cout, lst, grt, equ, overflow, zero, done: STD_LOGIC;
SIGNAL in_execution: STD_LOGIC;

SIGNAL operator_display1, operator_display2 : STD_LOGIC_VECTOR(3 DOWNTO 0);


-- Sinais do divisor de clock
CONSTANT max: INTEGER := 5000000;
CONSTANT half: INTEGER := max/2;
SIGNAL clockticks: INTEGER RANGE 0 TO max;
SIGNAL clock: STD_LOGIC;	

BEGIN
	-- Inicialização dos sinais com base nos estados físicos da placa
	instruction <= SW(17 downto 10);
	data <= SW(9 downto 6);
	enable <= NOT KEY(3);
	reset <= NOT KEY(2);
	LEDR(17 downto 0) <= SW;
	
	-- Instanciação dos controles (ULA e UC)
	UC_instancia: ControlUnit PORT MAP(instruction,Data,reset,enable,R1_in, R1_out, R2_in, R2_out, R3_in, R3_out,A_in, A_out, G_in, G_out, Extern,Done,opcode,clock, in_execution, reg_ula_in);	
	ULA_instancia: ULA PORT MAP(A, RegULA, opcode, RESULT_ULA, cout, zero, overflow, equ, lst, grt);

	-- Inicialização do barramento
	reg_out1: buffer_tri PORT MAP (R1  , BUSS, R1_out);
	reg_out2: buffer_tri PORT MAP (R2  , BUSS, R2_out);
	reg_out3: buffer_tri PORT MAP (R3  , BUSS, R3_out);
	reg_outa: buffer_tri PORT MAP (A   , BUSS, A_out);
	reg_outg: buffer_tri PORT MAP (G   , BUSS, G_out);
	out_data: buffer_tri PORT MAP (Data, BUSS, Extern);

	-- Inicialização dos registradores com os dados do barramento
	reg_r1_in: Registrador4bits PORT MAP(BUSS, clock, reset, R1_in, R1);
	reg_r2_in: Registrador4bits PORT MAP(BUSS, clock, reset, R2_in, R2);
	reg_r3_in: Registrador4bits PORT MAP(BUSS, clock, reset, R3_in, R3);
	reg_a_in : Registrador4bits PORT MAP(BUSS, clock, reset, A_in , A);
	reg_g_in : Registrador4bits PORT MAP(RESULT_ULA, clock, reset, G_in , G);
	reg_buff : Registrador4bits PORT MAP(BUSS, clock, reset, reg_ula_in , RegULA);
	
	-- Buffers de exibição de flag/sinal com enable
	-- Utilizados para manter o resultado enquanto o botão for pressionado, garantindo precisão na visualização dos resultados
	buff_cout : buffer_tri_1_bit PORT MAP(cout, LEDG(0), enable);
	buff_over : buffer_tri_1_bit PORT MAP(overflow, LEDG(2), enable);
	buff_equ : buffer_tri_1_bit PORT MAP(equ, LEDG(3), enable);
	buff_grt : buffer_tri_1_bit PORT MAP(grt, LEDG(4), enable);
	buff_lst : buffer_tri_1_bit PORT MAP(lst, LEDG(5), enable);
	
	-- Exibicao dos demais flags
	LEDG(1) <= zero;
	LEDG(6) <= done;
	LEDG(7) <= in_execution;
	LEDG(8) <= clock;
	
	-- Aumentando o sinal dos operadores da instrução (2 bits pra 4) para exibição nos displays de 7 segmentos
	operator_display1 <= "00" & instruction(3 downto 2); -- MSB, Reg 1
	operator_display2 <= "00" & instruction(1 downto 0); -- LSB, Reg 2

	-- Display dos registradores
	disp0: Display port map(R1, HEX0);
	disp1: Display port map(R2, HEX1);
	disp2: Display port map(R3, HEX2);
	disp4: Display port map(DATA, HEX6);
	disp6: Display port map(opcode, HEX7);
	disp3: Display port map(operator_display1, HEX5);
	disp5: Display port map(operator_display2, HEX4);
	
	-- Divisor de clock
    ClockDivide: PROCESS
            BEGIN
            WAIT UNTIL CLOCK_50'EVENT and CLOCK_50 = '1';
            IF clockticks < max THEN
                clockticks <= clockticks + 1;
            ELSE
                clockticks <= 0;
            END IF;
            IF clockticks < half THEN
                clock <= '0';
            ELSE
                clock <= '1';
            END IF;
        END PROCESS;
		  
END logica;