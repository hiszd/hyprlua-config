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
---@field workspaces table?

---@class MonitorConfigGroup
---@field name string
---@field configs table<MonitorConfig>
