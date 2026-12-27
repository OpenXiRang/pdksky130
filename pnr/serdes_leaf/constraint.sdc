create_clock -name CLK -period 20.0 [get_ports CLK]
set non_clk [all_inputs -no_clocks]
set_input_delay 4.0 -clock CLK $non_clk
set_output_delay 4.0 -clock CLK [all_outputs]
