NvimConfig.core.requires = function()
		require("config.settings")
		require("config.lazy")
    require("config.mappings")
    require("config.functions")
    require("config.highlights")
    require("config.lsp")
    -- require("config.debug") -- DebugMode
end

NvimConfig.core.requires()
