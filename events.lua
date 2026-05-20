local mon = require("monitors")

hl.on("monitor.added", function()
  mon.runupdates()
end)

hl.on("monitor.removed", function()
  mon.runupdates()
end)

hl.on("config.reloaded", function()
  mon.runupdates()
  hl.timer(function()
    hl.exec_cmd("omarchy-restart-waybar")
  end, { type = "oneshot", timeout = 200 })
end)
