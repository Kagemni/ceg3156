library verilog;
use verilog.vl_types.all;
entity Lab1 is
    port(
        SignOut         : out    vl_logic;
        Overflow        : out    vl_logic;
        ExponentOut     : out    vl_logic_vector(6 downto 0);
        GReset          : in     vl_logic;
        SignA           : in     vl_logic;
        GClock          : in     vl_logic;
        SignB           : in     vl_logic;
        MantissaA       : in     vl_logic_vector(7 downto 0);
        MantissaB       : in     vl_logic_vector(7 downto 0);
        ExponentA       : in     vl_logic_vector(6 downto 0);
        MantissaOut     : out    vl_logic_vector(7 downto 0);
        ExponentB       : in     vl_logic_vector(6 downto 0)
    );
end Lab1;
