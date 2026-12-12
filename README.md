# Venus Thermal Tune (KSU/Magisk 模块)

## 作用
电池温度低于 `MAX_TEMP` 时，把 `charge_control_limit` 强制拉回 `FORCE_LEVEL`（0 = 最大电流），
弱化系统 HAL 触发的过热限流。达到阈值后停手，交回系统。

## 安装
TWRP 刷入 zip，或在 FinaSU/Magisk 管理器里安装模块，重启。

## 配置
编辑 `/data/adb/modules/thermal-tune/config.sh` 后重启，或直接改后 `su -c 'kill $(cat /data/local/tmp/thermal-tune.pid)'` 前先看日志。

## 日志
`/data/local/tmp/thermal-tune.log`

## ⚠️ 风险
- 高温大电流充电会加速电池老化、可能鼓包甚至起火。
- 建议 `MAX_TEMP` 不超过 44。
- 充电 IC 硬件保护（~55°C）仍会介入，模块无法绕过。
- 模块只是和 HAL 抢 sysfs，HAL 若直接走 PMIC 通道则无效。
