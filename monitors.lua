---@class MonitorIdentifier
---@field key "model" | "serial" | "description"
---@field value string

---@class MonitorConfig
---@field name string
---@field optional boolean?
---@field identifier MonitorIdentifier
---@field output string?
---@field mode string?
---@field pos string?
---@field scale number?
---@field disabled boolean?

---@class MonitorConfigGroup
---@field name string
---@field configs table<MonitorConfig>

---@type table<MonitorConfigGroup>
local configs = {
  {
    name = "work",
    configs = {
      {
        name = "work",
        identifier = {
          key = "model",
          value = "DELL S2725QC",
        },
        output = nil,
        mode = "preferred",
        pos = "0x0",
        scale = 1.88,
        disabled = false
      },
      {
        name = "builtin",
        identifier = {
          key = "model",
          value = "0x0BC9",
        },
        output = nil,
        mode = "preferred",
        pos = "auto-right",
        scale = 1.6,
        disabled = false
      },
    }
  },
  {
    name = "home",
    configs = {
      {
        name = "home",
        identifier = {
          key = "serial",
          value = "CC2H423400262",
        },
        output = nil,
        mode = "highrr",
        pos = "0x0",
        scale = 1,
        disabled = false
      },
      {
        name = "builtin",
        identifier = {
          key = "model",
          value = "0x0BC9",
        },
        output = nil,
        mode = "preferred",
        pos = "auto-right",
        scale = 1.6,
        disabled = false
      },
    }
  },
}

local chooseconfig = function()
  -- determine which config is the correct one by setting a confidence score for each config based on the current monitors and the ones specified in the config
  local c = { config = nil, score = 0 }
  for confi, config in ipairs(configs) do
    local score = 0
    for _, monitor in ipairs(hl.get_monitors()) do
      for _, mon in ipairs(config.configs) do
        if monitor[mon.identifier.key] == mon.identifier.value then
          score = score + 1
          config.configs[confi].output = monitor.name
        elseif not mon.optional then
          score = score - 1
        end
      end
    end
    if score > c.score then
      c = {
        config = config,
        score = score
      }
    end
  end
  return c
end

local updatemonitors = function()
  local c = chooseconfig()
  if c.config then
    for _, config in ipairs(c.config.configs) do
      hl.monitor({
        output = config.output,
        mode = config.mode,
        pos = config.pos,
        scale = config.scale,
        disabled = config.disabled,
      })
    end
  end
end

hl.on("monitor.added", function()
  updatemonitors()
end)
