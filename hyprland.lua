hl.config({
  debug = {
    disable_logs = false,
  },
  render = {
    new_render_scheduling = true
  },
  misc = {
    -- disable_hyprland_logo = true,
    -- background_color = "#302c3f",
  }
})

require("bindings")
require("looknfeel")
require("input")
require("autostart")
require("monitors.init")
