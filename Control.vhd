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
-- CREATED		"Wed Dec 24 16:16:47 2025"

LIBRARY ieee;
USE ieee.std_logic_1164.all; 

LIBRARY work;

ENTITY Control IS 
	PORT
	(
		START :  IN  STD_LOGIC;
		I :  IN  STD_LOGIC;
		CLK :  IN  STD_LOGIC;
		LOAD :  OUT  STD_LOGIC;
		E :  OUT  STD_LOGIC;
		D :  OUT  STD_LOGIC;
		CLR :  OUT  STD_LOGIC;
		OE :  OUT  STD_LOGIC
	);
END Control;

ARCHITECTURE bdf_type OF Control IS 

SIGNAL	SYNTHESIZED_WIRE_0 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_1 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_13 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_14 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_15 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_3 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_4 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_6 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_8 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_9 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_10 :  STD_LOGIC;
SIGNAL	SYNTHESIZED_WIRE_12 :  STD_LOGIC;


BEGIN 
E <= SYNTHESIZED_WIRE_12;
D <= SYNTHESIZED_WIRE_12;
OE <= SYNTHESIZED_WIRE_3;



PROCESS(CLK)
BEGIN
IF (RISING_EDGE(CLK)) THEN
	SYNTHESIZED_WIRE_13 <= SYNTHESIZED_WIRE_0;
END IF;
END PROCESS;


PROCESS(CLK)
BEGIN
IF (RISING_EDGE(CLK)) THEN
	SYNTHESIZED_WIRE_15 <= SYNTHESIZED_WIRE_1;
END IF;
END PROCESS;


SYNTHESIZED_WIRE_4 <= SYNTHESIZED_WIRE_13 AND SYNTHESIZED_WIRE_14;


SYNTHESIZED_WIRE_3 <= SYNTHESIZED_WIRE_15 AND SYNTHESIZED_WIRE_13;


CLR <= SYNTHESIZED_WIRE_3 OR SYNTHESIZED_WIRE_4;


SYNTHESIZED_WIRE_0 <= SYNTHESIZED_WIRE_15 XOR SYNTHESIZED_WIRE_13;


SYNTHESIZED_WIRE_6 <= NOT(SYNTHESIZED_WIRE_13);



SYNTHESIZED_WIRE_14 <= NOT(SYNTHESIZED_WIRE_15);



SYNTHESIZED_WIRE_9 <= START AND SYNTHESIZED_WIRE_14 AND SYNTHESIZED_WIRE_6;


SYNTHESIZED_WIRE_8 <= I AND SYNTHESIZED_WIRE_14 AND SYNTHESIZED_WIRE_13;


SYNTHESIZED_WIRE_1 <= SYNTHESIZED_WIRE_8 OR SYNTHESIZED_WIRE_9;


LOAD <= SYNTHESIZED_WIRE_10 AND SYNTHESIZED_WIRE_15;


SYNTHESIZED_WIRE_12 <= SYNTHESIZED_WIRE_14 AND SYNTHESIZED_WIRE_13;


SYNTHESIZED_WIRE_10 <= NOT(SYNTHESIZED_WIRE_13);



END bdf_type;