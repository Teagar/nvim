return {
  {
    "olimorris/codecompanion.nvim",
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions", "CodeCompanionCmd", "CodeCompanionCLI", "CodeCompanionCodeReview" },
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
      -- "franco-ruggeri/codecompanion-spinner.nvim"
    },
    opts = function() return require("plugins.config.codecompanion") end,
  },
	{
    "github/copilot.vim",
    -- Só carrega (e sobe o servidor do Copilot) quando você usa :Copilot, ex.: <leader>ae
    cmd = "Copilot",
    init = function()
      g.copilot_enabled = false
      g.copilot_no_tab_map = true
    end,
  }
}
