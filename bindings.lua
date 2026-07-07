hl.bind("SUPER + SHIFT + P", function()
  require("monitors").runupdates()
end, { description = "Update monitors" })



hl.bind("SUPER + R", hl.dsp.exec_cmd("omarchy-launch-walker"), { description = "Launch apps" })
hl.bind("SUPER + ALT + RETURN",
  hl.dsp.exec_cmd("uwsm-app -- xdg-terminal-exec --dir=\"$(omarchy-cmd-terminal-cwd)\" tmux new"),
  { description = "Tmux" }
)
hl.bind("SUPER + RETURN",
  hl.dsp.exec_cmd("uwsm-app -- xdg-terminal-exec --dir=\"$(omarchy-cmd-terminal-cwd)\""),
  { description = "Terminal" }
)
hl.bind("SUPER + SHIFT + F",
  hl.dsp.exec_cmd("uwsm-app -- nautilus --new-window"),
  { description = "File manager" }
)
hl.bind("SUPER + ALT + SHIFT + F",
  hl.dsp.exec_cmd("uwsm-app -- nautilus --new-window \"$(omarchy-cmd-terminal-cwd)\""),
  { description = "File manager (cwd)" }
)
hl.bind("SUPER + SHIFT + B",
  hl.dsp.exec_cmd("omarchy-launch-browser"),
  { description = "Browser" }
)
hl.bind("SUPER + SHIFT + M",
  hl.dsp.exec_cmd("omarchy-launch-or-focus spotify"),
  { description = "Music" }
)
hl.bind("SUPER + SHIFT + N",
  hl.dsp.exec_cmd("qs -c jimallen ipc call workspaceBar editCurrentWorkspace"),
  { description = "Rename workspace" }
)
hl.bind("SUPER + SHIFT + T",
  hl.dsp.exec_cmd("omarchy-launch-tui btop"),
  { description = "Activity" }
)
hl.bind("SUPER + ALT + D",
  hl.dsp.exec_cmd("omarchy-launch-tui lazydocker"),
  { description = "Docker" }
)
hl.bind("SUPER + SHIFT + O",
  hl.dsp.exec_cmd("omarchy-launch-or-focus ^obsidian$ \"uwsm-app -- obsidian -disable-gpu --enable-wayland-ime\""),
  { description = "Obsidian" }
)
hl.bind("SUPER + SHIFT + W",
  hl.dsp.exec_cmd("uwsm-app -- typora --enable-wayland-ime"),
  { description = "Typora" }
)
hl.bind("SUPER + SHIFT + SLASH",
  hl.dsp.exec_cmd("uswm-app -- 1password"),
  { description = "Passwords" }
)

hl.bind("SUPER + SHIFT + A",
  hl.dsp.exec_cmd("omarchy-launch-webapp \"https://gemini.google.com\""),
  { description = "Google Gemini" }
)
hl.bind("SUPER + SHIFT + C",
  hl.dsp.exec_cmd("omarchy-launch-webapp \"https://calendar.google.com\""),
  { description = "Calendar" }
)
hl.bind("SUPER + SHIFT + E",
  hl.dsp.exec_cmd("omarchy-launch-webapp \"https://gmail.com\""),
  { description = "Email" }
)
hl.bind("SUPER + SHIFT + SLASH",
  hl.dsp.exec_cmd(""),
  { description = "Passwords" }
)
hl.bind("SUPER + SHIFT + G",
  hl.dsp.exec_cmd("omarchy-launch-or-focus-webapp \"Google Messages\" \"https://messages.google.com/web/conversations\""),
  { description = "Google Messages" }
)
hl.bind("SUPER + SHIFT + SLASH",
  hl.dsp.exec_cmd(""),
  { description = "Passwords" }
)
hl.bind("SUPER + CTRL + A",
  hl.dsp.exec_cmd("omarchy-launch-audio"),
  { description = "Passwords" }
)


-- unbind = SUPER ALT, SPACE
-- unbind = SUPER SHIFT, S
hl.bind("SUPER + SHIFT + S",
  hl.dsp.exec_cmd("omarchy-menu"),
  { description = "Omarchy menu" }
)
hl.bind("SUPER + CTRL + C", function()
    hl.dispatch(hl.dsp.window.center())
  end,
  { description = "Center window" }
)

-- unbind = SUPER, LEFT
-- unbind = SUPER, RIGHT
-- unbind = SUPER, UP
-- unbind = SUPER, DOWN
-- unbind = SUPER, H
-- unbind = SUPER, L
-- unbind = SUPER, K
-- unbind = SUPER, J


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

hl.bind("SUPER + ALT + K", function()
    hl.exec_cmd("omarchy-menu-keybindings")
  end,
  { description = "Show key bindings" }
)
-- unbind = SUPER, code:20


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


hl.bind("CTRL + ALT + L",
  hl.dsp.exec_cmd("omarchy-system-lock"),
  { description = "Lock screen" }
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


hl.bind("SUPER + SHIFT + D", function()
    hl.exec_cmd("voxtype record toggle")
  end,
  { description = "Toggle dictation" }
)

hl.bind("SUPER + ALT + S", function()
    hl.exec_cmd("omarchy-toggle-screensaver")
  end,
  { description = "Toggle screensaver" }
)

hl.bind("XF86PowerOff", function()
    hl.exec_cmd("omarchy-menu system")
  end,
  { description = "Power menu" })

hl.bind("switch:Lid Switch", function()
  hl.exec_cmd("/home/zion/.config/hypr/scripts/lid_switch.sh")
end, { locked = true })

hl.bind("SUPER + ALT + N", function()
  hl.exec_cmd("swaync-client -t -sw")
end, { description = "Show notifications", group = "omarchy" })

hl.bind("SUPER + ALT + R", function()
  hl.exec_cmd("hyprctl reload")
end, { description = "Reload Hyprland", group = "hyprland" })
