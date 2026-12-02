local augroup = vim.api.nvim_create_augroup
local autocmd = vim.api.nvim_create_autocmd
local wo = vim.wo

local M = {
  relative_number = function()
    local numbertoggle = augroup("numbertoggle", { clear = true })

    -- Function to alternate relative number
    local function toggle_relative_number(enable)
      wo.relativenumber = enable and wo.number and vim.fn.mode() ~= "i"
    end

    -- Autocommands to change relative number
    autocmd({"BufEnter", "FocusGained", "InsertLeave", "WinEnter"}, {
      group = numbertoggle,
      callback = function() toggle_relative_number(true) end,
    })

    autocmd({"BufLeave", "FocusLost", "InsertEnter", "WinLeave"}, {
      group = numbertoggle,
      callback = function() toggle_relative_number(false) end,
    })
  end,

  cursorline_buffer = function ()
    local highlight_current_buffer = augroup("highlight_current_buffer", { clear = true })

    autocmd({"WinEnter"}, {
      group = highlight_current_buffer,
      callback = function() wo.cursorline = true end,
    })

    autocmd({"WinLeave"}, {
      group = highlight_current_buffer,
      callback = function() wo.cursorline = false end,
    })
  end,

	debug_mode = function ()
		require("config.debug")
	end

}

M.relative_number()
M.cursorline_buffer()

return M
