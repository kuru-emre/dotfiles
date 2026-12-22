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
