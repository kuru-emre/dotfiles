-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)

-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

if vim.env.KITTY_WINDOW_ID and vim.env.KITTY_LISTEN_ON then
  local kitty_group = vim.api.nvim_create_augroup("KittyPadding", { clear = true })
  local to = vim.env.KITTY_LISTEN_ON
  local kitten = vim.fn.exepath("kitten") ~= "" and vim.fn.exepath("kitten") or
  "/Applications/kitty.app/Contents/MacOS/kitten"

  -- Run immediately when autocmds.lua loads (handles LazyVim's VeryLazy timing)
  vim.fn.system({ kitten, "@", "--to", to, "set-spacing", "padding=0" })

  vim.api.nvim_create_autocmd("VimLeave", {
    group = kitty_group,
    callback = function()
      vim.fn.system({ kitten, "@", "--to", to, "set-spacing", "padding=default" })
    end,
  })
end
