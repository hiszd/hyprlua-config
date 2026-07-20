local json = require("util.json")
local inspect = require("util.inspect")

-- A small helper to force journalctl logging
local function log(tbl, tag)
  tag = tag or "HYPR-LUA"
  local formatted = inspect(tbl)
  -- Pipe the multi-line string straight into the system logger
  os.execute(string.format("logger -t '%s' <<'EOF'\n%s\nEOF", tag, formatted))
end

local M = {}

---@class HyprWorkspace
---@field id integer
---@field name string

---@class HyprMonitor
---@field id integer
---@field name string
---@field description string
---@field make string
---@field model string
---@field serial string
---@field width integer
---@field height integer
---@field physicalWidth integer
---@field physicalHeight integer
---@field refreshRate number
---@field x integer
---@field y integer
---@field activeWorkspace HyprWorkspace
---@field specialWorkspace HyprWorkspace
---@field reserved integer[] Array layout mapping: [left, top, right, bottom]
---@field scale number
---@field transform integer
---@field focused boolean
---@field dpmsStatus boolean
---@field vrr boolean
---@field solitary string
---@field solitaryBlockedBy string[]
---@field activelyTearing boolean
---@field tearingBlockedBy string[]
---@field directScanoutTo string
---@field directScanoutBlockedBy string[]
---@field disabled boolean
---@field currentFormat string E.g. "XRGB8888"
---@field mirrorOf string
---@field availableModes string[]
---@field colorManagementPreset string E.g. "srgb"
---@field sdrBrightness number
---@field sdrSaturation number
---@field sdrMinLuminance number
---@field sdrMaxLuminance number
---@field hardwareCursorsInUse boolean


M.pull_monitors_data = function()
  log("Pulling monitors data")
  -- Spin up a background shell to grab the JSON without blocking the window manager
  -- This creates /tmp/monitors.json instantly in the background
  local sig = os.getenv("HYPRLAND_INSTANCE_SIGNATURE")
  local cmd = string.format(
    "HYPRLAND_INSTANCE_SIGNATURE=%s hyprctl -j monitors > /tmp/monitors.json.tmp && mv /tmp/monitors.json.tmp /tmp/monitors.json &", sig)
  os.execute(cmd)
end

---@return HyprMonitor[] | nil, string?
M.get_monitors_data = function()
  -- Give the file a microsecond to populate, then read it
  -- (Alternatively, run this read step on a separate binding, or read the last cached state)
  local file = io.open("/tmp/monitors.json", "r")
  if file then
    local raw_json = file:read("*a")
    file:close()

    if raw_json and raw_json ~= "" and not raw_json:find("didn't respond") then
      -- log("Raw JSON: " .. raw_json)
      ---@type HyprMonitor[] | nil
      local data = json.decode(raw_json)

      if data then
        return data, nil
      else
        return nil, "Failed to decode JSON"
      end
    else
      return nil, "Failed to read file"
    end
  else
    return nil, "Failed to open file"
  end
end

return M
