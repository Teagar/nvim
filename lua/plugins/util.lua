return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>a", group = "Copilot" },
        { "<leader>b", group = "Buffers" },
        { "<leader>d", group = "Diagnostics" },
        { "<leader>D", group = "Debug" },
        { "<leader>g", group = "Gitsigns" },
        { "<leader>m", group = ".NET / MonoGame" },
        { "<leader>t", group = "Telescope" },
      },
    },
    keys = {
      {
        "<leader>?", function()
          require("which-key").show({ global = false })
        end,
        desc = "Buffer Local Keymaps (which-key)"
      }
    }
  },

 { "vyfor/cord.nvim", event = "VeryLazy", opts = function() return require("plugins.config.cord") end },
 { "ThePrimeagen/vim-be-good", cmd = "VimBeGood" }

}
