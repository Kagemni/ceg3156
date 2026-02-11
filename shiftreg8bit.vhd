library ieee;
use ieee.std_logic_1164.all;

entity shiftReg8Bit is
	port (
		clk, s0, s1: in std_logic;
		a: in std_logic_vector(7 downto 0);
		q: out std_logic_vector(7 downto 0)
	);
end shiftReg8Bit;

architecture shiftReg8BitArch of shiftReg8Bit is
	signal gnd: std_logic := '0';
	signal intS: std_logic_vector(1 downto 0);
	signal intQ: std_logic_vector(7 downto 0);

	component shiftReg1Bit
		port (
			clk, a_i, a_left, a_right: in std_logic;
			s: in std_logic_vector(1 downto 0);
			q: out std_logic
		);
	end component;
begin
	r0: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(0),
		a_left => intQ(1),
		a_right => gnd,
		s => intS,
		q => intQ(0)
	);

	r1: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(1),
		a_left => intQ(2),
		a_right => intQ(0),
		s => intS,
		q => intQ(1)
	);

	r2: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(2),
		a_left => intQ(3),
		a_right => intQ(1),
		s => intS,
		q => intQ(2)
	);

	r3: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(3),
		a_left => intQ(4),
		a_right => intQ(2),
		s => intS,
		q => intQ(3)
	);

	r4: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(4),
		a_left => intQ(5),
		a_right => intQ(3),
		s => intS,
		q => intQ(4)
	);

	r5: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(5),
		a_left => intQ(6),
		a_right => intQ(4),
		s => intS,
		q => intQ(5)
	);

	r6: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(6),
		a_left => intQ(7),
		a_right => intQ(5),
		s => intS,
		q => intQ(6)
	);

	r7: shiftReg1Bit
	port map (
		clk => clk,
		a_i => a(7),
		a_left => gnd,
		a_right => intQ(6),
		s => intS,
		q => intQ(7)
	);

	intS(0) <= s0;
	intS(1) <= s1;
	q <= intQ;
end shiftReg8BitArch;
