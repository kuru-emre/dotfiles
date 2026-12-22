-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)

-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")


if vim.env.KITTY_WINDOW_ID then
  local kitty_group = vim.api.nvim_create_augroup("KittyPadding", { clear = true })

  local function get_socket()
    if vim.env.KITTY_LISTEN_ON and vim.env.KITTY_LISTEN_ON ~= "" then
      return vim.env.KITTY_LISTEN_ON
    end
    local sockets = vim.fn.glob("/tmp/kitty-*", false, true)
    if #sockets > 0 then
      return "unix:" .. sockets[1]
    end
    return nil
  end

  local function set_kitty_padding(padding)
    local socket = get_socket()
    if not socket then
      return
    end
    vim.fn.jobstart({
      "kitten",
      "@",
      "--to",
      socket,
      "set-spacing",
      "--match",
      "id:" .. vim.env.KITTY_WINDOW_ID,
      "padding=" .. padding,
    }, { detach = true })
  end

  vim.api.nvim_create_autocmd({ "VimEnter", "VimResume" }, {
    group = kitty_group,
    callback = function()
      set_kitty_padding("0")
    end,
  })

  vim.api.nvim_create_autocmd({ "VimLeavePre", "VimSuspend" }, {
    group = kitty_group,
    callback = function()
      set_kitty_padding("default")
    end,
  })
end
