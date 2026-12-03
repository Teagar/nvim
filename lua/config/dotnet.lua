-- .NET / MonoGame helpers: build into the quickfix list, run the game, open the content
-- and find the built assembly for the debugger.
--
-- Supports both MonoGame project layouts:
--   * classic (mgdesktopgl, 3.8.5 and older): a single .csproj with Content/Content.mgcb
--   * solution (dotnet new monogame, 3.8.6+): Source/ shared code, Platforms/<Platform>/*.csproj,
--     and a Content/ Content Builder project registered in Content/Builder/Builder.cs
local M = {}

-- Platform projects tried first in the solution layout (the others are Windows/mobile only)
local preferred_platforms = { "DesktopGL", "DesktopVK" }

local function notify(msg, level, title)
  vim.notify(msg, level or vim.log.levels.INFO, { title = title or ".NET" })
end

local function first(glob)
  return vim.fn.glob(glob, false, true)[1]
end

local function find_sln(root)
  return first(root .. "/*.sln") or first(root .. "/*.slnx")
end

--- True if `path` is `root` or lives inside it
local function inside(path, root)
  return path == root or vim.startswith(path, root .. "/")
end

---@class dotnet.Project
---@field csproj string  project to build/run/debug
---@field dir string     its directory
---@field sln? string    solution file (solution layout only)
---@field root string    solution root, or the project directory in the classic layout

--- Game project for the current buffer
---@return dotnet.Project|nil
function M.project()
  local sln_root = vim.fs.root(0, function(name) return name:match("%.slnx?$") ~= nil end)
  local csproj_dir = vim.fs.root(0, function(name) return name:match("%.csproj$") ~= nil end)

  -- A .csproj above the file (classic layout, or a file inside Platforms/<Platform>/).
  -- The Content Builder project is skipped: it is a build tool, not the game.
  if csproj_dir
    and (not sln_root or inside(csproj_dir, sln_root))
    and vim.fn.filereadable(csproj_dir .. "/BuildContent.targets") == 0 then
    return {
      csproj = first(csproj_dir .. "/*.csproj"),
      dir = csproj_dir,
      sln = sln_root and find_sln(sln_root) or nil,
      root = sln_root or csproj_dir,
    }
  end

  -- Solution layout: Source/ and Content/ belong to every platform, so pick a platform project
  if sln_root and vim.fn.isdirectory(sln_root .. "/Platforms") == 1 then
    local csproj
    for _, platform in ipairs(preferred_platforms) do
      csproj = csproj or first(sln_root .. "/Platforms/" .. platform .. "/*.csproj")
    end
    csproj = csproj or first(sln_root .. "/Platforms/*/*.csproj")
    if csproj then
      return { csproj = csproj, dir = vim.fs.dirname(csproj), sln = find_sln(sln_root), root = sln_root }
    end
  end
end

local function require_project()
  local project = M.project()
  if not project then
    notify("No .csproj found for this file", vim.log.levels.WARN)
  end
  return project
end

--- Runs a command and hands its combined output to `on_exit` on the main loop
local function exec(cmd, opts, on_exit)
  vim.system(cmd, vim.tbl_extend("force", { text = true }, opts or {}), function(res)
    vim.schedule(function() on_exit(res.code == 0, (res.stdout or "") .. (res.stderr or "")) end)
  end)
end

--- The solution layout needs one solution-wide restore before a platform project builds on its own
--- True if the game project (and, in the solution layout, the Content Builder) was never restored
---@param project dotnet.Project
local function needs_restore(project)
  local dirs = { project.dir }
  if vim.fn.filereadable(project.root .. "/Content/BuildContent.targets") == 1 then
    table.insert(dirs, project.root .. "/Content")
  end
  for _, dir in ipairs(dirs) do
    if vim.fn.filereadable(dir .. "/obj/project.assets.json") == 0 then
      return true
    end
  end
  return false
end

-- Restores in progress, by project root: callbacks waiting for the result
local restoring = {}

