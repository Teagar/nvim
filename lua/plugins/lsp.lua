return {
	-- blink.cmp is not lazy-loaded: it registers completion capabilities before the LSPs start.
	-- No `build`: with `version = "1.*"` the prebuilt binary is downloaded automatically.
	{ "saghen/blink.cmp", version = "1.*", opts = function() return require("plugins.config.blink-cmp") end },
	{ "saghen/blink.indent", event = { "BufReadPost", "BufNewFile" }, opts = function() return require("plugins.config.blink-indent") end },
	{ 'windwp/nvim-autopairs', event = "InsertEnter", config = true },
	{ "danymat/neogen", cmd = "Neogen", version = "*", config = function() require("plugins.config.neogen") end },
  { "MagicDuck/grug-far.nvim", cmd = { "GrugFar", "GrugFarWithin" } }, -- see later
  { "seblyng/roslyn.nvim", ft = "cs", opts = function() return require("plugins.config.roslyn") end }
}
