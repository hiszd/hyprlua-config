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

---@type table<MonitorConfigGroup>
return {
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
        mode = "highrr",
        pos = "auto",
        scale = 1.6,
        -- scale = 1,
        disabled = false,
        workspaces = {
          "1", "2", "3", "4", "5"
        }
      },
      {
        name = "builtin",
        identifier = {
          key = "model",
          value = "0x0BC9",
        },
        output = nil,
        mode = "preferred",
        pos = "auto-up",
        scale = 1.33,
        disabled = false,
        workspaces = {
          "6", "7", "8", "9", '10'
        }
      },
    }
  },
  {
    name = "work-carl",
    configs = {
      {
        name = "work",
        identifier = {
          key = "serial",
          value = "67YGV98NADHS",
        },
        output = nil,
        mode = "preferred",
        pos = "auto",
        scale = 1.33,
        -- scale = 1,
        disabled = false,
        workspaces = {
          "1", "2", "3", "4", "5"
        }
      },
      {
        name = "builtin",
        identifier = {
          key = "model",
          value = "0x0BC9",
        },
        output = nil,
        mode = "preferred",
        pos = "auto-left",
        scale = 1.6,
        disabled = false,
        workspaces = {
          "6", "7", "8", "9", '10'
        }
      },
    }
  },
  {
    name = "only_home",
    configs = {
      {
        name = "home",
        identifier = {
          key = "serial",
          value = "89C77H4",
        },
        output = nil,
        mode = "2560x1440@143.97",
        pos = "0x0",
        scale = 1,
        disabled = false,
        workspaces = {
          "1", "2", "3", "4", "5"
        }
      }
    }
  },
  {
    name = "home",
    configs = {
      {
        name = "home",
        identifier = {
          key = "serial",
          value = "89C77H4",
        },
        output = nil,
        mode = "2560x1440@143.97",
        pos = "0x0",
        scale = 1,
        disabled = false,
        workspaces = {
          "1", "2", "3", "4", "5"
        }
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
        disabled = false,
        workspaces = {
          "6", "7", "8", "9", '10'
        }
      },
    }
  },
  {
    name = "solo",
    configs = {
      {
        name = "builtin",
        identifier = {
          key = "model",
          value = "0x0BC9",
        },
        output = nil,
        mode = "preferred",
        pos = "auto-right",
        scale = 1.33,
        disabled = false
      },
    }
  },
}
