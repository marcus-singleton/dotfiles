-- ============================================================================
-- HARPOON: quick file switching
-- Typical SRE session: main.tf, variables.tf, outputs.tf, deploy.sh, values.yaml
-- Instead of fuzzy finding each time, cycle through your working set instantly
-- ============================================================================

return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local harpoon = require("harpoon")
    harpoon:setup()

    -- Add current file to harpoon list
    vim.keymap.set("n", "<leader>a", function()
      harpoon:list():add()
    end, { desc = "Add file to harpoon" })

    -- Open harpoon quick menu
    vim.keymap.set("n", "<C-e>", function()
      harpoon.ui:toggle_quick_menu(harpoon:list())
    end, { desc = "Harpoon quick menu" })

    -- Cycle through harpoon files
    vim.keymap.set("n", "<C-n>", function()
      harpoon:list():next()
    end, { desc = "Next harpoon file" })

    vim.keymap.set("n", "<C-p>", function()
      harpoon:list():prev()
    end, { desc = "Previous harpoon file" })

    -- Jump to specific harpoon slots (1-4)
    vim.keymap.set("n", "<leader>1", function() harpoon:list():select(1) end, { desc = "Harpoon file 1" })
    vim.keymap.set("n", "<leader>2", function() harpoon:list():select(2) end, { desc = "Harpoon file 2" })
    vim.keymap.set("n", "<leader>3", function() harpoon:list():select(3) end, { desc = "Harpoon file 3" })
    vim.keymap.set("n", "<leader>4", function() harpoon:list():select(4) end, { desc = "Harpoon file 4" })
  end,
}
