* Open Sky130-style 130nm BSIM4 v4.8.2 + MIM + PolyRes + PNP characterization card
.model nfet_01v8 nmos level=54 version=4.8.2
+ toxe=4.1e-9 vth0=0.45 u0=0.036 vsat=1.2e5 rdsw=220
.model pfet_01v8 pmos level=54 version=4.8.2
+ toxe=4.2e-9 vth0=-0.48 u0=0.014 vsat=1.0e5 rdsw=380
.model pnp_05v5 pnp is=1.5e-17 bf=120 vaf=60 rb=80 rc=25
.subckt cap_mim_m3_1 top bot w=10u l=10u
C1 top bot {w*l*2e-3}
.ends cap_mim_m3_1
.subckt res_high_po a b rval=10k
R1 a b {rval}
.ends res_high_po
