<div align="center">

<h1>pdksky130</h1>

<a href="https://github.com/OpenXiRang/xrspec"><img alt="spec" src="https://img.shields.io/badge/spec-v2.0.0-4C6A92?style=flat-square"></a>
<img alt="kind" src="https://img.shields.io/badge/kind-target-5E81AC?style=flat-square">
<a href="LICENSE-MIT"><img alt="MIT" src="https://img.shields.io/badge/MIT-5E81AC?style=flat-square"></a>
<a href="LICENSE-APACHE"><img alt="Apache-2.0" src="https://img.shields.io/badge/Apache--2.0-6D8CB5?style=flat-square"></a>
<a href="LICENSE-MULAN"><img alt="MulanPSL-2.0" src="https://img.shields.io/badge/MulanPSL--2.0-8FC6D6?style=flat-square"></a>

<sub>Sky130HD + OpenRAM TechABI socket provider and 130nm PriceABI calibration package.</sub>

</div>

<hr>

### Capabilities

`provides`: `tech.sram`, `tech.pad`, `tech.clk`, `tech.pwr`, `tech.flow`, `tech.analog.stdcell_synth`.

### PriceABI Calibration

- **Entries**: `122/122` measured packages (`price/pdksky130.yaml`, `sky130_fd_sc_hd__tt_025C_1v80.lib` + Yosys + OpenSTA `50 MHz`, `sta: true`, including `ipsec/pqc` at `81.63 MHz`).

### Physical Signoff

- `pnr/gpio` (`mkGpioWrap_16`): OpenROAD RTL-to-GDSII (`1,471,252` B, `180.0 x 180.0 um`), foundry `sky130hd_drc.py` `0` violations, foundry `sky130hd_lvs.py` `Netlists match`.
- `pnr/{picorv32,rvcore,soc_mcu}`: full OpenROAD RTL-to-GDSII signoff (`mkSocMcu` `177,776,516` B, `2800.0 x 2800.0 um`, `0` DRC, `WNS=0.0 ns`, `TNS=0.0 ns`, worst slack `+2.28 ns`).
- `designs/{soc_mcu,soc_thesis}` & 6-view native AMS macros (`bgr`, `por`, `comp`, `sar_cdac`, `rdac`) & synthesizable AMS (`ngspice` BSIM4 + KLayout/Magic LVS): verified in `asic-mcmm-signoff`.

### Usage

```console
$ ran lint pdksky130
$ ran test pdksky130
$ ran build <target> --target pdksky130
```

<hr>

### License

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
