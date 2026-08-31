-- ============================================================================
-- NVIM-LINT: linting (separate from LSP diagnostics)
-- Binaries installed via mason-tool-installer (see plugins/mason.lua)
-- ============================================================================

return {
  "mfussenegger/nvim-lint",
  event = { "BufWritePost", "BufReadPost", "InsertLeave" },
  config = function()
    local lint = require("lint")

    lint.linters_by_ft = {
      terraform = { "tflint" },
      ["yaml.ansible"] = { "ansible_lint" },
    }

    vim.api.nvim_create_autocmd({ "BufWritePost", "BufReadPost", "InsertLeave" }, {
      group = vim.api.nvim_create_augroup("UserLint", { clear = true }),
      callback = function()
        lint.try_lint()
      end,
    })
  end,
}
