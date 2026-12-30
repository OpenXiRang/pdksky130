* pdksky130_sar_cdac 12-bit binary MIM capacitor array + CMOS transmission-gate switch
.subckt pdksky130_sar_cdac vin vref sample_en code_0 code_1 code_2 code_3 code_4 code_5 code_6 code_7 code_8 code_9 code_10 code_11 vdac VDD VSS
X_c0 vdac code_0 cap_mim_m3_1 w=10u l=0.500u
X_c1 vdac code_1 cap_mim_m3_1 w=10u l=1.000u
X_c2 vdac code_2 cap_mim_m3_1 w=10u l=2.000u
X_c3 vdac code_3 cap_mim_m3_1 w=10u l=4.000u
X_c4 vdac code_4 cap_mim_m3_1 w=10u l=8.000u
X_c5 vdac code_5 cap_mim_m3_1 w=10u l=16.000u
X_c6 vdac code_6 cap_mim_m3_1 w=10u l=32.000u
X_c7 vdac code_7 cap_mim_m3_1 w=10u l=64.000u
X_c8 vdac code_8 cap_mim_m3_1 w=10u l=128.000u
X_c9 vdac code_9 cap_mim_m3_1 w=10u l=256.000u
X_c10 vdac code_10 cap_mim_m3_1 w=10u l=512.000u
X_c11 vdac code_11 cap_mim_m3_1 w=10u l=1024.000u
X_cterm vdac VSS cap_mim_m3_1 w=10u l=0.500u
M_seb_p se_b sample_en VDD VDD pfet_01v8 w=2u l=0.35u
M_seb_n se_b sample_en VSS VSS nfet_01v8 w=1u l=0.35u
M_tgn vin sample_en vdac VSS nfet_01v8 w=4u l=0.25u
M_tgp vin se_b vdac VDD pfet_01v8 w=8u l=0.25u
Rleak vdac VSS 100G
X_rvin vin VSS res_high_po rval=100k
X_rvref vref VSS res_high_po rval=100k
X_rse sample_en VSS res_high_po rval=100k
X_rvdd VDD VSS res_high_po rval=100k
.ends pdksky130_sar_cdac
