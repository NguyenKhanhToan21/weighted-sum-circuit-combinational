-- Copyright (C) 1991-2013 Altera Corporation
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and its AMPP partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, Altera MegaCore Function License 
-- Agreement, or other applicable license agreement, including, 
-- without limitation, that your use is for the sole purpose of 
-- programming logic devices manufactured by Altera and sold by 
-- Altera or its authorized distributors.  Please refer to the 
-- applicable agreement for further details.

-- PROGRAM		"Quartus II 64-Bit"
-- VERSION		"Version 13.0.1 Build 232 06/12/2013 Service Pack 1 SJ Web Edition"
-- CREATED		"Wed Dec 24 16:17:37 2025"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY DataPath IS 
	PORT
	(
		CLK :  IN  STD_LOGIC;
		CLR :  IN  STD_LOGIC;
		LOAD :  IN  STD_LOGIC;
		E :  IN  STD_LOGIC;
		D :  IN  STD_LOGIC;
		OE :  IN  STD_LOGIC;
		Ai :  IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		N :  IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		Xi :  IN  STD_LOGIC_VECTOR(3 DOWNTO 0);
		I :  OUT  STD_LOGIC;
		Count :  OUT  STD_LOGIC_VECTOR(3 DOWNTO 0);
		Output :  OUT  STD_LOGIC_VECTOR(11 DOWNTO 0);
		Q :  OUT  STD_LOGIC_VECTOR(11 DOWNTO 0);
		S :  OUT  STD_LOGIC_VECTOR(11 DOWNTO 0)
	);
END DataPath;

ARCHITECTURE bdf_type OF DataPath IS 

COMPONENT add_12bit
	PORT(Cin : IN STD_LOGIC;
		 A : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
		 B : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
		 S : OUT STD_LOGIC_VECTOR(11 DOWNTO 0)
	);
END COMPONENT;

COMPONENT multi_4bit_signed
	PORT(A : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 B : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 M : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
	);
END COMPONENT;

COMPONENT counter_4bit
	PORT(D : IN STD_LOGIC;
		 E : IN STD_LOGIC;
		 LOAD : IN STD_LOGIC;
		 CLK : IN STD_LOGIC;
		 I : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 Q : OUT STD_LOGIC_VECTOR(3 DOWNTO 0)
	);
END COMPONENT;

COMPONENT nor4bit
	PORT(I : IN STD_LOGIC_VECTOR(3 DOWNTO 0);
		 O : OUT STD_LOGIC
	);
END COMPONENT;

COMPONENT reg12bit
	PORT(CLK : IN STD_LOGIC;
		 CLR : IN STD_LOGIC;
		 I : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
		 Q : OUT STD_LOGIC_VECTOR(11 DOWNTO 0)
	);
END COMPONENT;

COMPONENT signextend
	PORT(Inst : IN STD_LOGIC_VECTOR(7 DOWNTO 0);
		 SgnEx : OUT STD_LOGIC_VECTOR(11 DOWNTO 0)
	);
END COMPONENT;

COMPONENT tri_12bit
	PORT(OE : IN STD_LOGIC;
		 I : IN STD_LOGIC_VECTOR(11 DOWNTO 0);
		 O : OUT STD_LOGIC_VECTOR(11 DOWNTO 0)
	);
END COMPONENT;

SIGNAL	A :  STD_LOGIC_VECTOR(3 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_0 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_1 :  STD_LOGIC_VECTOR(11 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_6 :  STD_LOGIC_VECTOR(11 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_3 :  STD_LOGIC_VECTOR(11 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_4 :  STD_LOGIC_VECTOR(7 DOWNTO 0);


BEGIN 
Q <= SYNTHESIZED_WIRE_6;
S <= SYNTHESIZED_WIRE_3;
SYNTHESIZED_WIRE_0 <= '0';



b2v_inst : add_12bit
PORT MAP(Cin => SYNTHESIZED_WIRE_0,
		 A => SYNTHESIZED_WIRE_1,
		 B => SYNTHESIZED_WIRE_6,
		 S => SYNTHESIZED_WIRE_3);


b2v_inst1 : multi_4bit_signed
PORT MAP(A => Ai,
		 B => Xi,
		 M => SYNTHESIZED_WIRE_4);


b2v_inst13 : counter_4bit
PORT MAP(D => D,
		 E => E,
		 LOAD => LOAD,
		 CLK => CLK,
		 I => N,
		 Q => A);


b2v_inst2 : nor4bit
PORT MAP(I => A,
		 O => I);


b2v_inst3 : reg12bit
PORT MAP(CLK => CLK,
		 CLR => CLR,
		 I => SYNTHESIZED_WIRE_3,
		 Q => SYNTHESIZED_WIRE_6);


b2v_inst5 : signextend
PORT MAP(Inst => SYNTHESIZED_WIRE_4,
		 SgnEx => SYNTHESIZED_WIRE_1);



b2v_inst8 : tri_12bit
PORT MAP(OE => OE,
		 I => SYNTHESIZED_WIRE_6,
		 O => Output);

Count <= A;

END bdf_type;