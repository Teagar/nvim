-- nvim-treesitter (branch main): instala parsers e liga o highlight.
-- Na branch main o plugin não liga o highlight sozinho; isso é feito com vim.treesitter.start().
local parsers = {
  "bash",
  "blade",
  "c_sharp",
  "css",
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

-- Instala só os que faltam (assíncrono, não trava o startup)
local installed = {}
for _, lang in ipairs(require("nvim-treesitter").get_installed()) do
  installed[lang] = true
end
local missing = vim.tbl_filter(function(lang) return not installed[lang] end, parsers)
if #missing > 0 then
  require("nvim-treesitter").install(missing)
end

-- Liga o highlight em qualquer buffer cujo parser esteja disponível
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("treesitter_start", { clear = true }),
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})
