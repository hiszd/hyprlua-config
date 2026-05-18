hl.config({
  debug = {
    disable_logs = false,
  },
  render = {
    new_render_scheduling = true
  },
})

require("bindings")
require("looknfeel")
require("input")
require("autostart")
require("monitors")
