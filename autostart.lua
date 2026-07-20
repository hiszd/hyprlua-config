hl.on("hyprland.start", function()
  hl.exec_cmd(
    "swaync"
  )
  hl.exec_cmd(
    "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP HYPRLAND_INSTANCE_SIGNATURE"
  )
  hl.exec_cmd(
    "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP"
  )
  hl.timer(function()
    require("monitors").runupdates()
    hl.exec_cmd(
      "uwsm-app -- quickshell -c ~/.config/quickshell/jimallen"
    )
  end, { type = "oneshot", timeout = 1000 })
end)
