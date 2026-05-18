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
        mode = "preferred",
        pos = "auto",
        scale = 1.5,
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
        scale = 1.6,
        disabled = false,
        workspaces = {
          "6", "7", "8", "9", '10'
        }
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
        scale = 1.6,
        disabled = false
      },
    }
  },
}
