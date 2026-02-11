library verilog;
use verilog.vl_types.all;
entity Lab1_vlg_sample_tst is
    port(
        ExponentA       : in     vl_logic_vector(6 downto 0);
        ExponentB       : in     vl_logic_vector(6 downto 0);
        GClock          : in     vl_logic;
        GReset          : in     vl_logic;
        MantissaA       : in     vl_logic_vector(7 downto 0);
        MantissaB       : in     vl_logic_vector(7 downto 0);
        SignA           : in     vl_logic;
        SignB           : in     vl_logic;
        sampler_tx      : out    vl_logic
    );
end Lab1_vlg_sample_tst;
