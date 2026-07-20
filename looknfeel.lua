hl.config({
  general = {
    gaps_in = 2,
    gaps_out = 0,
    border_size = 1
  }
})

hl.curve("zion", { type = "bezier", points = { { 0.09, 0.57 }, { 0.49, 0.9 } } })
hl.animation({ leaf = "workspaces", enabled = true, speed = 1, bezier = "zion", style = "slide" })
hl.animation({ leaf = "windows", enabled = true, speed = 1, bezier = "default" })
