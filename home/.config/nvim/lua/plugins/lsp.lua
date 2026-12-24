return {
  {
    "saghen/blink.cmp",
    opts = {
      -- Choose your preferred keymap style:
      -- "enter" (LazyVim default), "super-tab" (Tab to accept), or "default" (Ctrl-y to accept)
      keymap = {
        preset = "enter",
      },

      completion = {
        -- Add clean borders and treesitter syntax highlighting to the menu
        menu = {
          border = "rounded",
          draw = {
            treesitter = { "lsp" },
          },
        },
        -- Automatically show type definitions & docs next to the selected item
        documentation = {
          auto_show = true,
          auto_show_delay_ms = 150,
          window = {
            border = "rounded",
          },
        },
        -- Show faint inline preview text as you type
        ghost_text = {
          enabled = true,
        },
      },

      -- Show function parameter hints while typing arguments
      signature = {
        enabled = true,
        window = {
          border = "rounded",
        },
      },
    },
  },
}
