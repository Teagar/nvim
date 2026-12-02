return {
	{ "xiyaowong/transparent.nvim", config = function() require("plugins.config.transparent") end },
	{ "scottmckendry/cyberdream.nvim", lazy = false, priority = 1000 },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = function() return require("plugins.config.noice") end,
    dependencies = { "MunifTanjim/nui.nvim", { "rcarriga/nvim-notify", opts = function() return require("plugins.config.notify") end } },
  },
  { "nvim-lualine/lualine.nvim", event = "VeryLazy", config = function() require("plugins.config.lualine") end, dependencies = { "nvim-tree/nvim-web-devicons" } },
  -- nvim-tree sem lazy-load para continuar abrindo no lugar do netrw com `nvim <pasta>`
  { "nvim-tree/nvim-tree.lua", opts = function() return require("plugins.config.nvim-tree") end },
  {
    'MeanderingProgrammer/render-markdown.nvim',
    ft = { "markdown" },
    dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' },
    opts = function() return require("plugins.config.markdown") end,
  },
  { "norcalli/nvim-colorizer.lua", cmd = { "ColorizerToggle", "ColorizerAttachToBuffer", "ColorizerDetachFromBuffer", "ColorizerReloadAllBuffers" } },
}
