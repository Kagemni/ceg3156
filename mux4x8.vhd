library ieee;
use ieee.std_logic_1164.all;

entity mux4x8 is
	port (
		input0, input1, input2, input3: in std_logic_vector(7 downto 0);
		s: in std_logic_vector(1 downto 0);
		q: out std_logic_vector(7 downto 0)
	);
end mux4x8;

architecture mux4x8Arch of mux4x8 is
begin
	q <= input0 when s = "00" else
		input1 when s = "01" else
		input2 when s = "02" else
		input3;
end mux4x8Arch;
