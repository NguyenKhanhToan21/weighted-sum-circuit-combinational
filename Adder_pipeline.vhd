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
-- CREATED		"Thu Dec 25 18:07:35 2025"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY Adder_pipeline IS 
	PORT
	(
		CLK :  IN  STD_LOGIC;
		Cin :  IN  STD_LOGIC;
		LOAD :  IN  STD_LOGIC;
		A :  IN  STD_LOGIC_VECTOR(11 DOWNTO 0);
		B :  IN  STD_LOGIC_VECTOR(11 DOWNTO 0);
		OUTPUT :  OUT  STD_LOGIC_VECTOR(11 DOWNTO 0)
	);
END Adder_pipeline;

ARCHITECTURE bdf_type OF Adder_pipeline IS 

COMPONENT adder6bit
	PORT(Cin : IN STD_LOGIC;
		 A : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		 B : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		 Cout : OUT STD_LOGIC;
		 S : OUT STD_LOGIC_VECTOR(5 DOWNTO 0)
	);
END COMPONENT;

COMPONENT reg6bit
	PORT(LOAD : IN STD_LOGIC;
		 CLK : IN STD_LOGIC;
		 I : IN STD_LOGIC_VECTOR(5 DOWNTO 0);
		 Q : OUT STD_LOGIC_VECTOR(5 DOWNTO 0)
	);
END COMPONENT;

SIGNAL	OUTPUT_ALTERA_SYNTHESIZED :  STD_LOGIC_VECTOR(11 DOWNTO 0);
SIGNAL	DFF_inst6 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_0 :  STD_LOGIC_VECTOR(5 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_1 :  STD_LOGIC_VECTOR(5 DOWNTO 0);
SIGNAL	SYNTHESIZED_WIRE_2 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_3 :  STD_LOGIC_VECTOR(5 DOWNTO 0);


BEGIN 



b2v_inst : adder6bit
PORT MAP(Cin => Cin,
		 A => A(5 DOWNTO 0),
		 B => B(5 DOWNTO 0),
		 Cout => SYNTHESIZED_WIRE_2,
		 S => SYNTHESIZED_WIRE_3);


b2v_inst5 : adder6bit
PORT MAP(Cin => DFF_inst6,
		 A => SYNTHESIZED_WIRE_0,
		 B => SYNTHESIZED_WIRE_1,
		 S => OUTPUT_ALTERA_SYNTHESIZED(11 DOWNTO 6));


PROCESS(CLK)
BEGIN
IF (RISING_EDGE(CLK)) THEN
	DFF_inst6 <= SYNTHESIZED_WIRE_2;
END IF;
END PROCESS;


b2v_inst7 : reg6bit
PORT MAP(LOAD => LOAD,
		 CLK => CLK,
		 I => A(11 DOWNTO 6),
		 Q => SYNTHESIZED_WIRE_0);


b2v_inst8 : reg6bit
PORT MAP(LOAD => LOAD,
		 CLK => CLK,
		 I => B(11 DOWNTO 6),
		 Q => SYNTHESIZED_WIRE_1);


b2v_inst9 : reg6bit
PORT MAP(LOAD => LOAD,
		 CLK => CLK,
		 I => SYNTHESIZED_WIRE_3,
		 Q => OUTPUT_ALTERA_SYNTHESIZED(5 DOWNTO 0));

OUTPUT <= OUTPUT_ALTERA_SYNTHESIZED;

END bdf_type;