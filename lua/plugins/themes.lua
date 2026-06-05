return {
  {
    "ellisonleao/gruvbox.nvim",
    enabled = false,
    opts = {
      italic = {
        comments = false,
        strings = false,
      },
      overrides = {
        LspInlayHint = {
          fg = "#64594f",
          italic = true,
        },
      },
      palette_overrides = {
        gray = "#a5998d",
      },
      transparent_mode = false,
    },
  },
  {
    "Mofiqul/dracula.nvim",
    opts = {
      overrides = {
        CursorLine = { bg = "#42444A" },
        SnacksPickerDirectory = { fg = "#BCF4F5" },
      },
    },
  },
  { "oxfist/night-owl.nvim", enabled = false },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "dracula-soft",
    },
  },
}
