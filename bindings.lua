hl.bind("SUPER + CTRL + C", function()
    hl.dispatch(hl.dsp.window.center())
  end,
  { description = "Center window" }
)

hl.bind("SUPER + H", function()
    hl.dispatch(hl.dsp.focus({ direction = "left" }))
  end,
  { description = "Move window focus left" }
)
hl.bind("SUPER + L", function()
    hl.dispatch(hl.dsp.focus({ direction = "right" }))
  end,
  { description = "Move window focus right" }
)
hl.bind("SUPER + K", function()
    hl.dispatch(hl.dsp.focus({ direction = "up" }))
  end,
  { description = "Move window focus up" }
)
hl.bind("SUPER + J", function()
    hl.dispatch(hl.dsp.focus({ direction = "down" }))
  end,
  { description = "Move window focus down" }
)
hl.bind("SUPER + SHIFT + H", function()
    hl.dispatch(hl.dsp.window.move({ direction = "left" }))
  end,
  { description = "Move window left" }
)
hl.bind("SUPER + SHIFT + L", function()
    hl.dispatch(hl.dsp.window.move({ direction = "right" }))
  end,
  { description = "Move window right" }
)
hl.bind("SUPER + SHIFT + K", function()
    hl.dispatch(hl.dsp.window.move({ direction = "up" }))
  end,
  { description = "Move window up" }
)
hl.bind("SUPER + SHIFT + J", function()
    hl.dispatch(hl.dsp.window.move({ direction = "down" }))
  end,
  { description = "Move window down" }
)
hl.bind("SUPER + SHIFT + LEFT", function()
    local monitor = hl.get_monitor("-1")
    if monitor then
      local workspace = hl.get_workspace("m[" .. monitor.id .. "]")
      hl.dispatch(hl.dsp.workspace.move({ workspace = workspace and workspace.id, monitor = monitor.id }))
    end
  end,
  { description = "Move current workspace to monitor left" }
)
hl.bind("SUPER + SHIFT + RIGHT", function()
    local monitor = hl.get_monitor("+1")
    if monitor then
      local workspace = hl.get_workspace("m[" .. monitor.id .. "]")
      hl.dispatch(hl.dsp.workspace.move({ workspace = workspace and workspace.id, monitor = monitor.id }))
    end
  end,
  { description = "Move current workspace to monitor right" }
)



hl.bind("SUPER +  code:10", function()
    hl.dispatch(hl.dsp.focus({ workspace = 1 }))
  end,
  { description = "Switch to workspace 1" }
)
hl.bind("SUPER +  code:11", function()
    hl.dispatch(hl.dsp.focus({ workspace = 2 }))
  end,
  { description = "Switch to workspace 2" }
)
hl.bind("SUPER +  code:12", function()
    hl.dispatch(hl.dsp.focus({ workspace = 3 }))
  end,
  { description = "Switch to workspace 3" }
)
hl.bind("SUPER +  code:13", function()
    hl.dispatch(hl.dsp.focus({ workspace = 4 }))
  end,
  { description = "Switch to workspace 4" }
)
hl.bind("SUPER +  code:14", function()
    hl.dispatch(hl.dsp.focus({ workspace = 5 }))
  end,
  { description = "Switch to workspace 5" }
)
hl.bind("SUPER +  code:15", function()
    hl.dispatch(hl.dsp.focus({ workspace = 6 }))
  end,
  { description = "Switch to workspace 6" }
)
hl.bind("SUPER +  code:16", function()
    hl.dispatch(hl.dsp.focus({ workspace = 7 }))
  end,
  { description = "Switch to workspace 7" }
)
hl.bind("SUPER +  code:17", function()
    hl.dispatch(hl.dsp.focus({ workspace = 8 }))
  end,
  { description = "Switch to workspace 8" }
)
hl.bind("SUPER +  code:18", function()
    hl.dispatch(hl.dsp.focus({ workspace = 9 }))
  end,
  { description = "Switch to workspace 9" }
)
hl.bind("SUPER +  code:19", function()
    hl.dispatch(hl.dsp.focus({ workspace = 10 }))
  end,
  { description = "Switch to workspace 10" }
)
hl.bind("SUPER + code:20", function()
    hl.dispatch(hl.dsp.workspace.toggle_special("special"))
  end,
  { description = "Switch to special workspace" }
)


-- unbind = SUPER SHIFT, code:10
-- unbind = SUPER SHIFT, code:11
-- unbind = SUPER SHIFT, code:12
-- unbind = SUPER SHIFT, code:13
-- unbind = SUPER SHIFT, code:14
-- unbind = SUPER SHIFT, code:15
-- unbind = SUPER SHIFT, code:16
-- unbind = SUPER SHIFT, code:17
-- unbind = SUPER SHIFT, code:18
-- unbind = SUPER SHIFT, code:19
-- unbind = SUPER SHIFT, code:20


-- TODO: Consider making this a sub-map instead of within the main map
hl.bind("SUPER + SHIFT + code:10", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 1, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:11", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 2, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:12", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 3, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:13", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 4, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:14", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 5, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:15", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 6, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:16", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 7, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:17", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 8, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:18", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 9, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:19", function()
    hl.dispatch(hl.dsp.window.move({ workspace = 10, follow = false }))
  end,
  { description = "Switch to special workspace" }
)
hl.bind("SUPER + SHIFT + code:20", function()
    hl.dispatch(hl.dsp.window.move({ workspace = "special", follow = false }))
  end,
  { description = "Switch to special workspace" }
)


-- unbind = SUPER, W


hl.bind("SUPER + Q", function()
    local window = hl.get_active_window()
    if window then
      hl.dispatch(hl.dsp.window.close({ window = "address:" .. window.address }))
    end
  end,
  { description = "Close window" }
)


-- TODO: Consider making this a sub-map instead of within the main map
hl.bind("SUPER + TAB", function()
    hl.dispatch(hl.dsp.group.next())
  end,
  { description = "Next window in group" }
)
hl.bind("SUPER + G", function()
    hl.dispatch(hl.dsp.group.toggle())
  end,
  { description = "Toggle group" }
)
