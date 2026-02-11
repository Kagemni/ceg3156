LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY fullAdder8_bit IS
	PORT(
		A, B : IN  STD_LOGIC_VECTOR(7 downto 0);
		Cin  : IN  STD_LOGIC;
		Sum  : OUT STD_LOGIC_VECTOR(7 downto 0);
		Cout : OUT STD_LOGIC
	);
END fullAdder8_bit;

ARCHITECTURE rtl OF fullAdder8_bit IS
	SIGNAL sumVec   : STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL carryVec : STD_LOGIC_VECTOR(7 downto 0);
	
	COMPONENT fullAdder IS
		PORT(
			A, B, Cin : IN  STD_LOGIC;
			Sum, Cout : OUT STD_LOGIC
		);
	END COMPONENT;
	
BEGIN
	bit0 : fullAdder
		PORT MAP(
			Cin  => Cin,
			A    => A(0),
			B    => B(0),
			Sum  => sumVec(0),
			Cout => carryVec(0)
		);
		
	bit1 : fullAdder
		PORT MAP(
			Cin  => carryVec(0),
			A    => A(1),
			B    => B(1),
			Sum  => sumVec(1),
			Cout => carryVec(1)
		);
		
	bit2 : fullAdder
		PORT MAP(
			Cin  => carryVec(1),
			A    => A(2),
			B    => B(2),
			Sum  => sumVec(2),
			Cout => carryVec(2)
		);
		
	bit3 : fullAdder
		PORT MAP(
			Cin  => carryVec(2),
			A    => A(3),
			B    => B(3),
			Sum  => sumVec(3),
			Cout => carryVec(3)
		);
		
	bit4 : fullAdder
		PORT MAP(
			Cin  => carryVec(3),
			A    => A(4),
			B    => B(4),
			Sum  => sumVec(4),
			Cout => carryVec(4)
		);
		
	bit5 : fullAdder
		PORT MAP(
			Cin  => carryVec(4),
			A    => A(5),
			B    => B(5),
			Sum  => sumVec(5),
			Cout => carryVec(5)
		);
		
	bit6 : fullAdder
		PORT MAP(
			Cin  => carryVec(5),
			A    => A(6),
			B    => B(6),
			Sum  => sumVec(6),
			Cout => carryVec(6)
		);
		
	bit7 : fullAdder
		PORT MAP(
			Cin  => carryVec(6),
			A    => A(7),
			B    => B(7),
			Sum  => sumVec(7),
			Cout => carryVec(7)
		);
		
	Cout <= carryVec(7);
	Sum  <= sumVec;
	
END rtl;
