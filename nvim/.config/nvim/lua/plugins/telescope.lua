-- ============================================================================
-- TELESCOPE: fuzzy finder
-- Requires: brew install ripgrep fd
-- ============================================================================

return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    {
      "nvim-telescope/telescope-fzf-native.nvim",
      build = "make",
    },
  },
  config = function()
    local telescope = require("telescope")
    local builtin = require("telescope.builtin")

    telescope.setup({
      defaults = {
        file_ignore_patterns = {
          "node_modules",
          ".git/",
          ".terraform/",
          "*.tfstate",
          "__pycache__",
        },
        layout_config = {
          horizontal = { preview_width = 0.55 },
        },
      },
    })

    -- Load fzf-native for faster sorting
    telescope.load_extension("fzf")

    -- Keymaps
    vim.keymap.set("n", "<leader>ff", builtin.git_files, { desc = "Find files (git-tracked)" })
    vim.keymap.set("n", "<leader>fa", builtin.find_files, { desc = "Find all files" })
    vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Live grep across project" })
    vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Find open buffers" })
    vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Search help documentation" })
  end,
}
