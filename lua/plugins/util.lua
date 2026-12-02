return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>a", group = "Copilot" },
        { "<leader>b", group = "Buffers" },
        { "<leader>d", group = "Diagnostics" },
        { "<leader>g", group = "Gitsigns" },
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

 { "vyfor/cord.nvim", opts = require("plugins.config.cord") },
 { "ThePrimeagen/vim-be-good" }

}
