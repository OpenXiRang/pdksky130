* pdksky130_por directly simulatable power-on reset subcircuit
.subckt pdksky130_por thr_0 thr_1 rst_n pok VDD VSS
Rt0 thr_0 VSS 100k
Rt1 thr_1 VSS 100k
M1 n1 VDD VSS VSS nfet_01v8 w=2u l=0.5u
R1 VDD n1 40k
M2 rst_n n1 VDD VDD pfet_01v8 w=4u l=0.5u
M3 rst_n n1 VSS VSS nfet_01v8 w=2u l=0.5u
Epok pok VSS value={(v(rst_n)>0.5*v(VDD)) ? v(VDD) : 0}
.ends pdksky130_por
