local inspect = require("util.inspect")
local hyprctl = require("util.hyprctl")

-- A small helper to force journalctl logging
local function log(text, tag)
  tag = tag or "HYPR-LUA"
  -- Pipe the multi-line string straight into the system logger
  os.execute(string.format("logger -t '%s' <<'EOF'\n%s\nEOF", tag, text))
end

log("\n\n\n\n\n")

local configs = require("monitors.config")

local M = {}

local chooseconfig = function(mons)
  local c = { config = nil, score = 0 }
  local scoring = {}
  for confi, config in ipairs(configs) do
    local sc = 0
    for moni, mon in ipairs(config.configs) do
      local found = false
      for _, monitor in ipairs(mons) do
        local val = monitor[mon.identifier.key]
        if val and string.match(val, mon.identifier.value) then
          log("Monitor " .. monitor.name .. " matches config " .. mon.name)
          found = true
          configs[confi].configs[moni].output = monitor.name
        end
      end
      if found then
        sc = sc + 1
      else
        if not mon.optional then
          sc = sc - 1
        end
      end
    end
    table.insert(scoring, { config = config.name, score = sc })
    if sc > c.score then
      c = {
        config = config,
        score = sc
      }
    end
  end
  log("Scoring: " .. inspect(scoring))
  return c
end

local try_updatemonitors = function(attempt)
  attempt = attempt or 1

  local mons, err = hyprctl.get_monitors_data()
  if not mons then
    if attempt < 20 then
      log("Monitor data not ready (attempt " .. attempt .. "), retrying...")
      hl.timer(function()
        try_updatemonitors(attempt + 1)
      end, { type = "oneshot", timeout = 100 })
      return
    end
    log("Failed to get monitors after 20 attempts: " .. err)
    pending = false
    return
  end

  local c = chooseconfig(mons)
  log("Using config: " .. inspect(c))
  if c.config then
    for _, config in ipairs(c.config.configs) do
      hl.monitor({
        output = config.output,
        mode = config.mode,
        position = config.pos,
        scale = config.scale,
        disabled = config.disabled,
      })
      if config.workspaces then
        for _, workspace in ipairs(config.workspaces) do
          hl.dispatch(hl.dsp.workspace.move({ workspace = workspace, monitor = config.output }))
          hl.workspace_rule({
            workspace = workspace,
            monitor = config.output,
          })
        end
      end
    end
  end
  pending = false
end

local pending = false
M.runupdates = function()
  if pending then return end
  pending = true
  hyprctl.pull_monitors_data()
  hl.timer(function()
    try_updatemonitors(1)
  end, { type = "oneshot", timeout = 100 })
end

return M
