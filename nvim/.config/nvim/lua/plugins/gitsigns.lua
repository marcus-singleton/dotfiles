-- ============================================================================
-- GITSIGNS: git integration
-- Gutter indicators, inline blame, hunk navigation
-- ============================================================================

return {
  "lewis6991/gitsigns.nvim",
  config = function()
    require("gitsigns").setup({
      signs = {
        add          = { text = "│" },
        change       = { text = "│" },
        delete       = { text = "_" },
        topdelete    = { text = "‾" },
        changedelete = { text = "~" },
        untracked    = { text = "┆" },
      },
      current_line_blame = false,  -- toggle with <leader>gb
      current_line_blame_opts = {
        virt_text = true,
        delay = 500,
      },
      on_attach = function(bufnr)
        local gs = package.loaded.gitsigns

        local function map(mode, l, r, opts)
          opts = opts or {}
          opts.buffer = bufnr
          vim.keymap.set(mode, l, r, opts)
        end

        -- Navigation between hunks
        map("n", "]c", function() gs.nav_hunk("next") end, { desc = "Next git hunk" })
        map("n", "[c", function() gs.nav_hunk("prev") end, { desc = "Previous git hunk" })

        -- Actions
        map("n", "<leader>gs", gs.stage_hunk, { desc = "Stage hunk" })
        map("n", "<leader>gr", gs.reset_hunk, { desc = "Reset hunk" })
        map("n", "<leader>gp", gs.preview_hunk, { desc = "Preview hunk" })
        map("n", "<leader>gb", gs.toggle_current_line_blame, { desc = "Toggle inline blame" })
        map("n", "<leader>gd", gs.diffthis, { desc = "Diff this file" })

        -- Stage/reset in visual mode (partial hunks)
        map("v", "<leader>gs", function()
          gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, { desc = "Stage selected lines" })
        map("v", "<leader>gr", function()
          gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, { desc = "Reset selected lines" })
      end,
    })
  end,
}
