local mon = require("monitors")

hl.on("monitor.added", function()
  mon.runupdates()
end)

hl.on("monitor.removed", function()
  mon.runupdates()
end)

hl.on("config.reloaded", function()
  mon.runupdates()
  hl.exec_cmd(
    "quickshell kill -c ~/.config/quickshell/jimallen"
  )
  hl.exec_cmd(
    "uwsm-app -- quickshell -c ~/.config/quickshell/jimallen"
  )
  hl.exec_cmd("/home/zion/.config/hypr/scripts/lid_switch.sh")
end)
