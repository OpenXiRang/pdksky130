* pdksky130_comp native-device netlist
.subckt pdksky130_comp vin_p vin_n clk hyst_0 hyst_1 dout VDD VSS
M1 n1 vin_p tail VSS nfet_01v8 w=4u l=0.35u
M2 n2 vin_n tail VSS nfet_01v8 w=4u l=0.35u
M3 tail clk VSS VSS nfet_01v8 w=6u l=0.35u
M4 dout n1 VDD VDD pfet_01v8 w=2u l=0.35u
.ends pdksky130_comp
