return {
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope-ui-select.nvim" },
    init = function()
      -- Load Telescope on the first vim.ui.select call (code actions, etc.);
      -- the ui-select extension then replaces this stub with its own picker
      vim.ui.select = function(...)
        vim.cmd("Lazy load telescope.nvim")
        return vim.ui.select(...)
      end
    end,
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        extensions = {
          ["ui-select"] = { require("telescope.themes").get_dropdown() },
        },
      })
      telescope.load_extension("ui-select")
    end,
  },
}
