LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY LSPL8Reg IS
	PORT(
		i_resetBar, i_load, shift : IN  STD_LOGIC;
		i_clock, shift_val        : IN  STD_LOGIC;
		i_value                   : IN  STD_LOGIC_VECTOR(7 downto 0);
		o_value                   : OUT STD_LOGIC_VECTOR(7 downto 0)
	);
END LSPL8Reg;

ARCHITECTURE rtl OF LSPL8Reg IS
	SIGNAL muxOut      : STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL regOut      : STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL shiftedData : STD_LOGIC_VECTOR(7 downto 0);
	SIGNAL enable      : STD_LOGIC;
	
	COMPONENT enARdFF_2
		PORT(
			i_resetBar : IN  STD_LOGIC;
			i_d        : IN  STD_LOGIC;
			i_enable   : IN  STD_LOGIC;
			i_clock    : IN  STD_LOGIC;
			o_q, o_qBar: OUT STD_LOGIC
		);
	END COMPONENT;
	
	COMPONENT MUX2_8bit IS
		PORT(
			s       : IN  STD_LOGIC;
			d0, d1  : IN  STD_LOGIC_VECTOR(7 downto 0);
			o_Value : OUT STD_LOGIC_VECTOR(7 downto 0)
		);
	END COMPONENT;
	
BEGIN
	shiftedData(0) <= '0';
	shiftedData(1) <= regOut(0);
	shiftedData(2) <= regOut(1);
	shiftedData(3) <= regOut(2);
	shiftedData(4) <= regOut(3);
	shiftedData(5) <= regOut(4);
	shiftedData(6) <= regOut(5);
	shiftedData(7) <= regOut(6);
	
	enable <= i_load OR shift;
	
	mux : MUX2_8bit
		PORT MAP(
			s       => shift,
			d0      => i_value,
			d1      => shiftedData,
			o_Value => muxOut
		);
	
	d0 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(0),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(0)
		);
		
	d1 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(1),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(1)
		);
		
	d2 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(2),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(2)
		);
		
	d3 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(3),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(3)
		);
		
	d4 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(4),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(4)
		);
		
	d5 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(5),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(5)
		);
		
	d6 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(6),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(6)
		);
		
	d7 : enARdFF_2
		PORT MAP(
			i_resetBar => i_resetBar,
			i_d        => muxOut(7),
			i_enable   => enable,
			i_clock    => i_clock,
			o_q        => regOut(7)
		);
		
	o_Value <= regOut;
	
END rtl;
