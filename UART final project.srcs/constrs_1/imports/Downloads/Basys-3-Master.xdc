## CLOCK
set_property PACKAGE_PIN W5 [get_ports clk]
set_property IOSTANDARD LVCMOS33 [get_ports clk]
create_clock -period 10.000 [get_ports clk]

## RESET - BTNC
set_property PACKAGE_PIN U18 [get_ports rst]
set_property IOSTANDARD LVCMOS33 [get_ports rst]

## WRITE ENABLE - BTNR
set_property PACKAGE_PIN T17 [get_ports wr_en]
set_property IOSTANDARD LVCMOS33 [get_ports wr_en]

## READY CLEAR - BTNL
set_property PACKAGE_PIN W19 [get_ports rdy_clr]
set_property IOSTANDARD LVCMOS33 [get_ports rdy_clr]

## INPUT DATA - SW0 TO SW7
set_property PACKAGE_PIN V17 [get_ports {data_in[0]}]
set_property PACKAGE_PIN V16 [get_ports {data_in[1]}]
set_property PACKAGE_PIN W16 [get_ports {data_in[2]}]
set_property PACKAGE_PIN W17 [get_ports {data_in[3]}]
set_property PACKAGE_PIN W15 [get_ports {data_in[4]}]
set_property PACKAGE_PIN V15 [get_ports {data_in[5]}]
set_property PACKAGE_PIN W14 [get_ports {data_in[6]}]
set_property PACKAGE_PIN W13 [get_ports {data_in[7]}]

set_property IOSTANDARD LVCMOS33 [get_ports {data_in[*]}]

## OUTPUT DATA - LD0 TO LD7
set_property PACKAGE_PIN U16 [get_ports {led[0]}]
set_property PACKAGE_PIN E19 [get_ports {led[1]}]
set_property PACKAGE_PIN U19 [get_ports {led[2]}]
set_property PACKAGE_PIN V19 [get_ports {led[3]}]
set_property PACKAGE_PIN W18 [get_ports {led[4]}]
set_property PACKAGE_PIN U15 [get_ports {led[5]}]
set_property PACKAGE_PIN U14 [get_ports {led[6]}]
set_property PACKAGE_PIN V14 [get_ports {led[7]}]

set_property IOSTANDARD LVCMOS33 [get_ports {led[*]}]

## STATUS LEDS
set_property PACKAGE_PIN V13 [get_ports rdy]
set_property IOSTANDARD LVCMOS33 [get_ports rdy]

set_property PACKAGE_PIN V3 [get_ports busy]
set_property IOSTANDARD LVCMOS33 [get_ports busy]