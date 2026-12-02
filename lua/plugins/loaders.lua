-- Mason fica sem lazy-load: o setup coloca ~/.local/share/nvim/mason/bin no PATH,
-- e os LSPs (lua-language-server, intelephense...) precisam disso ao abrir o primeiro arquivo.
return { { "mason-org/mason.nvim", config = function() require("plugins.config.mason") end } }
