return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        sources = {
          explorer = {
            win = {
              list = {
                keys = {
                  -- Override <C-b> inside the explorer window so it closes instead of scrolling
                  ["<C-b>"] = "close",
                },
              },
            },
          },
        },
      },
    },
  },
}
