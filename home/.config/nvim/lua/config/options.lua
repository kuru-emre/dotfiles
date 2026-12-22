-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

local sock = vim.env.KITTY_LISTEN_ON

vim.o.relativenumber = false
vim.o.mousescroll = "ver:2,hor:0"
vim.o.wrap = true
vim.o.winborder = "rounded"
vim.o.clipboard = "unnamedplus"
vim.o.linebreak = true
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.confirm = true

if sock then
  local function pad(val)
    vim.system({ "kitten", "@", "--to", sock, "set-spacing", "padding=" .. val })
  end

  pad("0")
  vim.api.nvim_create_autocmd({ "VimLeave", "VimSuspend" }, { callback = function() pad("default") end })
  vim.api.nvim_create_autocmd("VimResume", { callback = function() pad("0") end })
end

if vim.g.neovide then
  vim.g.neovide_fill_bottom_background = true
  -- Smooth animations (set to 0 to disable)
  vim.g.neovide_scroll_animation_length = 0.2
  vim.g.neovide_cursor_animation_length = 0.08
  vim.g.neovide_cursor_trail_size = 0.3
  vim.g.neovide_cursor_animate_in_insert_mode = true
  vim.g.neovide_cursor_animate_command_line = true

  -- Window & mouse behavior
  vim.g.neovide_hide_mouse_when_typing = true
  vim.g.neovide_confirm_quit = true
end
