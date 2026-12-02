local dap = require("dap")
local dap_view = require("dap-view")
local dotnet = require("config.dotnet")

-- netcoredbg comes from Mason (mason/bin is on PATH)
dap.adapters.coreclr = {
  type = "executable",
  command = "netcoredbg",
  args = { "--interpreter=vscode" },
}

dap.configurations.cs = {
  {
    type = "coreclr",
    name = "Build and launch",
    request = "launch",
    -- nvim-dap evaluates this inside a coroutine, so it can wait for the async build
    program = function()
      local co = coroutine.running()
      dotnet.build(function(ok) coroutine.resume(co, ok) end)
      if not coroutine.yield() then
        return dap.ABORT
      end

      local dlls = dotnet.find_dlls()
      if #dlls == 0 then
        vim.notify("No built assembly found in bin/Debug", vim.log.levels.ERROR, { title = "DAP" })
        return dap.ABORT
      end
      return dlls[1]
    end,
    cwd = function() return dotnet.project_dir() or vim.fn.getcwd() end,
  },
}

-- Open the debugger view when a session starts and close it when it ends
dap.listeners.before.attach.dap_view = function() dap_view.open() end
dap.listeners.before.launch.dap_view = function() dap_view.open() end
dap.listeners.before.event_terminated.dap_view = function() dap_view.close() end
dap.listeners.before.event_exited.dap_view = function() dap_view.close() end

local icons = require("core.icons")
vim.fn.sign_define("DapBreakpoint", { text = icons.ui.Circle, texthl = "DiagnosticError" })
vim.fn.sign_define("DapBreakpointCondition", { text = icons.ui.OutlineCircle, texthl = "DiagnosticWarn" })
vim.fn.sign_define("DapStopped", { text = icons.ui.TriangleShortArrowRight, texthl = "DiagnosticOk", linehl = "Visual" })
