hl.config({
  input = {
    kb_layout = "us",
    kb_options = "compose:caps",
    follow_mouse = 1,

    repeat_rate = 40,
    repeat_delay = 600,

    -- Start with numlock on by default
    numlock_by_default = true,

    -- Increase sensitivity for mouse/trackpad (default: 0)
    -- sensitivity = 0.35

    touchpad = {
      -- Use natural (inverse) scrolling
      -- natural_scroll = true

      -- Use two-finger clicks for right-click instead of lower-right corner
      -- clickfinger_behavior = true

      -- Control the speed of your scrolling
      scroll_factor = 0.4,

      -- Left-click-and-drag with three fingers
      -- drag_3fg = 1
    },
  }
})
