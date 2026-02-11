library ieee;
use ieee.std_logic_1164.all;

entity or8Bit is
	port (
		a, b: in std_logic_vector(7 downto 0);
		q: out std_logic_vector(7 downto 0)
	);
end or8Bit;

architecture or8BitArch of or8Bit is

begin
	q <= a or b;
end or8BitArch;
