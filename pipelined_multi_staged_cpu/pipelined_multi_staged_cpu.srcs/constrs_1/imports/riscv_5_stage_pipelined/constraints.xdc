
set_property -dict {PACKAGE_PIN E3 IOSTANDARD LVCMOS33} [get_ports clk]

## Clock Definition (125 MHz, 50% Duty Cycle)
create_clock -period 10.000 -name sys_clk_pin -waveform {0.000 6.000} -add [get_ports clk]
set_property -dict {PACKAGE_PIN P17 IOSTANDARD LVCMOS33} [get_ports rst]

### VGA Red
#set_property PACKAGE_PIN A3 [get_ports {VGA_R[0]}]
#set_property PACKAGE_PIN B4 [get_ports {VGA_R[1]}]
#set_property PACKAGE_PIN C5 [get_ports {VGA_R[2]}]
#set_property PACKAGE_PIN A4 [get_ports {VGA_R[3]}]

### VGA Green
#set_property PACKAGE_PIN C6 [get_ports {VGA_G[0]}]
#set_property PACKAGE_PIN A5 [get_ports {VGA_G[1]}]
#set_property PACKAGE_PIN B6 [get_ports {VGA_G[2]}]
#set_property PACKAGE_PIN A6 [get_ports {VGA_G[3]}]

### VGA Blue
#set_property PACKAGE_PIN B7 [get_ports {VGA_B[0]}]
#set_property PACKAGE_PIN C7 [get_ports {VGA_B[1]}]
#set_property PACKAGE_PIN D7 [get_ports {VGA_B[2]}]
#set_property PACKAGE_PIN D8 [get_ports {VGA_B[3]}]

### Sync
#set_property PACKAGE_PIN B11 [get_ports hsync]
#set_property PACKAGE_PIN B12 [get_ports vsync]
#set_property IOSTANDARD LVCMOS33 [get_ports {{VGA_R[*]} {VGA_G[*]} {VGA_B[*]} hsync vsync}]

#set_property -dict {PACKAGE_PIN K1 IOSTANDARD LVCMOS33} [get_ports OV7670_PWDN]
#set_property -dict {PACKAGE_PIN F6 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[0]}]
#set_property -dict {PACKAGE_PIN J2 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[2]}]
#set_property -dict {PACKAGE_PIN G6 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[4]}]
#set_property -dict {PACKAGE_PIN E7 IOSTANDARD LVCMOS33} [get_ports OV7670_RESET]
#set_property -dict {PACKAGE_PIN J3 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[1]}]
#set_property -dict {PACKAGE_PIN J4 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[3]}]
#set_property -dict {PACKAGE_PIN E6 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[5]}]

### Pmod Header JB
#set_property -dict {PACKAGE_PIN H4 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[6]}]
##set_property -dict { PACKAGE_PIN E16   IOSTANDARD LVCMOS33 } [get_ports { ov7670_xclk }]; #IO_L11N_T1_SRCC_15 Sch=jb_n[1]
#set_property -dict {PACKAGE_PIN H1 IOSTANDARD LVCMOS33} [get_ports OV7670_XCLK]
##set_property -dict { PACKAGE_PIN C15   IOSTANDARD LVCMOS33 } [get_ports { ov7670_vsync }]; #IO_L12N_T1_MRCC_15 Sch=jb_n[2]
#set_property -dict {PACKAGE_PIN G1 IOSTANDARD LVCMOS33} [get_ports OV7670_HREF]
##set_property -dict { PACKAGE_PIN J18   IOSTANDARD LVCMOS33 } [get_ports { ov7670_sioc }]; #IO_L23N_T3_FWE_B_15 Sch=jb_n[3]
#set_property -dict {PACKAGE_PIN G3 IOSTANDARD LVCMOS33} [get_ports OV7670_SIOD]
##set_property -dict { PACKAGE_PIN J15   IOSTANDARD LVCMOS33 } [get_ports { ov7670_reset }]; #IO_L24N_T3_

##set_property SLEW FAST [get_ports ov7670_xclk]
### ChipKit Outer Digital Header
#set_property -dict {PACKAGE_PIN H2 IOSTANDARD LVCMOS33} [get_ports {ov7670_data[7]}]
#set_property -dict {PACKAGE_PIN G4 IOSTANDARD LVCMOS33} [get_ports OV7670_PCLK]
#set_property -dict {PACKAGE_PIN G2 IOSTANDARD LVCMOS33} [get_ports OV7670_VSYNC]
#set_property -dict {PACKAGE_PIN F3 IOSTANDARD LVCMOS33} [get_ports OV7670_SIOC]

