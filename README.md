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

`provides`: `tech.sram`, `tech.pad`, `tech.clk`, `tech.pwr`, `tech.flow`.

### PriceABI Calibration

- **Entries**: `109` packages measured (`sky130_fd_sc_hd__tt_025C_1v80.lib` + Yosys + OpenSTA `50 MHz`).
- **Scope**: `109/109` `sta: true` (`WNS`/`TNS`/`slack_ns`/`fmax_mhz` all measured).

### Usage

```console
$ ran lint pdksky130
$ ran test pdksky130
$ ran build <target> --target pdksky130
```

<hr>

### License

Licensed under [MIT](LICENSE-MIT), [Apache-2.0](LICENSE-APACHE), or [MulanPSL-2.0](LICENSE-MULAN).
- OpenSTA (`50 MHz`): `109/109` entries measured (`sta: true`, WNS/TNS/Fmax); OpenROAD RTL-to-GDSII `mkGpioWrap_16` verified (`1471252` B, `180.0x180.0` um, sha256 `fc297978358f`).

- Full RTL-to-GDSII PnR receipts (`pnr/gpio/`, `pnr/picorv32/`, `pnr/rvcore/`, `pnr/soc_mcu/` — `mkSocMcu` full SoC `177776516` B, `2800.0x2800.0` um, 0 DRC, WNS/TNS `0.0` ns, slack `2.28` ns).

## KLayout DRC/LVS 签核

- `pnr/gpio` (`mkGpioWrap_16`)：Foundry `sky130hd_drc.py` **0 违规**，Foundry `sky130hd_lvs.py` **LVS 通过**（`Netlists match`）。
