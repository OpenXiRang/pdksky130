# sky130hd MPW 交付包

本目录交付 `OpenXiRang/pdksky130` 的统一 `designs/soc_mcu/` MPW / `mpc-frame` 兼容包。

- 顶层：`rtl/SocMcuMpw.sv`、`rtl/FrameSocMcuMpw.sv`（66 位载荷，复位全释放）
- 焊盘环：`padring/soc_mcu_padring.{sv,def}`（`sky130_ef_io__gpiov2_pad_wrapped`，四边电源配比符合 `XR-PAD-001`）
- 约束：`constraints/soc_mcu.sdc`、`constraints/soc_mcu.upf`（`XR-PWR-001`）
- 验证：`tests/SocMcuMpwTb.sv`、`tests/FrameSocMcuMpwTb.sv`
- 签核回执：`signoff_receipt.yaml`
