local inspect = require("util.inspect")
local hyprctl = require("util.hyprctl")

require("monitors.config")

-- A small helper to force journalctl logging
local function log(text, tag)
  tag = tag or "HYPR-LUA"
  -- Pipe the multi-line string straight into the system logger
  os.execute(string.format("logger -t '%s' <<'EOF'\n%s\nEOF", tag, text))
end

log("\n\n\n\n\n")

local configs = require("monitor-config")

local M = {}

local chooseconfig = function()
  -- determine which config is the correct one by setting a confidence score for each config based on the current monitors and the ones specified in the config
  local c = { config = nil, score = 0 }
  ---@type table<{config: string, score: number}>
  local scoring = {}
  for confi, config in ipairs(configs) do
    local sc = 0
    local mons, err = hyprctl.get_monitors_data()
    -- log(inspect(mons))
    if not mons then
      log("Failed to get monitors: " .. err)
      return nil
    end
    for moni, mon in ipairs(config.configs) do
      local found = false
      for _, monitor in ipairs(mons) do
        local val = monitor[mon.identifier.key]
        if not val then
          log("Monitor " .. monitor.name .. " doesn't have key " .. mon.identifier.key)
        end
        log("Monitor key " .. mon.identifier.key .. " \"" .. (val or "nil") .. "\" == \"" .. mon.identifier.value .. "\"")
        if string.match(val, mon.identifier.value) then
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

local updatemonitors = function()
  local c = chooseconfig()
  if not c then
    return
  end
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
end

M.runupdates = function()
  hyprctl.pull_monitors_data()
  hl.timer(function()
    log("Updating monitors")
    updatemonitors()
  end, { type = "oneshot", timeout = 50 })
end

return M
