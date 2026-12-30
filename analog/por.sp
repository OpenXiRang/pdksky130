* pdksky130_por native-device netlist
.subckt pdksky130_por thr_0 thr_1 rst_n pok VDD VSS
M1 n1 VDD VSS VSS nfet_01v8 w=2u l=0.5u
R1 VDD n1 40k
M2 rst_n n1 VDD VDD pfet_01v8 w=4u l=0.5u
M3 rst_n n1 VSS VSS nfet_01v8 w=2u l=0.5u
M4 pok rst_n VSS VSS nfet_01v8 w=1u l=0.5u
.ends pdksky130_por
