* pdksky130_por transistor-level power-on reset (zero behavioral E-sources)
.subckt pdksky130_por thr_0 thr_1 rst_n pok VDD VSS
X_rt0_pin thr_0 VSS res_high_po rval=100k
X_rt1_pin thr_1 VSS res_high_po rval=100k
X_rtop VDD n_div res_high_po rval=30k
X_rbot n_div VSS res_high_po rval=15k
X_rtr0 n_div n_t0 res_high_po rval=15k
M_tr0 n_t0 thr_0 VSS VSS nfet_01v8 w=4u l=0.5u
X_rtr1 n_div n_t1 res_high_po rval=30k
M_tr1 n_t1 thr_1 VSS VSS nfet_01v8 w=4u l=0.5u
* Threshold-sensing skewed CMOS inverter (trips when n_div > Vth_n ~ 0.45V -> VDD > 1.35V)
M_i1p n1 n_div VDD VDD pfet_01v8 w=0.5u l=2u
M_i1n n1 n_div VSS VSS nfet_01v8 w=16u l=0.5u
M_i2p rst_n n1 VDD VDD pfet_01v8 w=6u l=0.5u
M_i2n rst_n n1 VSS VSS nfet_01v8 w=3u l=0.5u
M_i3p pok_b rst_n VDD VDD pfet_01v8 w=2u l=0.5u
M_i3n pok_b rst_n VSS VSS nfet_01v8 w=1u l=0.5u
M_i4p pok pok_b VDD VDD pfet_01v8 w=6u l=0.5u
M_i4n pok pok_b VSS VSS nfet_01v8 w=3u l=0.5u
.ends pdksky130_por
