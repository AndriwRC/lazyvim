return {
  -- Smear Cursor
  { "sphamba/smear-cursor.nvim", opts = {} },
  {
    "karb94/neoscroll.nvim",
    opts = {},
  },
  -- Material Icons
  { "DaikyXendo/nvim-material-icon", enabled = false },
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        layouts = {
          sidebar = {
            layout = {
              position = "left",
            },
          },
        },
        sources = {
          explorer = {
            hidden = true,
            ignored = true,
          },
          files = {
            hidden = true,
            ignored = false,
          },
        },
      },
    },
  },
}
