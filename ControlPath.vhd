LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY ControlPath IS
	PORT(
		EAeqEB, EAgtEB, EBgtEA, SAeqSB, MAgtMB, SA, MO7, SO : IN  STD_LOGIC;
		GClock, GReset : IN  STD_LOGIC;
		loadMA, loadEA, loadSA, loadMB, loadEB, loadSB : OUT STD_LOGIC;
		incEB, shiftMB, incEA, shiftMA, loadEO, SMUX : OUT STD_LOGIC;
		loadSO, loadMO, invB, invA, incEO, shiftMO, invMO : OUT STD_LOGIC
	);
END ControlPath;

ARCHITECTURE rtl OF ControlPath IS
	SIGNAL stateOut : STD_LOGIC_VECTOR(10 downto 0);
	SIGNAL stateIn  : STD_LOGIC_VECTOR(10 downto 0);
	
	COMPONENT enARdFF_2 IS
		PORT(
			i_resetBar : IN  STD_LOGIC;
			i_d        : IN  STD_LOGIC;
			i_enable   : IN  STD_LOGIC;
			i_clock    : IN  STD_LOGIC;
			o_q, o_qBar: OUT STD_LOGIC
		);
	END COMPONENT;
	
BEGIN
	s0 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(0),
			i_enable   => '1',
			i_clock    => GClock,
			o_qBar     => stateOut(0)
		);
		
	s1 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(1),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(1)
		);
		
	s2 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(2),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(2)
		);
		
	s3 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(3),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(3)
		);
		
	s4 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(4),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(4)
		);
		
	s5 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(5),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(5)
		);
		
	s6 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(6),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(6)
		);
		
	s7 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(7),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(7)
		);
		
	s8 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(8),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(8)
		);
		
	s9 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(9),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(9)
		);
		
	s10 : enARdFF_2
		PORT MAP(
			i_resetBar => GReset,
			i_d        => stateIn(10),
			i_enable   => '1',
			i_clock    => GClock,
			o_q        => stateOut(10)
		);
		
	stateIn(0)  <= '1';
	stateIn(1)  <= stateOut(0) AND EAgtEB;
	stateIn(2)  <= stateOut(0) AND EBgtEA;
	stateIn(3)  <= (stateOut(0) OR stateOut(1) OR stateOut(2)) AND EAeqEB;
	stateIn(4)  <= stateOut(3) AND SAeqSB;
	stateIn(5)  <= stateOut(3) AND NOT SAeqSB AND MAgtMB;
	stateIn(6)  <= stateOut(3) AND NOT SAeqSB AND NOT MAgtMB;
	stateIn(7)  <= (stateOut(5) OR stateOut(6)) AND NOT SA;
	stateIn(8)  <= (stateOut(5) OR stateOut(6)) AND SA;
	stateIn(9)  <= (stateOut(4) OR stateOut(7) OR stateOut(8)) AND SO;
	stateIn(10) <= ((stateOut(9) OR stateOut(10)) AND NOT MO7) OR 
	               ((stateOut(4) OR stateOut(7) OR stateOut(8)) AND NOT SO AND NOT MO7);
	
	loadMA  <= stateOut(0);
	loadEA  <= stateOut(0);
	loadSA  <= stateOut(0);
	loadMB  <= stateOut(0);
	loadEB  <= stateOut(0);
	loadSB  <= stateOut(0);
	incEB   <= stateOut(1);
	shiftMB <= stateOut(1);
	incEA   <= stateOut(2);
	shiftMA <= stateOut(2);
	loadEO  <= stateOut(3);
	SMUX    <= stateOut(4) OR stateOut(6);
	loadSO  <= stateOut(4) OR stateOut(5) OR stateOut(6);
	loadMO  <= stateOut(4) OR stateOut(7) OR stateOut(8) OR stateOut(9);
	invB    <= stateOut(7);
	invA    <= stateOut(8);
	incEO   <= stateOut(10);
	shiftMO <= stateOut(10);
	invMO   <= stateOut(9);
	
END rtl;
