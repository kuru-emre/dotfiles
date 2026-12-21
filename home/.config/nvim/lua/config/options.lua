-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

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

if vim.g.neovide then
  vim.o.guifont = "JetBrainsMono Nerd Font:h13"
  vim.opt.linespace = 0

  vim.g.neovide_scale_factor = 1.0
  vim.g.neovide_opacity = 0.95
  vim.g.neovide_padding_top = 8
  vim.g.neovide_padding_bottom = 8
  vim.g.neovide_padding_left = 8
  vim.g.neovide_padding_right = 8

  vim.g.neovide_text_gamma = 0.0
  vim.g.neovide_text_contrast = 0.5
end
