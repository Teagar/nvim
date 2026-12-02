-- Mason is not lazy-loaded: its setup adds ~/.local/share/nvim/mason/bin to PATH,
-- and the LSPs (lua-language-server, intelephense...) need it when the first file is opened.
return { { "mason-org/mason.nvim", config = function() require("plugins.config.mason") end } }
