-- .NET / MonoGame helpers: build into the quickfix list, run the game, open the content editor
-- and find the built assembly for the debugger.
local M = {}

--- Directory of the nearest .csproj above the current buffer
---@return string|nil
function M.project_dir()
  return vim.fs.root(0, function(name) return name:match("%.csproj$") ~= nil end)
end

local function require_project()
  local dir = M.project_dir()
  if not dir then
    vim.notify("No .csproj found above this file", vim.log.levels.WARN, { title = ".NET" })
  end
  return dir
end

--- Async `dotnet build`; errors and warnings go to the quickfix list
---@param on_done? fun(ok: boolean)
function M.build(on_done)
  local dir = require_project()
  if not dir then
    if on_done then on_done(false) end
    return
  end

  -- errorformat comes from :compiler dotnet (set for C# buffers in after/ftplugin/cs.lua)
  local efm = vim.bo.errorformat ~= "" and vim.bo.errorformat or vim.o.errorformat
  vim.notify("Building " .. vim.fs.basename(dir) .. "...", vim.log.levels.INFO, { title = ".NET" })

  vim.system({ "dotnet", "build", dir, "-nologo", "-consoleloggerparameters:NoSummary" }, { text = true }, function(res)
    vim.schedule(function()
      local lines = vim.split((res.stdout or "") .. (res.stderr or ""), "\n", { trimempty = true })
      vim.fn.setqflist({}, " ", { title = "dotnet build", lines = lines, efm = efm })

      local ok = res.code == 0
      if ok then
        vim.notify("Build succeeded", vim.log.levels.INFO, { title = ".NET" })
      else
        vim.notify("Build failed, see the quickfix list", vim.log.levels.ERROR, { title = ".NET" })
        vim.cmd("botright copen")
      end
      if on_done then on_done(ok) end
    end)
  end)
end

--- Runs the project in a terminal split
function M.run()
  local dir = require_project()
  if not dir then return end
  vim.cmd("botright 12new")
  vim.fn.jobstart({ "dotnet", "run", "--project", dir }, { term = true, cwd = dir })
end

--- Opens the MonoGame Content Builder editor for the project's .mgcb file
function M.content_editor()
  local dir = require_project()
  if not dir then return end

  local mgcb = vim.fs.find(function(name) return name:match("%.mgcb$") ~= nil end, { path = dir, limit = 1 })[1]
  if not mgcb then
    vim.notify("No .mgcb file found in " .. dir, vim.log.levels.WARN, { title = "MonoGame" })
    return
  end
  vim.system({ "dotnet", "mgcb-editor", mgcb }, { cwd = dir, detach = true })
end

--- Built assembly of the project (bin/Debug/<tfm>/<name>.dll), newest first
---@return string[]
function M.find_dlls()
  local dir = M.project_dir()
  if not dir then return {} end

  local csproj = vim.fn.glob(dir .. "/*.csproj", false, true)[1]
  local name = vim.fn.fnamemodify(csproj, ":t:r")
  local dlls = vim.fn.glob(dir .. "/bin/Debug/*/" .. name .. ".dll", false, true)
  table.sort(dlls, function(a, b) return vim.fn.getftime(a) > vim.fn.getftime(b) end)
  return dlls
end

return M
