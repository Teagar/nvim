NvimConfig.config.lsp = {

  front_end = function()
    lsp.enable("html-ls")
    lsp.enable("css-ls")
    lsp.enable("typescript-ls")
  end,

  back_end = function()
    lsp.enable("lua-ls")
    lsp.enable("php-ls")
  end,

  misc = function()
    -- lsp.enable("markdown-ls")
    lsp.enable("json-ls")
    lsp.enable("laravel-ls")
  end

}

NvimConfig.config.lsp.front_end()
NvimConfig.config.lsp.back_end()
NvimConfig.config.lsp.misc()
