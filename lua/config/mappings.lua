NvimConfig.config.mappings = {

  core = function ()
    -- y/p já usam o clipboard do sistema via opt.clipboard = "unnamedplus" (settings.lua)
    keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', { noremap = true, silent = true, desc = "Toggle Nvim-Tree" })
  end,

  insert = function ()
    keymap.set('n', 'op', 'o<Esc>k',    { noremap = true, silent = true, desc = "Add an empty line below" })
    keymap.set('n', 'oi', 'O<Esc>j',    { noremap = true, silent = true, desc = "Add an empty line above" })
    keymap.set('n', 'oo', 'A<CR>',      { noremap = true, silent = true, desc = "Insert above" })
  end,

  diagnostic = function ()

    local toggleVirtualLines = function()
      local new_config = not vim.diagnostic.config().virtual_lines
      vim.diagnostic.config({ virtual_lines = new_config })
    end

    local toggleVirtualText = function()
      local new_config = not vim.diagnostic.config().virtual_text
      vim.diagnostic.config({ virtual_text = new_config })
    end

    keymap.set('n', '<leader>dl', toggleVirtualLines,   { noremap = true, silent = true, desc = 'Toggle diagnostic virtual lines' })
    keymap.set('n', '<leader>dt', toggleVirtualText,    { noremap = true, silent = true, desc = 'Toggle diagnostic virtual text' })

  end,

  buffer_control = function ()
    -- [b / ]b (buffer anterior/próximo) já vêm por padrão no Neovim 0.11+
    keymap.set('n', '<leader>bn', ':bnext<CR>',             { noremap = true, silent = true, desc = 'Go to next buffer' })
    keymap.set('n', '<leader>bp', ':bprevious<CR>',         { noremap = true, silent = true, desc = 'Go to previous buffer' })
    keymap.set('n', '<leader>bd', ':bdelete<CR>',           { noremap = true, silent = true, desc = 'Delete the current buffer' })
    keymap.set('n', '<leader>bD', ':%bdelete<CR>',          { noremap = true, silent = true, desc = 'Delete all buffers' })
    keymap.set('n', '<leader>bb', ':Telescope buffers<CR>', { noremap = true, silent = true, desc = 'Show all buffers' })
  end,

	notify = function ()
		keymap.set('n', '<leader>n', '<cmd>NoiceDismiss<CR>', { desc = "Dismiss Noice Message" })
	end,

	gitsigns = function ()
		keymap.set('n', '<leader>gl', ':Gitsigns toggle_linehl<CR>', { noremap = true, silent = true, desc = 'Toggle Gitsigns line highlight'})
		keymap.set('n', '<leader>gn', ':Gitsigns toggle_numhl<CR>', { noremap = true, silent = true, desc = 'Toggle Gitsigns number highlight'})
		keymap.set('n', '<leader>gs', ':Gitsigns toggle_signs<CR>', { noremap = true, silent = true, desc = 'Toggle Gitsigns highlight'})
	end,

	telescope = function ()
		keymap.set('n', '<leader>tf', ':Telescope find_files<CR>', { noremap = true, silent = true, desc = 'Find files' })
		keymap.set('n', '<leader>tg', ':Telescope live_grep<CR>', { noremap = true, silent = true, desc = 'Live grep' })
		keymap.set('n', '<leader>th', ':Telescope help_tags<CR>', { noremap = true, silent = true, desc = 'Help tags' })
	end,

	colorizer = function ()
		keymap.set('n', '<leader>c', ':ColorizerToggle<CR>', { noremap = true, silent = true, desc = 'Toggle Colorizer'})
	end,

  transparency = function ()
    keymap.set('n', '<leader>T', ':TransparentToggle<CR>', { noremap = true, silent = true, desc = 'Toggle Transparency'})
  end,

  copilot = function ()
    keymap.set('n', '<leader>ae', ':Copilot enable<CR>', { noremap = true, silent = true, desc = 'Enable Copilot inline'})
    keymap.set('n', '<leader>ad', ':Copilot disable<CR>', { noremap = true, silent = true, desc = 'Disable Copilot inline'})

    keymap.set('n', '<leader>as', function()
        print('Copilot inline enabled: ' .. tostring(g.copilot_enabled))
    end, { noremap = true, silent = true, desc = 'Copilot inline status' })

    -- copilot.vim é carregado sob demanda (:Copilot); antes disso <C-y> só insere <CR>, como o copilot#Accept faria sem sugestão
    keymap.set('i', '<C-y>', function()
      if g.loaded_copilot == 1 then
        return vim.fn['copilot#Accept'](vim.keycode('<CR>'))
      end
      return vim.keycode('<CR>')
    end, { expr = true, replace_keycodes = false, desc = 'Accept Copilot suggestion' })
  end,

  terminal = function ()
    keymap.set('n', '<leader><Enter>', "<Cmd> silent !kitty --class=floating-terminal &<CR>", { noremap = true, silent = true, desc = "Open Kitty Terminal"})
  end
}

NvimConfig.config.mappings.core()
NvimConfig.config.mappings.buffer_control()
NvimConfig.config.mappings.diagnostic()
NvimConfig.config.mappings.notify()
NvimConfig.config.mappings.gitsigns()
NvimConfig.config.mappings.telescope()
NvimConfig.config.mappings.colorizer()
NvimConfig.config.mappings.transparency()
NvimConfig.config.mappings.copilot()
NvimConfig.config.mappings.terminal()
