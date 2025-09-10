LIBRARY ieee;
USE ieee.std_logic_1164.all;
USE work.ula_package.all;

ENTITY RegisterBank IS
	PORT(
		Clock, Reset           : IN STD_LOGIC;
		RegSrc, RegDest        : IN STD_LOGIC_VECTOR(1 DOWNTO 0);
		WriteData              : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		RegWrite, RegRead      : IN STD_LOGIC;
		RegData                : OUT STD_LOGIC_VECTOR(3 DOWNTO 0);
		DispR1, DispR2, DispR3 : OUT STD_LOGIC_VECTOR(0 TO 6)
	);
END RegisterBank;

ARCHITECTURE logica OF RegisterBank IS
SIGNAL R_in, R_OUT      : STD_LOGIC_VECTOR(1 TO 3);
SIGNAL Reg1, Reg2, Reg3 : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL IN_BUSS, Out_BUSS : STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL WriteAux, ReadAux : STD_LOGIC_VECTOR(1 TO 3); -- Sinais de confirmação de reg/write
BEGIN
		-- Decode de registradores a serem utilizados
		decode_rd : RegDecoder PORT MAP (RegDest, R_in);
		decode_rs : RegDecoder PORT MAP (RegSrc, R_out);
		
		-- Define os sinais de entrada/saide em cada reg
		WriteAux(1) <= R_in(1) AND RegWrite;
		WriteAux(2) <= R_in(2) AND RegWrite;
		WriteAux(3) <= R_in(3) AND RegWrite;
		
		ReadAux(1) <= R_OUT(1) AND RegRead;
		ReadAux(2) <= R_OUT(2) AND RegRead;
		ReadAux(3) <= R_OUT(3) AND RegRead;

		reg_out1: buffer_tri PORT MAP (Reg1, Out_BUSS, ReadAux(1));
		reg_out2: buffer_tri PORT MAP (Reg2, Out_BUSS, ReadAux(2));
		reg_out3: buffer_tri PORT MAP (Reg3, Out_BUSS, ReadAux(3));

		-- Inicialização dos registradores com os dados do barramento
		reg_r1_in: Registrador4bits PORT MAP(IN_BUSS, Clock, Reset, WriteAux(1), Reg1);
		reg_r2_in: Registrador4bits PORT MAP(IN_BUSS, Clock, Reset, WriteAux(2), Reg2);
		reg_r3_in: Registrador4bits PORT MAP(IN_BUSS, Clock, Reset, WriteAux(3), Reg3);
		
		RegData <= Out_BUSS; -- Saída do buss para o restante do circuito
		IN_BUSS <= WriteData; -- Dados de entrada dos dados para os registradores
		
		disp0: Display port map(Reg1, DispR1);
		disp1: Display port map(Reg2, DispR2);
		disp2: Display port map(Reg3, DispR3);
		
END logica;

-- ANALISAR SWAP