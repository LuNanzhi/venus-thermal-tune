#!/system/bin/sh
# Venus Thermal Tune - service.sh (root)
MODDIR=${0%/*}
[ -f "$MODDIR/config.sh" ] && . "$MODDIR/config.sh"
[ "${ENABLED:-0}" = "1" ] || exit 0

LIMIT=/sys/class/power_supply/battery/charge_control_limit
TEMP=/sys/class/power_supply/battery/temp
LOG="$MODDIR/thermal-tune.log"
PIDF="$MODDIR/service.pid"

echo $$ > "$PIDF"
log() { echo "$(date '+%m-%d %H:%M:%S') $*" >> "$LOG"; }

[ -w "$LIMIT" ] || { log "charge_control_limit not writable, abort"; exit 0; }
log "start: MAX_TEMP=${MAX_TEMP:-42} FORCE_LEVEL=${FORCE_LEVEL:-0} INTERVAL=${INTERVAL:-1}"
last=999
while true; do
  t=$(cat "$TEMP" 2>/dev/null)
  if [ -n "$t" ]; then
    tc=$((t / 10))
    if [ "$tc" -lt "${MAX_TEMP:-42}" ]; then
      cur=$(cat "$LIMIT" 2>/dev/null)
      if [ -n "$cur" ] && [ "$cur" -gt "${FORCE_LEVEL:-0}" ] 2>/dev/null; then
        echo "${FORCE_LEVEL:-0}" > "$LIMIT"
        log "temp=${tc}C hal_level=$cur -> forced ${FORCE_LEVEL:-0}"
      fi
    else
      [ "$last" -lt "${MAX_TEMP:-42}" ] && log "temp=${tc}C >= ${MAX_TEMP}C, hand control back to HAL"
    fi
    last=$tc
  fi
  sleep "${INTERVAL:-1}"
done
