local mons = require("monitors.init")

hl.on("monitor.added", function()
  mons.runupdates()
end)

hl.on("monitor.removed", function()
  mons.runupdates()
end)

hl.on("config.reloaded", function()
  mons.runupdates()
end)
