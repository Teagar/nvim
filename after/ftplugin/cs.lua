-- :make runs `dotnet build` and parses its errors into the quickfix list
vim.cmd.compiler("dotnet")

local dotnet = require("config.dotnet")
local function map(lhs, rhs, desc)
  vim.keymap.set("n", lhs, rhs, { buffer = true, silent = true, desc = desc })
end

map("<leader>mb", dotnet.build, "Build project")
map("<leader>mr", dotnet.run, "Run project")
map("<leader>mc", dotnet.content, "Open MonoGame content (MGCB editor / Builder.cs)")
