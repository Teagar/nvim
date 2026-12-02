return {
	-- blink.cmp fica sem lazy-load: ele registra as capabilities de completion antes dos LSPs subirem.
	-- Sem `build`: com `version = "1.*"` o binário pré-compilado é baixado automaticamente.
	{ "saghen/blink.cmp", version = "1.*", opts = function() return require("plugins.config.blink-cmp") end },
	{ "saghen/blink.indent", event = { "BufReadPost", "BufNewFile" }, opts = function() return require("plugins.config.blink-indent") end },
	{ 'windwp/nvim-autopairs', event = "InsertEnter", config = true },
  { "nvimtools/none-ls.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
	{ "danymat/neogen", cmd = "Neogen", version = "*", config = function() require("plugins.config.neogen") end },
  { "MagicDuck/grug-far.nvim", cmd = { "GrugFar", "GrugFarWithin" } }, -- see later
  { "seblyng/roslyn.nvim", ft = "cs", opts = function() return require("plugins.config.roslyn") end }
}
