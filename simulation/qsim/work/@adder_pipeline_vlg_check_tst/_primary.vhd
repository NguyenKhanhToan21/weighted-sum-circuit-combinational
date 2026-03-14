library verilog;
use verilog.vl_types.all;
entity Adder_pipeline_vlg_check_tst is
    port(
        OUTPUT          : in     vl_logic_vector(11 downto 0);
        sampler_rx      : in     vl_logic
    );
end Adder_pipeline_vlg_check_tst;
