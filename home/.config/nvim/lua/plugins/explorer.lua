return {
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<C-b>",
        function()
          Snacks.explorer()
        end,
        mode = { "n", "i", "t" },
        desc = "Toggle Explorer",
      },
    },
    opts = {
      picker = {
        sources = {
          explorer = {

            layout = {
              layout = {
                position = "right",
              },
            },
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
