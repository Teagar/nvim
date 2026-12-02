return {
  {
    "adibhanna/laravel.nvim",
    ft = { "php", "blade" },
    cmd = {
      "Artisan", "Composer", "ComposerRequire", "ComposerRemove", "ComposerDependencies",
      "LaravelStatus", "LaravelSetRoot", "LaravelRoute", "LaravelMake", "LaravelGoto",
      "LaravelController", "LaravelModel", "LaravelView", "LaravelSchema", "LaravelSchemaExport",
      "LaravelArchitecture", "LaravelClearCache", "LaravelCompletions", "LaravelDumps",
      "LaravelIdeHelper", "LaravelInstallIdeHelper",
    },
    dependencies = { "MunifTanjim/nui.nvim", "nvim-lua/plenary.nvim" },
    config = function() require("plugins.config.laravel") end,
  },
}
