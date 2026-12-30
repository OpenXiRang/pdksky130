* pdksky130_bgr native-device netlist
.subckt pdksky130_bgr en trim_0 trim_1 trim_2 trim_3 vref vptat ok VDD VSS
Q1 VSS VSS ne1 pnp_05v5 1
Q2 VSS VSS ne2 pnp_05v5 8
M1 vref en VDD VDD pfet_01v8 w=2u l=0.5u
R1 vref vptat 12k
R2 vptat VSS 12k
.ends pdksky130_bgr
