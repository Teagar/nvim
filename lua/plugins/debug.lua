-- Debugger (nvim-dap + netcoredbg for C#/MonoGame); loads on the first debug key press
local function dap(fn, ...)
  local args = { ... }
  return function() require("dap")[fn](unpack(args)) end
end

return {
  {
    "mfussenegger/nvim-dap",
    dependencies = { "igorlfs/nvim-dap-view" },
    config = function() require("plugins.config.nvim-dap") end,
    keys = {
      { "<F5>",       dap("continue"),          desc = "Debug: start/continue" },
      { "<S-F5>",     dap("terminate"),         desc = "Debug: stop" },
      { "<F9>",       dap("toggle_breakpoint"), desc = "Debug: toggle breakpoint" },
      { "<F10>",      dap("step_over"),         desc = "Debug: step over" },
      { "<F11>",      dap("step_into"),         desc = "Debug: step into" },
      { "<S-F11>",    dap("step_out"),          desc = "Debug: step out" },
      { "<leader>Dc", dap("continue"),          desc = "Start/continue" },
      { "<leader>Db", dap("toggle_breakpoint"), desc = "Toggle breakpoint" },
      { "<leader>DB", function() require("dap").set_breakpoint(vim.fn.input("Condition: ")) end, desc = "Conditional breakpoint" },
      { "<leader>Dt", dap("terminate"),         desc = "Stop" },
      { "<leader>Dv", function() require("dap-view").toggle() end, desc = "Toggle debugger view" },
    },
  },
  { "igorlfs/nvim-dap-view", lazy = true, opts = {} },
}
