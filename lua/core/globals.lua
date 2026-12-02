NvimConfig.core.icons = require("core.icons")

NvimConfig.core.globals = function()
  opt = vim.opt
  wo = vim.wo
  lsp = vim.lsp
  augroup = vim.api.nvim_create_augroup
  autocmd = vim.api.nvim_create_autocmd
  keymap = vim.keymap
  g = vim.g
  hl = vim.api.nvim_set_hl
  icons = NvimConfig.core.icons
end

NvimConfig.core.globals()
