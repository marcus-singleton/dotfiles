-- ============================================================================
-- COLORSCHEME: gruvbox
-- ============================================================================

return {
  "ellisonleao/gruvbox.nvim",
  priority = 1000,   -- load before other plugins that might set highlights
  config = function()
    require("gruvbox").setup({
      terminal_colors = true,
      undercurl = true,
      underline = true,
      bold = true,
      italic = {
        strings = true,
        emphasis = true,
        comments = true,
        operators = false,
        folds = true,
      },
      strikethrough = true,
      invert_selection = false,
      invert_signs = false,
      invert_tabline = false,
      invert_intend_guides = false,
      inverse = true,
      contrast = "hard",         -- "hard", "soft", or "" (default)
      transparent_mode = true,   -- transparent background
      palette_overrides = {},
      overrides = {},
      dim_inactive = false,
    })
    vim.cmd.colorscheme("gruvbox")
  end,
}