#set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets OV7670_PCLK_IBUF]
#set_property PULLTYPE PULLUP [get_ports OV7670_SIOC]
#set_property PULLTYPE PULLUP [get_ports OV7670_SIOD]

#set_property -dict {PACKAGE_PIN H17 IOSTANDARD LVCMOS33} [get_ports led]

## 7-Segment Display Segments
set_property -dict {PACKAGE_PIN T10 IOSTANDARD LVCMOS33} [get_ports {seg[0]}]
set_property -dict {PACKAGE_PIN R10 IOSTANDARD LVCMOS33} [get_ports {seg[1]}]
set_property -dict {PACKAGE_PIN K16 IOSTANDARD LVCMOS33} [get_ports {seg[2]}]
set_property -dict {PACKAGE_PIN K13 IOSTANDARD LVCMOS33} [get_ports {seg[3]}]
set_property -dict {PACKAGE_PIN P15 IOSTANDARD LVCMOS33} [get_ports {seg[4]}]
set_property -dict {PACKAGE_PIN T11 IOSTANDARD LVCMOS33} [get_ports {seg[5]}]
set_property -dict {PACKAGE_PIN L18 IOSTANDARD LVCMOS33} [get_ports {seg[6]}]
set_property -dict {PACKAGE_PIN H15 IOSTANDARD LVCMOS33} [get_ports {seg[7]}]

## Anodes
set_property -dict {PACKAGE_PIN J17 IOSTANDARD LVCMOS33} [get_ports {an[0]}]
set_property -dict {PACKAGE_PIN J18 IOSTANDARD LVCMOS33} [get_ports {an[1]}]
set_property -dict {PACKAGE_PIN T9 IOSTANDARD LVCMOS33} [get_ports {an[2]}]
set_property -dict {PACKAGE_PIN J14 IOSTANDARD LVCMOS33} [get_ports {an[3]}]
set_property -dict {PACKAGE_PIN P14 IOSTANDARD LVCMOS33} [get_ports {an[4]}]
set_property -dict {PACKAGE_PIN T14 IOSTANDARD LVCMOS33} [get_ports {an[5]}]
set_property -dict {PACKAGE_PIN K2 IOSTANDARD LVCMOS33} [get_ports {an[6]}]
set_property -dict {PACKAGE_PIN U13 IOSTANDARD LVCMOS33} [get_ports {an[7]}]



#set_load 5.000 [all_outputs]
#set_property LOAD 5 [get_ports {RESULT[0]}]
#set_property LOAD 5 [get_ports {RESULT[10]}]
#set_property LOAD 5 [get_ports {RESULT[11]}]
#set_property LOAD 5 [get_ports {RESULT[12]}]
#set_property LOAD 5 [get_ports {RESULT[13]}]
#set_property LOAD 5 [get_ports {RESULT[14]}]
#set_property LOAD 5 [get_ports {RESULT[15]}]
#set_property LOAD 5 [get_ports {RESULT[16]}]
#set_property LOAD 5 [get_ports {RESULT[17]}]
#set_property LOAD 5 [get_ports {RESULT[18]}]
#set_property LOAD 5 [get_ports {RESULT[19]}]
#set_property LOAD 5 [get_ports {RESULT[1]}]
#set_property LOAD 5 [get_ports {RESULT[20]}]
#set_property LOAD 5 [get_ports {RESULT[21]}]
#set_property LOAD 5 [get_ports {RESULT[22]}]
#set_property LOAD 5 [get_ports {RESULT[23]}]
#set_property LOAD 5 [get_ports {RESULT[24]}]
#set_property LOAD 5 [get_ports {RESULT[25]}]
#set_property LOAD 5 [get_ports {RESULT[26]}]
#set_property LOAD 5 [get_ports {RESULT[27]}]
#set_property LOAD 5 [get_ports {RESULT[28]}]
#set_property LOAD 5 [get_ports {RESULT[29]}]
#set_property LOAD 5 [get_ports {RESULT[2]}]
#set_property LOAD 5 [get_ports {RESULT[30]}]
#set_property LOAD 5 [get_ports {RESULT[31]}]
#set_property LOAD 5 [get_ports {RESULT[3]}]
#set_property LOAD 5 [get_ports {RESULT[4]}]
#set_property LOAD 5 [get_ports {RESULT[5]}]
#set_property LOAD 5 [get_ports {RESULT[6]}]
#set_property LOAD 5 [get_ports {RESULT[7]}]
#set_property LOAD 5 [get_ports {RESULT[8]}]
#set_property LOAD 5 [get_ports {RESULT[9]}]
