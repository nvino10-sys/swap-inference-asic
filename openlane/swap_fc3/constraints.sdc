create_clock [get_ports clk] -name clk -period 100.0
set_input_delay  10.0 -clock clk [get_ports {in*}]
set_output_delay 10.0 -clock clk [get_ports {out*}]
