-- nvim-treesitter (main branch): installs parsers and enables highlighting.
-- On the main branch the plugin does not enable highlighting by itself; that is done with vim.treesitter.start().
local parsers = {
  "bash",
  "blade",
  "c_sharp",
  "css",
  "hlsl",
  "html",
  "javascript",
  "json",
  "lua",
  "luadoc",
  "markdown",
  "markdown_inline",
  "php",
  "php_only",
  "phpdoc",
  "query",
  "regex",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "yaml",
}

-- Install only the missing ones (async, does not block startup)
local installed = {}
for _, lang in ipairs(require("nvim-treesitter").get_installed()) do
  installed[lang] = true
end
local missing = vim.tbl_filter(function(lang) return not installed[lang] end, parsers)
if #missing > 0 then
  require("nvim-treesitter").install(missing)
end

-- Enable highlighting in any buffer whose parser is available
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
