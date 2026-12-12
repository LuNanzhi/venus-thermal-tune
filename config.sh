# ===== Venus Thermal Tune 配置 =====
# ENABLED: 1=启用 0=停用
ENABLED=1

# MAX_TEMP: 低于此温度(摄氏度)时强制 thermal-level 0(最大电流)
# 达到/超过该温度后，模块停手，交给系统 HAL 正常限流
# 建议 40-44。设置过高(>48)会有电池鼓包/起火风险
MAX_TEMP=42

# FORCE_LEVEL: 低于 MAX_TEMP 时写入的档位(0=最大电流，数字越大越保守)
FORCE_LEVEL=0

# 轮询间隔(秒)，最小 1
INTERVAL=1
