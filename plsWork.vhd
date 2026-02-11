library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity pad7to8 is
    Port ( 
        input7  : in  STD_LOGIC_VECTOR(6 downto 0);
        output8 : out STD_LOGIC_VECTOR(7 downto 0)
    );
end pad7to8;

architecture Structural of pad7to8 is
begin
    -- Structural wire assignments (no behavioral logic)
    output8(7) <= '0';              -- MSB tied to ground
    output8(6 downto 0) <= input7;  -- Pass through lower 7 bits
end Structural;