--- Restores the solution (or project) once if it was never restored. Without it Roslyn loads the
--- projects without their NuGet packages and reports bogus errors (e.g. missing MonoGame types);
--- it reloads them by itself once the restore finishes.
---@param project dotnet.Project
---@param on_done? fun(ok: boolean)
function M.ensure_restored(project, on_done)
  on_done = on_done or function() end
  if not needs_restore(project) then return on_done(true) end

  local root = project.root
  if restoring[root] then
    table.insert(restoring[root], on_done)
    return
  end
  restoring[root] = { on_done }

  local target = project.sln or project.csproj
  notify("Restoring " .. vim.fs.basename(target) .. " (first use)...")
  exec({ "dotnet", "restore", target }, { cwd = root }, function(ok, output)
    if ok then
      notify("Restore finished")
    else
      vim.fn.setqflist({}, " ", { title = "dotnet restore", lines = vim.split(output, "\n", { trimempty = true }) })
      notify("Restore failed, see the quickfix list", vim.log.levels.ERROR)
      vim.cmd("botright copen")
    end
    local callbacks = restoring[root]
    restoring[root] = nil
    for _, cb in ipairs(callbacks) do cb(ok) end
  end)
end

local ensure_restored = M.ensure_restored

--- Async `dotnet build`; errors and warnings go to the quickfix list
---@param on_done? fun(ok: boolean, project?: dotnet.Project)
function M.build(on_done)
  on_done = on_done or function() end
  local project = require_project()
  if not project then return on_done(false) end

  -- errorformat comes from :compiler dotnet (set for C# buffers in after/ftplugin/cs.lua)
  local efm = vim.bo.errorformat ~= "" and vim.bo.errorformat or vim.o.errorformat

  ensure_restored(project, function(restored)
    if not restored then return on_done(false, project) end

    notify("Building " .. vim.fn.fnamemodify(project.csproj, ":t:r") .. "...")
    exec({ "dotnet", "build", project.csproj, "-nologo", "-consoleloggerparameters:NoSummary", "-property:GenerateFullPaths=true" },
      { cwd = project.root },
      function(ok, output)
        -- dotnet build may print the same diagnostic more than once
        local items, seen = {}, {}
        for _, item in ipairs(vim.fn.getqflist({ lines = vim.split(output, "\n", { trimempty = true }), efm = efm }).items) do
          local key = table.concat({ item.bufnr, item.lnum, item.col, item.type, item.text }, "\0")
          if not seen[key] then
            seen[key] = true
            table.insert(items, item)
          end
        end
        vim.fn.setqflist({}, " ", { title = "dotnet build", items = items })
        if ok then
          notify("Build succeeded")
        else
          notify("Build failed, see the quickfix list", vim.log.levels.ERROR)
          vim.cmd("botright copen")
        end
        on_done(ok, project)
      end)
  end)
end

--- Runs the game in a terminal split
function M.run()
  local project = require_project()
  if not project then return end
  ensure_restored(project, function(ok)
    if not ok then return end
    vim.cmd("botright 12new")
    vim.fn.jobstart({ "dotnet", "run", "--project", project.csproj }, { term = true, cwd = project.dir })
  end)
end

--- Opens the content: the MGCB editor (classic layout) or Content/Builder/Builder.cs (solution layout)
function M.content()
  local project = require_project()
  if not project then return end

  local builder = project.root .. "/Content/Builder/Builder.cs"
  if vim.fn.filereadable(builder) == 1 then
    vim.cmd.edit(vim.fn.fnameescape(builder))
    return
  end

  local mgcb = vim.fs.find(function(name) return name:match("%.mgcb$") ~= nil end, { path = project.dir, limit = 1 })[1]
  if not mgcb then
    notify("No .mgcb file or Content Builder found", vim.log.levels.WARN, "MonoGame")
    return
  end
  vim.system({ "dotnet", "mgcb-editor", mgcb }, { cwd = project.dir, detach = true })
end

--- Path of the built assembly, as reported by MSBuild (honors AssemblyName, TargetFramework...)
---@param project dotnet.Project
---@param on_done fun(path?: string)
function M.target_path(project, on_done)
  exec({ "dotnet", "msbuild", project.csproj, "-getProperty:TargetPath", "-property:Configuration=Debug" },
    { cwd = project.root },
    function(ok, output)
      local path = ok and vim.trim(output) or ""
      on_done(vim.fn.filereadable(path) == 1 and path or nil)
    end)
end

return M
