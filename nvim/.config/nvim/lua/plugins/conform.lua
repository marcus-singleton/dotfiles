-- ============================================================================
-- CONFORM.NVIM: formatting
-- Binaries installed via mason-tool-installer (see plugins/mason.lua)
-- ============================================================================

return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "black" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      terraform = { "terraform_fmt" },
      ["terraform-vars"] = { "terraform_fmt" },
      json = { "jq" },
      jsonc = { "jq" },
      yaml = { "yamlfmt" },
      markdown = { "prettier" },
    },
    format_on_save = {
      timeout_ms = 1000,
      lsp_format = "fallback",
    },
  },
}
