library verilog;
use verilog.vl_types.all;
entity Adder_pipeline is
    port(
        OUTPUT          : out    vl_logic_vector(11 downto 0);
        Cin             : in     vl_logic;
        A               : in     vl_logic_vector(11 downto 0);
        B               : in     vl_logic_vector(11 downto 0);
        CLK             : in     vl_logic
    );
end Adder_pipeline;
